-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DisplacedBehaviorModule = require(Foundation.Providers.ScreenRegion.DisplacedBehavior)
local RegionOrderModule = require(Foundation.Providers.ScreenRegion.RegionOrder)
local _ = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local _ = require(Foundation.Providers.ScreenRegion.regionPolicies)

local function ranksAbove(p1, p2, p3): boolean
	-- upvalues: RegionOrderModule (copy)
	if p3.order == RegionOrderModule.Priority then
		local Priority = p1.priority or 0
		local Priority1 = p2.priority or 0
		
		if Priority ~= Priority1 then
			return Priority1 < Priority
		end
	end
	local ClaimedAt = p1.claimedAt or 0
	local ClaimedAt1 = p2.claimedAt or 0
	
	return if ClaimedAt == ClaimedAt1 then p2.id < p1.id else ClaimedAt1 < ClaimedAt
end

return function(List, p1)
	-- upvalues: RegionOrderModule (copy), DisplacedBehaviorModule (copy)
	local List1 = {}
	
	for _, Value in List do
		if Value.isOpen and not Value.isDismissed then
			table.insert(List1, Value)
		end
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: p1 (copy), RegionOrderModule (upval)
		if p1.order == RegionOrderModule.Priority then
			local Priority = A.priority or 0
			local Priority1 = B.priority or 0
			
			if Priority ~= Priority1 then
				return Priority1 < Priority
			end
		end
		local ClaimedAt = A.claimedAt or 0
		local ClaimedAt1 = B.claimedAt or 0
		
		return if ClaimedAt == ClaimedAt1 then B.id < A.id else ClaimedAt1 < ClaimedAt
	end)
	local T = {}
	local Dismissed = {}
	local Count = 0
	local T1 = {}
	
	for _, Value in List1 do
		local CapacityPerKindEntry = if p1.capacityPerKind then p1.capacityPerKind[Value.kind] else nil
		local Entry = T1[Value.kind] or 0
		
		if Count < p1.capacity and (CapacityPerKindEntry == nil or Entry < CapacityPerKindEntry) then
			T[Value.id] = Value
			Count += 1
			T1[Value.kind] = Entry + 1
		elseif p1.displaced[Value.kind] == DisplacedBehaviorModule.Dismiss then
			Dismissed[Value.id] = true
		end
	end
	local Visible = {}
	local Flag = nil
	
	for i, Value in T do
		Flag = false
		
		if p1.sequential and not Value.isMounted then
			for _, Value1 in List do
				if Value1.isMounted and T[Value1.id] == nil then
					Flag = true
					break
				end
			end
		end
		Visible[i] = not Flag
	end
	return { visible = Visible, dismissed = Dismissed }
end