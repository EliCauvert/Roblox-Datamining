local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local Signal, Signal2 = SignalsModule.createSignal(UserInputService:GetFocusedTextBox() ~= nil)
	local Tbl = {}
	
	local function emit(p1, p2)
		-- upvalues: Tbl (copy)
		for i in table.clone(Tbl) do
			if Tbl[i] then
				i(p1, p2)
			end
		end
	end
	
	local Connections = {
		UserInputService.TextBoxFocused:Connect(function(TextboxFocused)
			-- upvalues: Signal2 (copy), emit (copy)
			Signal2(true)
			emit("focused", TextboxFocused)
		end),
		UserInputService.TextBoxFocusReleased:Connect(function(TextboxReleased)
			-- upvalues: Signal2 (copy), UserInputService (copy), emit (copy)
			Signal2(UserInputService:GetFocusedTextBox() ~= nil)
			emit("released", TextboxReleased)
		end)
	}
	
	return Signal, function()
		-- upvalues: UserInputService (copy)
		return UserInputService:GetFocusedTextBox()
	end, function(Key)
		-- upvalues: Tbl (copy)
		Tbl[Key] = true
		
		return function()
			-- upvalues: Tbl (upval), Key (copy)
			Tbl[Key] = nil
		end
	end, function()
		-- upvalues: Connections (copy), Tbl (copy)
		for _, connection in Connections do
			connection:Disconnect()
		end
		table.clear(Tbl)
	end
end