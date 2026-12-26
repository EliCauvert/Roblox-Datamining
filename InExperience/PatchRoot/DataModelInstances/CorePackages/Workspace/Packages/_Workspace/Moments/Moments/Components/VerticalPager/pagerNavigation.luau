-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Map = {
	[Enum.KeyCode.Up] = "VerticalPagerPrevious",
	[Enum.KeyCode.PageUp] = "VerticalPagerPrevious",
	[Enum.KeyCode.Down] = "VerticalPagerNext",
	[Enum.KeyCode.PageDown] = "VerticalPagerNext"
}
local Map1 = {
	[Enum.KeyCode.DPadUp] = "VerticalPagerPrevious",
	[Enum.KeyCode.DPadDown] = "VerticalPagerNext"
}

return {
	PREVIOUS_EVENT = "VerticalPagerPrevious",
	NEXT_EVENT = "VerticalPagerNext",
	KEYBOARD_KEY_EVENTS = Map,
	DPAD_KEY_EVENTS = Map1,
	buildEventMap = function(p1, p2)
		-- upvalues: Map1 (copy), Map (copy)
		if not p1 then
			return {}
		end
		local Copy = table.clone(Map1)
		
		if p2 == "focused" then
			for i, Value in Map do
				Copy[i] = Value
			end
		end
		return Copy
	end,
	thumbstickDirection = function(Value: number, p3)
		return if math.abs(Value) < p3 then nil elseif p3 <= Value then "previous" else "next"
	end,
	shouldTrackDrag = function(p3, p4)
		return not p3 or p4
	end,
	resolveWheelGesture = function(p3, p4, p5)
		return p5 <= p3 - p4, p3
	end
}