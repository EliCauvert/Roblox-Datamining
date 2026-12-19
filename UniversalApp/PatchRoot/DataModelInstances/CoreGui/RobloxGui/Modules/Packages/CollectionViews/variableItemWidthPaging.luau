local function _(p1: number, p2): number
	return p1 + (if p1 > 0 then p2 else 0)
end

local _ = function(p1, p2, p3, p4): number
	local Total = 0
	
	for i = p1, 1, -1 do
		local v1: number = p2[i]
		Total += v1 + (if v1 > 0 then p3 else 0)
		
		if p4 <= Total then
			return i
		end
	end
	return 1
end

return table.freeze({
	getTarget = function(p5, p6: number, MaxValue1: number, p7, p8, p9)
		local Count = 0
		local Total = 0
		
		for i = math.max(p6, 1), MaxValue1 do
			local v2: number = p7[i]
			Total += v2 + (if v2 > 0 then p8 else 0)
			
			if p9 <= Total then break end
			Count += 1
		end
		local ClampedValue = math.clamp(math.max(1, Count) * p5, -MaxValue1, MaxValue1)
		local CanvasX = 0
		
		for i1 = 0, math.clamp(p6 + ClampedValue, 0, MaxValue1) do
			local v3: number = p7[i1]
			CanvasX += v3 + (if v3 > 0 then p8 else 0)
		end
		local config = { canvasX = CanvasX }
		local Value = p6 + ClampedValue
		local MinValue = 0
		local Total1 = 0
		local MaxValue = 1
		
		for i2 = MaxValue1, 1, -1 do
			local v4: number = p7[i2]
			Total1 += v4 + (if v4 > 0 then p8 else 0)
			
			if p9 > Total1 then
				continue
			end
			MaxValue = i2
			break
		end
		config.scrollIndex = math.clamp(Value, MinValue, MaxValue)
		
		return config
	end,
	clampCanvasX = function(Value: number, p10, p11): number
		return (math.round((math.clamp(Value, 0, (math.max(0, p10 - p11))))))
	end
})