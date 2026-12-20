local InputHandlersModule = require(script:FindFirstAncestor("AppFocus").Parent.InputHandlers)

return function(Callback, Callback1)
	-- upvalues: InputHandlersModule (copy)
	local Flag = false
	local HandleInputResult = InputHandlersModule.handleInput({
		onPress = function()
			-- upvalues: Flag (ref), Callback (copy)
			Flag = Callback(false)
		end,
		onRelease = function(p1)
			-- upvalues: Callback (copy), Flag (ref), Callback1 (copy)
			local EventData = p1.eventData
			local IsImmediateDispatch: boolean = EventData ~= nil and EventData.immediateDispatch == true
			Flag = false
			
			if not (if IsImmediateDispatch then Callback(false) else Flag) then
				Callback1(p1)
				
				return
			end
		end
	})
	
	return function(p1)
		-- upvalues: Flag (ref), HandleInputResult (copy)
		local EventData = p1.eventData
		
		if EventData ~= nil and EventData.UserInputState == Enum.UserInputState.Cancel then
			Flag = false
		end
		HandleInputResult(p1)
	end
end