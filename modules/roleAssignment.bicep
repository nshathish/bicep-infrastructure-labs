param principalId string
param keyVaultResourceId string
param webAppResourceId string

resource roleAssignment 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(webAppResourceId, keyVaultResourceId, principalId, 'roleAssignment')
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '4633458b-17de-408a-b874-0445c86b69e6') // Key Vault Secrets User
    principalId: principalId    
    principalType: 'ServicePrincipal'
  }
}
