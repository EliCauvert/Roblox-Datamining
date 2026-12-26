-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Http = script:FindFirstAncestor("Http")
local UpdateFetchingStatus = require(Http.Actions).UpdateFetchingStatus
local BatchUpdateFetchingStatusFunction = require(Http.Actions).BatchUpdateFetchingStatus

return function(p1)
	-- upvalues: BatchUpdateFetchingStatusFunction (copy), UpdateFetchingStatus (copy)
	local List = {}
	local Flag = false
	local Delay = p1 or 0
	
	return function(Callback, p2)
		-- upvalues: Flag (ref), Delay (copy), List (ref), BatchUpdateFetchingStatusFunction (upval), UpdateFetchingStatus (upval)
		local function runBatchDispatcher() --[[ Line: 11 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Flag (upval), Delay (upval), List (upval), p2 (copy), BatchUpdateFetchingStatusFunction (upval)
			if not Flag then
				Flag = true
				task.delay(Delay, function()
					-- upvalues: List (upval), Flag (upval), p2 (upval), BatchUpdateFetchingStatusFunction (upval)
					local List1 = List
					List = {}
					Flag = false
					p2:dispatch(BatchUpdateFetchingStatusFunction(List1, true))
				end)
			end
		end
		
		return function(p3)
			-- upvalues: UpdateFetchingStatus (upval), List (upval), Flag (upval), Delay (upval), p2 (copy), BatchUpdateFetchingStatusFunction (upval), Callback (copy), runBatchDispatcher (copy)
			if p3.type == UpdateFetchingStatus.name then
				table.insert(List, p3)
				runBatchDispatcher()
			else
				if p3.type ~= BatchUpdateFetchingStatusFunction.name or p3.shouldImmediatelyDispatch then
					return Callback(p3)
				end
				for _, FetchingStatus in pairs(p3.fetchingStatuses) do
					table.insert(List, FetchingStatus)
				end
				runBatchDispatcher()
			end
			return nil
		end
	end
end