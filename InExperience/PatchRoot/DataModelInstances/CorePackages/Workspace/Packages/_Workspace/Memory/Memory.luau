-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MemoryTrackerModule = require(script.Common.MemoryTracker)
local MemoryShellModule = require(script.Profiling.MemoryShell)
local FFlagEnableMemoryShellModule = require(script.Flags.FFlagEnableMemoryShell)

return {
	["jest.config"] = script["jest.config"],
	MemoryTracker = MemoryTrackerModule,
	MemoryScope = require(script.Common.MemoryScope),
	start = function(p1, p2, p3)
		-- upvalues: MemoryTrackerModule (copy), FFlagEnableMemoryShellModule (copy), MemoryShellModule (copy)
		if p1 then
			local MemoryTrackerModuleResult = MemoryTrackerModule(p2, p3)
			
			if MemoryTrackerModuleResult then
				MemoryTrackerModuleResult:start()
			end
		end
		if FFlagEnableMemoryShellModule then
			MemoryShellModule.start(p2 or "app")
		end
	end
}