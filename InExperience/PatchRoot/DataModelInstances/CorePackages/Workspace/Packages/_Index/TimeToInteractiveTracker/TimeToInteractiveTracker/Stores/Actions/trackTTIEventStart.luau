-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local _ = require(script.Parent.Parent.types)
local NowModule = require(script.Parent.Parent.Parent.Utils.now)
local FFlagLuaAppNavTTIMeasurementV2 = require(Parent.SharedFlags).FFlagLuaAppNavTTIMeasurementV2

return function(Callback, p1)
	-- upvalues: FFlagLuaAppNavTTIMeasurementV2 (copy), NowModule (copy)
	local T = {}
	
	return function(Key, p2)
		-- upvalues: FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (copy), Callback (copy), NowModule (upval), T (copy)
		if FFlagLuaAppNavTTIMeasurementV2 and p1 then
			p1[Key] = nil
		end
		Callback(function(Tbl)
			-- upvalues: Key (copy), NowModule (upval), p2 (copy), T (upval)
			local Entry = Tbl[Key]
			local Copy = table.clone(Tbl)
			Copy[Key] = {
				endTime = nil,
				deltaMs = nil,
				sent = nil,
				startTime = NowModule(),
				metadata = if Entry == nil then {} else table.clone(Entry.metadata)
			}
			
			if p2 then
				Copy[Key].metadata.coldStart = not T[Key]
				T[Key] = true
			end
			return Copy
		end)
	end
end