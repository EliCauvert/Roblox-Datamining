-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local CreateCreatorAgentChatStoreModule = require(script.Parent.createCreatorAgentChatStore)
local DebugModule = require(script.Parent.debug)
local GetDefaultAuthHeadersModule = require(script.Parent.Acp.getDefaultAuthHeaders)
local ResolveAcpUrlModule = require(script.Parent.Env.resolveAcpUrl)
local _ = require(script.Parent.types)
local WireCapDeliveryModule = require(script.Parent.Acp.wireCapDelivery)

return SignalsModule.createComputed(function()
	-- upvalues: ResolveAcpUrlModule (copy), DebugModule (copy), AcpProtocolModule (copy), CreateCreatorAgentChatStoreModule (copy), GetDefaultAuthHeadersModule (copy), WireCapDeliveryModule (copy)
	local ResolveCreatorAgentAcpResult = ResolveAcpUrlModule.resolveCreatorAgentAcp()
	DebugModule.log("info", "creating CreatorAgentChatStore", {
		acpUrl = ResolveCreatorAgentAcpResult.url,
		gateway = ResolveCreatorAgentAcpResult.gateway,
		sitetestNumber = ResolveCreatorAgentAcpResult.sitetestNumber,
		capRtnNamespace = AcpProtocolModule.CapRtnNamespace
	})
	local CreatorAgentChatStoreModule = CreateCreatorAgentChatStoreModule({
		baseUrl = ResolveCreatorAgentAcpResult.url,
		getAuthHeaders = GetDefaultAuthHeadersModule
	})
	WireCapDeliveryModule(CreatorAgentChatStoreModule)
	
	return CreatorAgentChatStoreModule
end)