local Foundation = script:FindFirstAncestor("Foundation")
local LoggerModule = require(Foundation.Utility.Logger)
local _ = require(Foundation.Enums.TransientTier)
local SpatialSpecModule = require(script.Parent.spatialSpec)

return function()
	-- upvalues: SpatialSpecModule (copy), LoggerModule (copy)
	local t = {}
	local t1 = {}
	
	local function findFreeSlot(Tier): number
		-- upvalues: t (copy), SpatialSpecModule (upval)
		local Entry = t[Tier] or {}
		local SlotCountDelta = SpatialSpecModule.getSlotCount(Tier) - 1
		
		for i = 0, SlotCountDelta do
			if Entry[i] == nil then
				return i
			end
		end
		return SlotCountDelta
	end
	
	return {
		peekSlot = function(p1)
			-- upvalues: findFreeSlot (copy)
			return (findFreeSlot(p1))
		end,
		claimSlot = function(Tier, Key)
			-- upvalues: t1 (copy), t (copy), findFreeSlot (copy), LoggerModule (upval)
			local Entry = t1[Key]
			
			if Entry then
				if Entry.tier == Tier then
					return Entry.index
				end
				local Entry1 = t1[Key]
				
				if Entry1 ~= nil then
					t1[Key] = nil
					local Entry2 = t[Entry1.tier]
					
					if Entry2 and Entry2[Entry1.index] == Key then
						Entry2[Entry1.index] = nil
					end
				end
			end
			local FreeSlot = findFreeSlot(Tier)
			local Entry1 = t[Tier] or {}
			t[Tier] = Entry1
			
			if Entry1[FreeSlot] == nil then
				Entry1[FreeSlot] = Key
			else
				LoggerModule:warning(string.format("Tier '%s' has no free slots. Sharing slot %d, so the surfaces in it may overlap.", Tier, FreeSlot))
			end
			t1[Key] = { tier = Tier, index = FreeSlot }
			
			return FreeSlot
		end,
		releaseSlot = function(Key)
			-- upvalues: t1 (copy), t (copy)
			local Entry = t1[Key]
			
			if Entry == nil then return end
			t1[Key] = nil
			local Entry1 = t[Entry.tier]
			
			if Entry1 and Entry1[Entry.index] == Key then
				Entry1[Entry.index] = nil
			end
		end
	}
end