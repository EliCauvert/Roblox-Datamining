-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local _ = require(script.Parent.ItemAnchors)
local ItemVisibilityModule = require(script.Parent.ItemVisibility)
local Config = { purchasable = 3, resale = 3, owned = 2, unavailable = 1 }

return {
	APPEAR_WEIGHT = 0.45,
	KEEP_WEIGHT = 0.3,
	PIN_WEIGHT = 0.15,
	viewCoverage = function(List): number
		-- upvalues: ItemVisibilityModule (copy)
		local Count = 0
		
		for i = 0, 71 do
			local Angle = i / 72 * 2 * math.pi
			local _Vector3 = Vector3.new(math.sin(Angle), 0, -math.cos(Angle))
			local Largest = 0
			
			for _, Value in List do
				Largest = math.max(Largest, ItemVisibilityModule.facingWeight(Value, CFrame.identity, _Vector3, Vector3.new(0, 0, 0)))
			end
			if Largest >= 0.6 then
				Count += 1
			end
		end
		return Count / 72
	end,
	priceRanks = function(List)
		local List1 = {}
		local T = {}
		
		for _, Value in List do
			if not T[Value] then
				T[Value] = true
				table.insert(List1, Value)
			end
		end
		table.sort(List1)
		local T1 = {}
		
		for i, Value in List1 do
			T1[Value] = i - 1
		end
		local T11 = {}
		
		for i1, Value1 in List do
			T11[i1] = T1[Value1]
		end
		return T11
	end,
	score = function(Scale, p1, p2: number, Scale1: number): number
		-- upvalues: Config (copy)
		return Config[p1] * 10000 + Scale1 * 2 + Scale * ((1 - p2) * 0.8 + 1)
	end,
	isLastResort = function(p1): boolean
		return p1 == "unavailable"
	end,
	isEligible = function(p1: number, p2, p3): boolean
		return if p3 then p1 > 0.15 else (if p2 then 0.3 else 0.45) <= p1
	end
}