local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetSduiDefaultActionHandlerModule = require(Parent.SduiBuilder.getSduiDefaultActionHandler)

return function()
	-- upvalues: GetSduiDefaultActionHandlerModule (copy), Parent (copy)
	GetSduiDefaultActionHandlerModule().set(function(p1, p2, p3)
		-- upvalues: Parent (upval)
		require(Parent.ServerConfiguredEvents.reportServerConfiguredAction)(p1, p2, p3)
	end)
end