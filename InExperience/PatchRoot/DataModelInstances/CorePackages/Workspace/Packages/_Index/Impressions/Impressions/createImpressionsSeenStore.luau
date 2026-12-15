return function(p1)
	local Largest = math.max(p1 or 1024, 1)
	local t = {}
	local List = {}
	
	local function createEntry(Key)
		-- upvalues: t (copy), List (copy), Largest (copy)
		local config = { version = nil, hasVersion = false, seen = {} }
		t[Key] = config
		table.insert(List, Key)
		while Largest < #List do
			t[table.remove(List, 1)] = nil
		end
		return config
	end
	
	local function _(p2)
		-- upvalues: t (copy), createEntry (copy)
		return t[p2] or createEntry(p2)
	end
	
	return {
		markSeen = function(p2, p3): boolean
			-- upvalues: t (copy), createEntry (copy)
			local Entry = t[p2] or createEntry(p2)
			
			if Entry.seen[p3] then
				return false
			else
				Entry.seen[p3] = true
				
				return true
			end
		end,
		markSeenItem = function(p2, Key, p3): boolean
			-- upvalues: t (copy), createEntry (copy)
			local Entry = t[p2] or createEntry(p2)
			local ItemIds = Entry.itemIds
			local ItemIds1 = nil
			
			if ItemIds == nil or Entry.itemIdsVersion ~= Entry.version then
				ItemIds1 = {}
				Entry.itemIds = ItemIds1
				Entry.itemIdsVersion = Entry.version
			else
				ItemIds1 = ItemIds
			end
			if Entry.seen[Key] and ItemIds1[Key] == p3 then
				return false
			else
				Entry.seen[Key] = true
				ItemIds1[Key] = p3
				
				return true
			end
		end,
		syncVersion = function(p2, Version): boolean
			-- upvalues: t (copy), createEntry (copy)
			local Entry = t[p2]
			
			if Entry == nil then
				Entry = createEntry(p2)
			end
			if not Entry.hasVersion then
				Entry.version = Version
				Entry.hasVersion = true
				
				return false
			elseif Entry.version == Version then
				return false
			else
				Entry.version = Version
				table.clear(Entry.seen)
				
				return true
			end
		end,
		clear = function(p2)
			-- upvalues: t (copy)
			local Entry = t[p2]
			
			if Entry ~= nil then
				table.clear(Entry.seen)
			end
		end,
		hasSeen = function(p2, p3): boolean
			-- upvalues: t (copy)
			local Entry = t[p2]
			
			return Entry ~= nil and Entry.seen[p3] == true
		end
	}
end