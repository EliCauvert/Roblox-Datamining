local ContextActionService = game:GetService("ContextActionService")

return function(ActionName, p1, Callback1, Callback)
	-- upvalues: ContextActionService (copy)
	ContextActionService:BindCoreActionAtPriority(ActionName, function(_, UserInputState)
		-- upvalues: Callback (copy), Callback1 (copy)
		if not Callback() then
			return Enum.ContextActionResult.Pass
		end
		if UserInputState == Enum.UserInputState.Begin then
			Callback1()
		end
		return Enum.ContextActionResult.Sink
	end, false, 2001, p1)
	
	return function()
		-- upvalues: ContextActionService (upval), ActionName (copy)
		ContextActionService:UnbindCoreAction(ActionName)
	end
end