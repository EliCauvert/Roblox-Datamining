local FFlagLuaAppSduiFullBleedHeroThemeBackground = require(script:FindFirstAncestor("ServerDrivenUi").Parent.SharedFlags).FFlagLuaAppSduiFullBleedHeroThemeBackground
local v1 = if FFlagLuaAppSduiFullBleedHeroThemeBackground then 1 else nil

local function _(Value: number, p1: number): number
	return math.clamp(Value, 0, 1) ^ p1
end

local function buildTransparencySequence(Callback): NumberSequence
	local List = {}
	
	for i = 0, 19 do
		local IRatio = i / 19
		table.insert(List, NumberSequenceKeypoint.new(IRatio, 1 - Callback(IRatio)))
	end
	return NumberSequence.new(List)
end

local _ = function(p1: number, p2)
	return if p1 == nil or p1 ~= p1 or p1 <= 0 or p1 == 1e999 then p2 else p1
end

return function(p1: number, p2: number, p3: number)
	-- upvalues: FFlagLuaAppSduiFullBleedHeroThemeBackground (copy), v1 (copy), buildTransparencySequence (copy)
	local v2 = if p1 == nil or p1 ~= p1 or p1 <= 0 or p1 == 1e999 then 2.5 else p1
	local v3 = if p2 == nil or p2 ~= p2 or p2 <= 0 or p2 == 1e999 then 1.5 else p2
	local v4 = if FFlagLuaAppSduiFullBleedHeroThemeBackground then if p3 == nil or p3 ~= p3 or p3 <= 0 or p3 == 1e999 then v1 else p3 else nil
	
	return {
		bottomFadeTransparency = buildTransparencySequence(function(Value: number): number
			-- upvalues: v2 (copy)
			return math.clamp(Value, 0, 1) ^ v2
		end),
		cornerScrimTransparency = buildTransparencySequence(function(p4: number): number
			-- upvalues: v3 (copy)
			return math.clamp(1 - p4, 0, 1) ^ v3
		end),
		themeFadeTransparency = if FFlagLuaAppSduiFullBleedHeroThemeBackground and v4 then buildTransparencySequence(function(p4: number): number
			-- upvalues: v4 (copy)
			return math.clamp(1 - p4, 0, 1) ^ v4
		end) else nil
	}
end