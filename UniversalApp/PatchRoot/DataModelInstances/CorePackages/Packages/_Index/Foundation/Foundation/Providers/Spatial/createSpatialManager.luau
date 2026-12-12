local CreateAffixedTrackerModule = require(script.Parent.createAffixedTracker)
local CreateRegionQueueModule = require(script.Parent.createRegionQueue)
local CreateRootRegistryModule = require(script.Parent.createRootRegistry)
local CreateSlotTrackerModule = require(script.Parent.createSlotTracker)
local _ = require(script.Parent.regionQueuePolicies)

return function(p1)
	-- upvalues: CreateAffixedTrackerModule (copy), CreateSlotTrackerModule (copy), CreateRootRegistryModule (copy), CreateRegionQueueModule (copy)
	local Count = 0
	local AffixedTrackerModule = CreateAffixedTrackerModule()
	local SlotTrackerModule = CreateSlotTrackerModule()
	local RootRegistryModule = CreateRootRegistryModule()
	local RegionQueueModule = CreateRegionQueueModule(p1)
	
	return {
		nextId = function(): number
			-- upvalues: Count (ref)
			Count += 1
			
			return Count
		end,
		setAffixed = AffixedTrackerModule.setAffixed,
		removeAffixed = AffixedTrackerModule.removeAffixed,
		getAffixedInsets = AffixedTrackerModule.getAffixedInsets,
		getAffixedOffset = AffixedTrackerModule.getAffixedOffset,
		subscribeAffixed = AffixedTrackerModule.subscribeAffixed,
		peekSlot = SlotTrackerModule.peekSlot,
		claimSlot = SlotTrackerModule.claimSlot,
		releaseSlot = SlotTrackerModule.releaseSlot,
		registerRoot = RootRegistryModule.registerRoot,
		unregisterRoot = RootRegistryModule.unregisterRoot,
		findOwner = RootRegistryModule.findOwner,
		subscribeRoots = RootRegistryModule.subscribeRoots,
		registerRegion = RegionQueueModule.registerRegion,
		updateRegion = RegionQueueModule.updateRegion,
		unregisterRegion = RegionQueueModule.unregisterRegion
	}
end