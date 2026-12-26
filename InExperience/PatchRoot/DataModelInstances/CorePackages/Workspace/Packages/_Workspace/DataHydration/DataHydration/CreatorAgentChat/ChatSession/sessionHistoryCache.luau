-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local _ = require(script.Parent.Parent.types)
local HistoryPageUtilsModule = require(script.Parent.historyPageUtils)
local ConstantsModule = require(script.Parent.constants)

return {
	createSessionHistoryCache = function(p1)
		-- upvalues: ConstantsModule (copy), HistoryPageUtilsModule (copy)
		local p2 = p1 or ConstantsModule.getMaxCachedSessionHistories()
		local T = {}
		local List = {}
		
		local function removeFromOrder(p3)
			-- upvalues: List (copy)
			for i, Value in List do
				if Value == p3 then
					table.remove(List, i)
					break
				end
			end
		end
		
		local function touch(Key) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: removeFromOrder (copy), List (copy)
			removeFromOrder(Key)
			table.insert(List, Key)
		end
		
		local function evictOldest()
			-- upvalues: List (copy), T (copy)
			local Item = List[1]
			
			if Item ~= nil then
				table.remove(List, 1)
				T[Item] = nil
			end
		end
		
		return {
			save = function(Key, p4)
				-- upvalues: T (copy), HistoryPageUtilsModule (upval), removeFromOrder (copy), List (copy), p2 (copy), touch (copy)
				T[Key] = {
					loadedBySequenceId = HistoryPageUtilsModule.cloneHistoryBySequenceId(p4.loadedBySequenceId),
					overlayBySequenceId = HistoryPageUtilsModule.cloneHistoryBySequenceId(p4.overlayBySequenceId),
					hasLoadedHistory = p4.hasLoadedHistory,
					nextHistoryPageToken = p4.nextHistoryPageToken,
					latestObservedHistorySequenceId = p4.latestObservedHistorySequenceId,
					pendingUserMessage = p4.pendingUserMessage
				}
				touch(Key)
				while p2 < #List do
					local Item = List[1]
					
					if Item == nil then continue end
					table.remove(List, 1)
					T[Item] = nil
				end
			end,
			restore = function(p5)
				-- upvalues: T (copy), removeFromOrder (copy), List (copy), HistoryPageUtilsModule (upval), touch (copy)
				local Entry = T[p5]
				
				if Entry == nil then
					return nil
				else
					touch(p5)
					
					return {
						loadedBySequenceId = HistoryPageUtilsModule.cloneHistoryBySequenceId(Entry.loadedBySequenceId),
						overlayBySequenceId = HistoryPageUtilsModule.cloneHistoryBySequenceId(Entry.overlayBySequenceId),
						hasLoadedHistory = Entry.hasLoadedHistory,
						nextHistoryPageToken = Entry.nextHistoryPageToken,
						latestObservedHistorySequenceId = Entry.latestObservedHistorySequenceId,
						pendingUserMessage = Entry.pendingUserMessage
					}
				end
			end
		}
	end
}