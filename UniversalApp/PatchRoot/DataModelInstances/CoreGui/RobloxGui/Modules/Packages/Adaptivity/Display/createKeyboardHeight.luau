local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

return function(Object)
	-- upvalues: SignalsModule (copy)
	local function _()
		-- upvalues: Object (copy)
		return if Object.OnScreenKeyboardVisible then Object.OnScreenKeyboardSize.Y else 0
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(if Object.OnScreenKeyboardVisible then Object.OnScreenKeyboardSize.Y else 0)
	
	local function update()
		-- upvalues: Signal2 (copy), Object (copy)
		Signal2(if Object.OnScreenKeyboardVisible then Object.OnScreenKeyboardSize.Y else 0)
	end
	
	local Connection = Object:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(update)
	local Connection1 = Object:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(update)
	
	return Signal, function()
		-- upvalues: Connection (copy), Connection1 (copy)
		Connection:Disconnect()
		Connection1:Disconnect()
	end
end