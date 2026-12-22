local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local Signal, Signal2 = SignalsModule.createSignal(UserInputService.TouchEnabled)
	local Connection = UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(function()
		-- upvalues: Signal2 (copy), UserInputService (copy)
		Signal2(UserInputService.TouchEnabled)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end