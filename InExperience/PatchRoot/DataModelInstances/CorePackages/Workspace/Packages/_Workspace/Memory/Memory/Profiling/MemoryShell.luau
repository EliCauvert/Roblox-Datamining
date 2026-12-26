-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local DevShellModule = require(script:FindFirstAncestor("Memory").Parent.DevShell)
local MemoryTrackerModule = require(script.Parent.Parent.Common.MemoryTracker)
local GarbageCollectorModule = require(script.Parent.Parent.Common.GarbageCollector)

local function getMemoryTracker()
	-- upvalues: MemoryTrackerModule (copy)
	return MemoryTrackerModule()
end

local Methods = {
	getLuaHeap = function()
		-- upvalues: GarbageCollectorModule (copy), MemoryTrackerModule (copy)
		GarbageCollectorModule.collect()
		local MemoryTrackerModuleResult = MemoryTrackerModule()
		
		if MemoryTrackerModuleResult then
			return MemoryTrackerModuleResult.getLuaHeapOnly()
		else
			return { luaHeapMb = "-1" }
		end
	end,
	getSnapshot = function()
		-- upvalues: GarbageCollectorModule (copy), MemoryTrackerModule (copy)
		GarbageCollectorModule.collect()
		local MemoryTrackerModuleResult = MemoryTrackerModule()
		
		if MemoryTrackerModuleResult then
			return MemoryTrackerModuleResult.getSnapshot()
		else
			return { luaHeapMb = "-1" }
		end
	end,
	forceGC = function(): string
		-- upvalues: GarbageCollectorModule (copy)
		GarbageCollectorModule.collect()
		
		return "ok"
	end
}

return {
	methods = Methods,
	start = function(Context)
		-- upvalues: DevShellModule (copy), Methods (copy)
		DevShellModule.registerMethods("memory", Methods)
		DevShellModule.start({ context = Context })
	end
}