local Parent = script:FindFirstAncestor("SduiCollections").Parent
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GameDwellAnalyticsModule = require(Parent.DiscoveryAnalytics.Dwell.GameDwellAnalytics)
local BuildGameDwellEventModule = require(Parent.DiscoveryAnalytics.Dwell.buildGameDwellEvent)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("game dwell golden", function()
	-- upvalues: ItFunction (copy), GoldenSurfaceImpressionsModule (copy), GameDwellAnalyticsModule (copy), BuildGameDwellEventModule (copy), ExpectFunction (copy), GoldenSurfaceModule (copy), v1 (ref)
	ItFunction("SHOULD send gameDwellStart as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GameDwellAnalyticsModule (upval), BuildGameDwellEventModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["dwell-start"].input
		GameDwellAnalyticsModule.sendGameDwellStart(Input.pageContext, BuildGameDwellEventModule.starts(Input.snapshot, Input.views))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["dwell-start"]))
	end)
	ItFunction("SHOULD send gameDwellEnd as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GameDwellAnalyticsModule (upval), BuildGameDwellEventModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local Input = GoldenSurfaceImpressionsModule["dwell-end"].input
		GameDwellAnalyticsModule.sendGameDwellEnd(Input.pageContext, BuildGameDwellEventModule.ends(Input.snapshot, Input.endings))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GoldenSurfaceImpressionsModule["dwell-end"]))
	end)
end)