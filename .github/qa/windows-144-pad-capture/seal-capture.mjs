import {
  constants,
  createCipheriv,
  createDecipheriv,
  privateDecrypt,
  publicEncrypt,
  randomBytes,
} from 'node:crypto';
import { readFileSync, writeFileSync } from 'node:fs';

const MAX_CAPTURE_BYTES = 512 * 1024;
const SCHEME = 'rsa-oaep-sha256+a256gcm';
const RSA_OPTIONS = {
  padding: constants.RSA_PKCS1_OAEP_PADDING,
  oaepHash: 'sha256',
};

const [operation, rsaKeyPath, inputPath, outputPath] = process.argv.slice(2);
if (!['seal', 'open'].includes(operation) || !rsaKeyPath || !inputPath || !outputPath) {
  throw new Error('Use: node seal-capture.mjs <seal|open> <RSA key> <input> <new output>');
}

const rsaKey = readFileSync(rsaKeyPath);
const file = readFileSync(inputPath);

if (operation === 'seal') {
  if (file.length === 0 || file.length > MAX_CAPTURE_BYTES) {
    throw new Error('Screenshot bundle size outside permitted range');
  }
  const key = randomBytes(32);
  const iv = randomBytes(12);
  const cipher = createCipheriv('aes-256-gcm', key, iv);
  const ciphertext = Buffer.concat([cipher.update(file), cipher.final()]);
  const envelope = {
    scheme: SCHEME,
    wrappedKey: publicEncrypt({ ...RSA_OPTIONS, key: rsaKey }, key).toString('base64'),
    iv: iv.toString('base64'),
    tag: cipher.getAuthTag().toString('base64'),
    ciphertext: ciphertext.toString('base64'),
  };
  writeFileSync(outputPath, JSON.stringify(envelope), { flag: 'wx', mode: 0o600 });
} else {
  if (file.length > MAX_CAPTURE_BYTES * 2) throw new Error('Encrypted result too large');
  const envelope = JSON.parse(file);
  if (envelope.scheme !== SCHEME) throw new Error('Invalid screenshot envelope scheme');
  const key = privateDecrypt(
    { ...RSA_OPTIONS, key: rsaKey },
    Buffer.from(envelope.wrappedKey, 'base64'),
  );
  const iv = Buffer.from(envelope.iv, 'base64');
  const tag = Buffer.from(envelope.tag, 'base64');
  const ciphertext = Buffer.from(envelope.ciphertext, 'base64');
  if (key.length !== 32 || iv.length !== 12 || tag.length !== 16 ||
      ciphertext.length === 0 || ciphertext.length > MAX_CAPTURE_BYTES) {
    throw new Error('Invalid screenshot envelope lengths');
  }
  const decipher = createDecipheriv('aes-256-gcm', key, iv);
  decipher.setAuthTag(tag);
  const bundle = Buffer.concat([decipher.update(ciphertext), decipher.final()]);
  writeFileSync(outputPath, bundle, { flag: 'wx', mode: 0o600 });
}
