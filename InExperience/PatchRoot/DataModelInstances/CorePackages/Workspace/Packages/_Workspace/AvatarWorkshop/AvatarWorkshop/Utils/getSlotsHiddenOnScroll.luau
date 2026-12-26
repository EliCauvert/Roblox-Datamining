-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return {
	HIDE_DISTANCE = 8,
	SHOW_DISTANCE = 8,
	getInitialState = function()
		return { isHidden = false, anchorY = nil }
	end,
	getNextState = function(InitialState, Value: number, p1: number, p2)
		local ClampedValue = math.clamp(Value, 0, (math.max(p1, 0)))
		
		if ClampedValue <= p2 then
			return if InitialState.isHidden or InitialState.anchorY ~= ClampedValue then { isHidden = false, anchorY = ClampedValue } else InitialState
		end
		local AnchorY: number = InitialState.anchorY
		
		if AnchorY == nil then
			return { isHidden = InitialState.isHidden, anchorY = ClampedValue }
		elseif InitialState.isHidden then
			local Largest = math.max(AnchorY, ClampedValue)
			
			return if Largest - ClampedValue >= 8 then { isHidden = false, anchorY = ClampedValue } elseif Largest == AnchorY then InitialState else { isHidden = true, anchorY = Largest }
		else
			local Smallest = math.min(AnchorY, ClampedValue)
			
			return if ClampedValue - Smallest >= 8 then { isHidden = true, anchorY = ClampedValue } elseif Smallest == AnchorY then InitialState else { isHidden = false, anchorY = Smallest }
		end
	end
}