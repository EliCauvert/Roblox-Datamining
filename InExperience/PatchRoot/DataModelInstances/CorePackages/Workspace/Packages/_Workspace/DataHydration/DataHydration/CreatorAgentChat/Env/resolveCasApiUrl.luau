-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UrlBase = require(script:FindFirstAncestor("DataHydration").Parent.UrlBuilder).UrlBase
local ResolveAcpUrlModule = require(script.Parent.resolveAcpUrl)

return function(Text): string
	-- upvalues: ResolveAcpUrlModule (copy), UrlBase (copy)
	local SitetestNumber = ResolveAcpUrlModule.resolveCreatorAgentAcp().sitetestNumber
	
	return if SitetestNumber == nil then UrlBase.APIS .. Text else `https://apis.sitetest{SitetestNumber}.robloxlabs.com{Text}`
end