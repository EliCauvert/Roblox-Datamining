local SignalsModule = require(script:FindFirstAncestor("AppTelemetry").Parent.Signals)
local TabActionTypesModule = require(script.Parent.TabActionTypes)

return function(p1, NotificationService)
	-- upvalues: SignalsModule (copy), TabActionTypesModule (copy)
	return SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), TabActionTypesModule (upval), NotificationService (copy)
		p1.state.contexts(p2)
		
		if p1.state.lastCause(false) ~= "tab-press" then return end
		local ActiveResult = p1.active(false)
		local Subtab = ActiveResult.subtab or ActiveResult.screen
		local TabActionTypesModuleEntry = if Subtab then TabActionTypesModule[Subtab.name] else nil
		
		if TabActionTypesModuleEntry then
			NotificationService:ActionTaken(TabActionTypesModuleEntry)
		end
	end)
end