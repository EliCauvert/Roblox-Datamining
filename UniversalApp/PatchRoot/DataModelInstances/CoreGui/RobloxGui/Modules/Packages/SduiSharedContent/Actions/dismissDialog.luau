local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSduiRouteInfoModule = require(Parent.SduiPage.getSduiRouteInfo)

return {
	handle = function(_, _, p1, _, _)
		-- upvalues: GetSduiRouteInfoModule (copy), GetRuntimeHostFunction (copy)
		local SduiRouteInfoModule = GetSduiRouteInfoModule(p1)
		
		if SduiRouteInfoModule ~= nil and SduiRouteInfoModule.entry ~= nil then
			GetRuntimeHostFunction().navigation.dismiss(SduiRouteInfoModule.entry.key)
		end
	end
}