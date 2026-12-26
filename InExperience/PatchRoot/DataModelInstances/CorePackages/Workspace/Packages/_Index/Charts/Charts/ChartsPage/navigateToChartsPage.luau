-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSurfaceLoadTimeTracker = require(Parent.SduiSharedUtilities).SduiSurfaceLoadTimeTracker
local FetchChartsPageModule = require(Charts.ChartsPage.fetchChartsPage)
local ChartsConstantsModule = require(Charts.ChartsPage.ChartsConstants)

return function(p1)
	-- upvalues: SduiSurfaceLoadTimeTracker (copy), ChartsConstantsModule (copy), FetchChartsPageModule (copy), AppPage (copy)
	local LoadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(ChartsConstantsModule.ConfigKey, {
		eventName = ChartsConstantsModule.SurfaceLoadTimeEventName,
		metadata = { page = "navigate" }
	})
	LoadTimerWithSurfaceLoadTime.start("navigate")
	FetchChartsPageModule(LoadTimerWithSurfaceLoadTime)
	p1.navigate(AppPage.Games, { pageTimer = LoadTimerWithSurfaceLoadTime })
end