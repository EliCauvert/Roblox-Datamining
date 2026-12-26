-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ContextActionService = game:GetService("ContextActionService")
local UseEffectFunction = require(script:FindFirstAncestor("AppChat").Parent.React).useEffect
local List = {
	Enum.PlayerActions.CharacterForward, Enum.PlayerActions.CharacterBackward,
	Enum.PlayerActions.CharacterLeft, Enum.PlayerActions.CharacterRight,
	Enum.PlayerActions.CharacterJump, Enum.KeyCode.LeftShift,
	Enum.KeyCode.RightShift, Enum.KeyCode.Tab, Enum.UserInputType.Gamepad1,
	Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3,
	Enum.UserInputType.Gamepad4, Enum.UserInputType.Touch,
	Enum.UserInputType.Keyboard, Enum.UserInputType.MouseButton1,
	Enum.UserInputType.MouseButton2
}

return function(p1)
	-- upvalues: UseEffectFunction (copy), ContextActionService (copy), List (copy)
	UseEffectFunction(function()
		-- upvalues: p1 (copy), ContextActionService (upval), List (upval)
		if p1 then
			ContextActionService:BindCoreActionAtPriority("AppChatDisableGameControls", function(_, _, Input)
				return if Input.KeyCode == Enum.KeyCode.Escape then Enum.ContextActionResult.Pass else Enum.ContextActionResult.Sink
			end, false, Enum.ContextActionPriority.Low.Value, unpack(List))
		end
		return function()
			-- upvalues: p1 (upval), ContextActionService (upval)
			if p1 then
				ContextActionService:UnbindCoreAction("AppChatDisableGameControls")
			end
		end
	end, { p1 })
end