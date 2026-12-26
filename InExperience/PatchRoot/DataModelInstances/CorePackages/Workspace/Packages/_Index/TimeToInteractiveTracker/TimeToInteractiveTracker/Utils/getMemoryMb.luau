-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MemoryTrackerFunction = require(script:FindFirstAncestor("TimeToInteractiveTracker").Parent.Memory).MemoryTracker

return function()
	-- upvalues: MemoryTrackerFunction (copy)
	local MemoryTrackerResult = MemoryTrackerFunction()
	
	if MemoryTrackerResult then
		local Snapshot = MemoryTrackerResult.getSnapshot()
		
		return {
			totalMemoryMB = if Snapshot.totalMemory then tonumber(Snapshot.totalMemory) else nil,
			luaHeapMB = tonumber(Snapshot.luaHeapMb)
		}
	else
		return {}
	end
end