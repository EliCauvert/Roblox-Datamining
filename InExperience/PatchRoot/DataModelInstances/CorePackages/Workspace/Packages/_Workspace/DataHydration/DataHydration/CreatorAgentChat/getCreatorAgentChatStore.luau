local Parent = script:FindFirstAncestor("DataHydration").Parent
local SignalsModule = require(Parent.Signals)
local CreateCreatorAgentChatStoreModule = require(script.Parent.createCreatorAgentChatStore)
local GetDefaultAuthHeadersModule = require(script.Parent.Acp.getDefaultAuthHeaders)
local _ = require(script.Parent.types)
local WireCapDeliveryModule = require(script.Parent.Acp.wireCapDelivery)

if require(script.Parent.FFlagBuildExperienceUseBuildUI) then
	return SignalsModule.createComputed(function()
		-- upvalues: Parent (copy), CreateCreatorAgentChatStoreModule (copy), GetDefaultAuthHeadersModule (copy), WireCapDeliveryModule (copy)
		local CASDataHydration = require(Parent.BuildUI).CASDataHydration
		local ResolveCreatorAgentAcpResult = CASDataHydration.resolveCreatorAgentAcp()
		CASDataHydration.debug.log("info", "creating CreatorAgentChatStore", {
			acpUrl = ResolveCreatorAgentAcpResult.url,
			gateway = ResolveCreatorAgentAcpResult.gateway,
			sitetestNumber = ResolveCreatorAgentAcpResult.sitetestNumber,
			capRtnNamespace = CASDataHydration.CapRtnNamespace
		})
		local CreatorAgentChatStoreModule = CreateCreatorAgentChatStoreModule({
			baseUrl = ResolveCreatorAgentAcpResult.url,
			getAuthHeaders = GetDefaultAuthHeadersModule
		})
		WireCapDeliveryModule(CreatorAgentChatStoreModule)
		
		return CreatorAgentChatStoreModule
	end)
else
	local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
	local DebugModule = require(script.Parent.debug)
	local ResolveCreatorAgentAcpFunction = require(script.Parent.Env.resolveAcpUrl).resolveCreatorAgentAcp
	
	return SignalsModule.createComputed(function()
		-- upvalues: ResolveCreatorAgentAcpFunction (copy), DebugModule (copy), AcpProtocolModule (copy), CreateCreatorAgentChatStoreModule (copy), GetDefaultAuthHeadersModule (copy), WireCapDeliveryModule (copy)
		local ResolveCreatorAgentAcpResult = ResolveCreatorAgentAcpFunction()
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
end