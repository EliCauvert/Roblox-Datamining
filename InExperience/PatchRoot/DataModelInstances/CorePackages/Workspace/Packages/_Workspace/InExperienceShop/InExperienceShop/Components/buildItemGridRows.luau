-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local _ = require(script.Parent.Parent.Types)

local function getItemSlotCost(p1, Count, Callback): number --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
	return if Callback(p1, Count) then 2 else 1
end

local function buildUniformRows(p1, p2: number)
	local List = {}
	
	for i = 1, #p1, p2 do
		local T = {}
		table.move(p1, i, math.min(i + p2 - 1, #p1), 1, T)
		table.insert(List, T)
	end
	return List
end

return {
	ROBUX_TILE_SLOT_COST = 2,
	buildItemGridRows = function(p3, p4, p5)
		-- upvalues: buildUniformRows (copy), getItemSlotCost (copy)
		if p5 == nil then
			return (buildUniformRows(p3, p4))
		end
		local List = {}
		local Index = 1
		while Index <= #p3 do
			local List1 = {}
			local Total = 0
			local Count = 1
			while Index <= #p3 do
				local v1 = p3[Index]
				local ItemSlotCost: number = getItemSlotCost(v1, Count, p5)
				
				if p4 < Total + ItemSlotCost and #List1 > 0 then break end
				table.insert(List1, v1)
				Total += ItemSlotCost
				Index += 1
				Count += 1
				
				if p4 <= Total then break end
			end
			table.insert(List, List1)
		end
		return List
	end
}