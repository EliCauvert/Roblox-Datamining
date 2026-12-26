-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SduiSurfaceLoadTimeTracker = require(script:FindFirstAncestor("BuildExperience").Parent.SduiSharedUtilities).SduiSurfaceLoadTimeTracker

return function(p1, EventName, Page)
	-- upvalues: SduiSurfaceLoadTimeTracker (copy)
	local LoadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p1, { eventName = EventName, metadata = { page = Page } })
	LoadTimerWithSurfaceLoadTime.start(Page)
	
	if Page == "mount" then
		LoadTimerWithSurfaceLoadTime.logRenderStarted()
	end
	return LoadTimerWithSurfaceLoadTime
end