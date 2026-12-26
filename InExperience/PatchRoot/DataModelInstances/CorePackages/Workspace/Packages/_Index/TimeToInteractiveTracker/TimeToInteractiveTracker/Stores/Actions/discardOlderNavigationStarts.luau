-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local _ = require(script.Parent.Parent.types)
local NavigationEventPrefixModule = require(TimeToInteractiveTracker.Utils.navigationEventPrefix)
local LogTTIDiscardModule = require(TimeToInteractiveTracker.Utils.logTTIDiscard)
local HasNavigationCommittedModule = require(TimeToInteractiveTracker.Utils.hasNavigationCommitted)

return function(Callback, p1)
	-- upvalues: NavigationEventPrefixModule (copy), HasNavigationCommittedModule (copy), LogTTIDiscardModule (copy)
	return function(p2)
		-- upvalues: Callback (copy), NavigationEventPrefixModule (upval), HasNavigationCommittedModule (upval), p1 (copy), LogTTIDiscardModule (upval)
		local List = {}
		local T = {}
		Callback(function(Tbl)
			-- upvalues: p2 (copy), NavigationEventPrefixModule (upval), List (copy), HasNavigationCommittedModule (upval), T (copy)
			local Entry = Tbl[p2]
			
			if Entry == nil or Entry.startTime == nil then
				return Tbl
			end
			for i, Value in Tbl do
				if i ~= p2 and string.sub(i, 1, #NavigationEventPrefixModule) == NavigationEventPrefixModule and Value ~= nil and Value.startTime ~= nil and not Value.sent and Value.startTime < Entry.startTime then
					table.insert(List, i)
					
					if HasNavigationCommittedModule(Value) then
						T[i] = true
					end
				end
			end
			if #List == 0 then
				return Tbl
			end
			local Copy = table.clone(Tbl)
			
			for _, Value in List do
				Copy[Value] = nil
			end
			return Copy
		end)
		
		for _, Value in List do
			p1[Value] = true
			
			if T[Value] then
				LogTTIDiscardModule(Value, "superseded")
			end
		end
	end
end