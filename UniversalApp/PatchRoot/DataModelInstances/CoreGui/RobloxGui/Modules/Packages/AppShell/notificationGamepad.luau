local ActionMapModule = require(script:FindFirstAncestor("AppShell").Parent.Adaptivity.Input.actionMap)

return {
	progress = function(p1): number
		-- upvalues: ActionMapModule (copy)
		local HoldToEnterOverlay = ActionMapModule.holdOf("HoldToEnterOverlay")
		
		return if HoldToEnterOverlay == nil then 0 else math.clamp((p1 - HoldToEnterOverlay.intentSec) / (HoldToEnterOverlay.holdSec - HoldToEnterOverlay.intentSec), 0, 1)
	end,
	focusTarget = function(p1): number?
		if p1 == nil or #p1 == 0 then
			return nil
		end
		for i = 1, math.min(#p1, 2) do
			if p1[i].variant == "Growth" then
				return i
			end
		end
		return 1
	end
}