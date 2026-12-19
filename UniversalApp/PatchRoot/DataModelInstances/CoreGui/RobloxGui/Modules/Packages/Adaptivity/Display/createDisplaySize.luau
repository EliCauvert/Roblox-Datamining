local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

return function(Object)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(Object.ViewportDisplaySize)
	local Connection = Object:GetPropertyChangedSignal("ViewportDisplaySize"):Connect(function()
		-- upvalues: Signal2 (copy), Object (copy)
		Signal2(Object.ViewportDisplaySize)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end