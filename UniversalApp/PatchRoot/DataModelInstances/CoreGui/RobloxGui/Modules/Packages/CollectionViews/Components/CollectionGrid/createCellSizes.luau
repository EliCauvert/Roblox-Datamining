local SignalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Signals)

return function(Callback, Callback1)
	-- upvalues: SignalsModule (copy)
	return {
		cellPadding = SignalsModule.createComputed(function(p1): UDim2
			-- upvalues: Callback (copy), Callback1 (copy)
			local CallbackResult = Callback(p1)
			local CallbackResult1: number = Callback1(p1)
			local CallbackResultDelta = CallbackResult1 - 1
			local FlooredDelta = math.floor(CallbackResultDelta / CallbackResult1 * CallbackResult.gutter) * CallbackResult1 - CallbackResult.gutter * CallbackResultDelta
			
			return UDim2.new(0, if CallbackResultDelta > 0 then CallbackResult.gutter + FlooredDelta / CallbackResultDelta else CallbackResult.gutter, 0, CallbackResult.rowGap)
		end),
		cellSize = SignalsModule.createComputed(function(p1): UDim2
			-- upvalues: Callback (copy), Callback1 (copy)
			local CallbackResult = Callback(p1)
			local CallbackResult1: number = Callback1(p1)
			
			return UDim2.new(1 / CallbackResult1, math.floor(-((CallbackResult1 - 1) / CallbackResult1) * CallbackResult.gutter), 0, CallbackResult.itemHeight)
		end)
	}
end