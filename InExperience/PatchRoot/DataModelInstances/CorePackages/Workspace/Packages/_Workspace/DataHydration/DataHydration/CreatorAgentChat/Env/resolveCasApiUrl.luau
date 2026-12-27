local UrlBase = require(script:FindFirstAncestor("DataHydration").Parent.UrlBuilder).UrlBase
local ResolveAcpUrlModule = require(script.Parent.resolveAcpUrl)

return function(Text): string
	-- upvalues: ResolveAcpUrlModule (copy), UrlBase (copy)
	local SitetestNumber = ResolveAcpUrlModule.resolveCreatorAgentAcp().sitetestNumber
	
	return if SitetestNumber == nil then UrlBase.APIS .. Text else `https://apis.sitetest{SitetestNumber}.robloxlabs.com{Text}`
end