local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

return function(Object)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(Object.PreferredTextSize)
	local Connection = Object:GetPropertyChangedSignal("PreferredTextSize"):Connect(function()
		-- upvalues: Signal2 (copy), Object (copy)
		Signal2(Object.PreferredTextSize)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end