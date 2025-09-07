param location string = resourceGroup().location
param webAppName string = 'myWebApp${uniqueString(resourceGroup().id)}'
param appServicePlanName string = 'myAppServicePlan${uniqueString(resourceGroup().id)}'
param keyVaultName string = 'myKeyVault${uniqueString(resourceGroup().id)}'

param secretName string = 'MySecret'
@secure()
param secretValue string




module webAppModule './modules/webapp.bicep' = {
  name: 'deployWebApp'
  params: {
    location: location
    webAppName: webAppName
    appServicePlanName: appServicePlanName
  }
}

module keyVaultModule './modules/keyvault.bicep' = {
  name: 'deployKeyVault'
  params: {
    location: location
    keyVaultName: keyVaultName
    webAppPrincipalId: webAppModule.outputs.webAppPrincipalId
  }
}

module roleAssignmentModule './modules/roleAssignment.bicep' = {
  name: 'assignRoleToWebApp'
  params: {
    principalId: webAppModule.outputs.webAppPrincipalId
    keyVaultResourceId: keyVaultModule.outputs.keyVaultResourceId
    webAppResourceId: webAppModule.outputs.webAppResourceId
  }
}

module addSecretModule './modules/secrets.bicep' = {
  name: 'addSecretToKeyVault'
  params: {
    keyVaultName: keyVaultName
    secretName: secretName
    secretValue: secretValue
  }
  dependsOn: [
    keyVaultModule
  ]
}

module addAppSettingsModule './modules/appSettings.bicep' = {
  name: 'addAppSettingsToWebApp'
  params: {
    webAppName: webAppName
    keyVaultName: keyVaultName
    secretName: secretName
  }
  dependsOn: [
    roleAssignmentModule
    addSecretModule
  ]
}
