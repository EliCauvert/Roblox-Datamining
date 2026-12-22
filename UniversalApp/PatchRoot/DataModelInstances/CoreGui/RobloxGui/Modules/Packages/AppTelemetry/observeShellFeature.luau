local SignalsModule = require(script:FindFirstAncestor("AppTelemetry").Parent.Signals)
local AppShellFeaturesModule = require(script.Parent.AppShellFeatures)

return function(p1, NotificationService)
	-- upvalues: SignalsModule (copy), AppShellFeaturesModule (copy)
	local v1 = nil
	
	return SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v1 (ref), NotificationService (copy), AppShellFeaturesModule (upval)
		local CurrentRouteResult = p1.navigation.currentRoute(p2)
		
		if CurrentRouteResult ~= nil and CurrentRouteResult ~= v1 then
			v1 = CurrentRouteResult
			NotificationService:SwitchedToAppShellFeature(AppShellFeaturesModule[CurrentRouteResult] or Enum.AppShellFeature.None)
			
			return
		end
	end)
end