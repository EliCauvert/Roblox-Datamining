local RegionQueuePoliciesModule = require(script.Parent.regionQueuePolicies)
local ResolveRegionQueueModule = require(script.Parent.resolveRegionQueue)

return function(p1)
	-- upvalues: RegionQueuePoliciesModule (copy), ResolveRegionQueueModule (copy)
	local RegionQueuePoliciesModule1 = if p1 == nil then RegionQueuePoliciesModule else p1
	local t = {}
	local ClaimedAt = 0
	
	local function recomputeRegion(p2)
		-- upvalues: t (copy), RegionQueuePoliciesModule1 (copy), ResolveRegionQueueModule (upval)
		local Entry = t[p2]
		
		if Entry == nil then return end
		local RegionQueuePoliciesModuleEntry = RegionQueuePoliciesModule1[p2]
		
		if RegionQueuePoliciesModuleEntry == nil then
			for _, value in Entry do
				local State = { isDismissed = false, isVisible = value.isOpen }
				
				if State.isVisible ~= value.state.isVisible or State.isDismissed ~= value.state.isDismissed then
					value.state = State
					value.onChange(State)
				end
			end
			return
		else
			local List = {}
			
			for _, value1 in Entry do
				table.insert(List, value1)
			end
			local ResolveRegionQueueModuleResult = ResolveRegionQueueModule(List, RegionQueuePoliciesModuleEntry)
			
			for i in ResolveRegionQueueModuleResult.dismissed do
				Entry[i].isDismissed = true
			end
			for i1, State1 in Entry do
				local State = {
					isVisible = ResolveRegionQueueModuleResult.visible[i1] == true,
					isDismissed = State1.isDismissed
				}
				
				if State.isVisible ~= State1.state.isVisible or State.isDismissed ~= State1.state.isDismissed then
					State1.state = State
					State1.onChange(State)
				end
			end
		end
	end
	
	return {
		registerRegion = function(Key, Id, Tier, OnChange)
			-- upvalues: t (copy)
			local Entry = t[Key] or {}
			t[Key] = Entry
			Entry[Id] = {
				isOpen = false,
				isMounted = false,
				isDismissed = false,
				id = Id,
				tier = Tier,
				onChange = OnChange,
				state = { isVisible = false, isDismissed = false }
			}
		end,
		updateRegion = function(p3, p4, p5)
			-- upvalues: t (copy), ClaimedAt (ref), recomputeRegion (copy)
			local Entry = t[p3]
			local Entry1 = if Entry then Entry[p4] else nil
			
			if Entry1 == nil then return end
			if p5.isOpen then
				if not Entry1.isOpen or Entry1.claimKey ~= p5.claimKey then
					ClaimedAt += 1
					Entry1.claimedAt = ClaimedAt
				end
			else
				Entry1.claimedAt = nil
				Entry1.isDismissed = false
			end
			Entry1.isOpen = p5.isOpen
			Entry1.isMounted = p5.isMounted
			Entry1.claimKey = p5.claimKey
			Entry1.priority = p5.priority
			recomputeRegion(p3)
		end,
		unregisterRegion = function(p3, Key)
			-- upvalues: t (copy), recomputeRegion (copy)
			local Entry = t[p3]
			
			if Entry and Entry[Key] then
				Entry[Key] = nil
				recomputeRegion(p3)
			end
		end
	}
end