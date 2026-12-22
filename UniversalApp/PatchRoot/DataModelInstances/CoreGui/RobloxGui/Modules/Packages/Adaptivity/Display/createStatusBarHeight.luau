local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)
local ShouldUseDeviceSafeInsetsModule = require(script.Parent.shouldUseDeviceSafeInsets)

return function(Object, Callback)
	-- upvalues: ShouldUseDeviceSafeInsetsModule (copy), SignalsModule (copy)
	local Signal = nil
	
	local function v3() end
	
	if ShouldUseDeviceSafeInsetsModule then
		Signal = SignalsModule.createSignal(0)
	else
		local Signal1, Signal2 = SignalsModule.createSignal(Object.StatusBarSize.Y)
		local Connection = Object:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: Signal2 (copy), Object (copy)
			Signal2(Object.StatusBarSize.Y)
		end)
		Signal = Signal1
		
		v3 = function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end
	if Callback == nil then
		return Signal, v3
	else
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Callback (copy), Signal (ref)
			local CallbackResult: number = Callback(p1)
			
			return if CallbackResult > 0 then CallbackResult else Signal(p1)
		end), v3
	end
end