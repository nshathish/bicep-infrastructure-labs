param webAppName string
param keyVaultName string
param secretName string


resource webApp 'Microsoft.Web/sites@2024-11-01' existing = {
  name: webAppName
}

resource appSettings 'Microsoft.Web/sites/config@2024-11-01' = {
  name: 'appsettings'
  parent: webApp
  properties: {
    MySecretSetting: '@Microsoft.KeyVault(SecretUri=https://${keyVaultName}.vault.azure.net/secrets/${secretName})'
  }
}
