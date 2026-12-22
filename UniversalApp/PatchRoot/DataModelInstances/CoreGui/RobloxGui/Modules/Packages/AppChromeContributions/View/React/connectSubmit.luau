local Parent = script:FindFirstAncestor("AppChromeContributions").Parent

return function(TextBox, Callback, Callback1)
	-- upvalues: Parent (copy)
	local ConfirmsOnFocusLostModule = require(Parent.SearchHeaderWidget.confirmsOnFocusLost)
	local Flag = false
	
	local function _()
		-- upvalues: Flag (ref), Callback (copy), TextBox (copy)
		if not Flag then
			Flag = true
			Callback(TextBox.Text)
			
			return
		end
	end
	
	local FocusedConnection = TextBox.Focused:Connect(function()
		-- upvalues: Flag (ref)
		Flag = false
	end)
	local FocusLostConnection = TextBox.FocusLost:Connect(function(EnterPressed)
		-- upvalues: ConfirmsOnFocusLostModule (copy), Callback1 (copy), Flag (ref), Callback (copy), TextBox (copy)
		if ConfirmsOnFocusLostModule(EnterPressed, Callback1()) then
			if Flag then return end
			Flag = true
			Callback(TextBox.Text)
		end
	end)
	local ReturnPressedFromOnScreenKeyboardConnection = TextBox.ReturnPressedFromOnScreenKeyboard:Connect(function()
		-- upvalues: TextBox (copy), Flag (ref), Callback (copy)
		TextBox:ReleaseFocus()
		
		if not Flag then
			Flag = true
			Callback(TextBox.Text)
			
			return
		end
	end)
	
	return function()
		-- upvalues: FocusedConnection (copy), FocusLostConnection (copy), ReturnPressedFromOnScreenKeyboardConnection (copy)
		FocusedConnection:Disconnect()
		FocusLostConnection:Disconnect()
		ReturnPressedFromOnScreenKeyboardConnection:Disconnect()
	end
end