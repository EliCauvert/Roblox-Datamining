-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local ContextActionService = game:GetService("ContextActionService")
local ReactModule = require(Parent.React)
local NewValue = Enum.ContextActionPriority.High.Value + 1

return function(p1, p2)
	-- upvalues: ContextActionService (copy), ReactModule (copy), NewValue (copy)
	local p3 = p2 or ContextActionService
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p3 (copy), NewValue (upval)
		if p1 then
			p3:BindCoreActionAtPriority("InterventionDialogSinkCoreShortcuts", function()
				return Enum.ContextActionResult.Sink
			end, false, NewValue, Enum.KeyCode.Escape, Enum.KeyCode.Tab, Enum.KeyCode.ButtonStart)
			
			return function()
				-- upvalues: p3 (upval)
				p3:UnbindCoreAction("InterventionDialogSinkCoreShortcuts")
			end
		else
			return nil
		end
	end, { p1, p3 })
end