const { SecretsManagerClient, GetSecretValueCommand } = require("@aws-sdk/client-secrets-manager");

let cached;

// Reads the admin key from AWS Secrets Manager using the instance role (no stored credentials).
async function getAdminKey() {
  if (cached) return cached;
  if (!process.env.SECRET_ID) throw new Error("SECRET_ID not set");
  const client = new SecretsManagerClient({});
  const result = await client.send(new GetSecretValueCommand({ SecretId: process.env.SECRET_ID }));
  cached = result.SecretString;
  return cached;
}

module.exports = { getAdminKey };
