local SignalsModule = require(script:FindFirstAncestor("SduiVerticalFeed").Parent.Signals)

return function(p1, Callback, Callback1)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local function onTrailingPlaceholderFrame(p2, p3)
		-- upvalues: Signal2 (copy), Signal (copy)
		if p3 then
			Signal2(p2)
			
			return
		end
		if Signal(false) == p2 then
			Signal2(nil)
		end
	end
	
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	p1.scope.effect(function(p2)
		-- upvalues: Signal (copy), Callback (copy), Callback1 (copy), Signal2_1 (copy)
		local SignalResult = Signal(p2)
		local CallbackResult = Callback(p2)
		
		if SignalResult ~= nil and CallbackResult ~= nil then
			local function measure()
				-- upvalues: Signal2_1 (upval), SignalResult (copy), CallbackResult (copy)
				Signal2_1(SignalResult.AbsolutePosition.Y - CallbackResult.AbsolutePosition.Y + CallbackResult.CanvasPosition.Y)
			end
			
			local Connection = SignalResult:GetPropertyChangedSignal("AbsolutePosition"):Connect(measure)
			local Connection1 = CallbackResult:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(measure)
			local Connection2 = CallbackResult:GetPropertyChangedSignal("CanvasPosition"):Connect(measure)
			Signal2_1(SignalResult.AbsolutePosition.Y - CallbackResult.AbsolutePosition.Y + CallbackResult.CanvasPosition.Y)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy), Connection2 (copy)
				Connection:Disconnect()
				Connection1:Disconnect()
				Connection2:Disconnect()
			end
		elseif not Callback1(p2) then
			Signal2_1(nil)
		end
	end)
	
	return {
		getRealContentEnd = Signal1,
		onTrailingPlaceholderFrame = onTrailingPlaceholderFrame
	}
end