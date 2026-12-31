local ContextActionService = game:GetService("ContextActionService")

return function(Callback1, Callback)
	-- upvalues: ContextActionService (copy)
	ContextActionService:BindCoreActionAtPriority("AvatarWorkshopBack", function(_, UserInputState)
		-- upvalues: Callback (copy), Callback1 (copy)
		if not Callback() then
			return Enum.ContextActionResult.Pass
		end
		if UserInputState == Enum.UserInputState.Begin then
			Callback1()
		end
		return Enum.ContextActionResult.Sink
	end, false, 2001, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
	
	return function()
		-- upvalues: ContextActionService (upval)
		ContextActionService:UnbindCoreAction("AvatarWorkshopBack")
	end
end