local Parent = script:FindFirstAncestor("SduiCollections").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateGameImpressionsSenderModule = require(script.Parent.createGameImpressionsSender)
local LogCollectionImpressionsModule = require(Parent.ServerConfiguredEvents.Collections.logCollectionImpressions)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local v1 = nil

local function _()
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = true
	DefaultHostFlagsModuleResult.FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = true
	
	return DefaultHostFlagsModuleResult
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = true
	DefaultHostFlagsModuleResult.FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = true
	v1 = Callback({ flags = DefaultHostFlagsModuleResult })
end)

local function sduiContext(AppPage)
	-- upvalues: Jest (copy)
	return {
		appPage = AppPage,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function parametersOf(CarouselGameDual, p1)
	-- upvalues: sduiContext (copy), CreateGameImpressionsSenderModule (copy)
	local Input = CarouselGameDual.input
	
	return {
		impressionsTag = "tag-1",
		componentType = Input.collection.collectionComponentType,
		sduiContext = sduiContext(Input.appPage),
		itemConfigs = { {} },
		itemImpressionsDatas = Input.datas,
		collectionAnalyticsContext = { analyticsData = {} },
		collectionAnalyticsData = Input.collection,
		startRow = if p1 then Input.legacyStartRow else Input.unifiedStartRow,
		impressionEventName = Input.eventName,
		sendGameImpressions = CreateGameImpressionsSenderModule(nil, if p1 then function()
			-- upvalues: Input (copy)
			return Input.legacyItemsPerRow
		end else nil)
	}
end

local _ = function(p1, p2)
	-- upvalues: LogCollectionImpressionsModule (copy), parametersOf (copy), ExpectFunction (copy), GoldenSurfaceModule (copy), v1 (ref)
	LogCollectionImpressionsModule(p1.input.indexes, (parametersOf(p1, p2)))
	ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(p1))
end

DescribeFunction("collection game impressions golden", function()
	-- upvalues: ItFunction (copy), GoldenSurfaceImpressionsModule (copy), LogCollectionImpressionsModule (copy), parametersOf (copy), ExpectFunction (copy), GoldenSurfaceModule (copy), v1 (ref), DefaultHostFlagsModule (copy), Callback (copy), TelemetrySinkCheckModule (copy)
	ItFunction("SHOULD send the carousel's game branch as lua-apps does", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), LogCollectionImpressionsModule (upval), parametersOf (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local CarouselGameDual = GoldenSurfaceImpressionsModule["carousel-game-dual"]
		LogCollectionImpressionsModule(CarouselGameDual.input.indexes, (parametersOf(CarouselGameDual, false)))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(CarouselGameDual))
	end)
	ItFunction("SHOULD send the grid's game branch as lua-apps does, with startRow on the unified send as ruled", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), LogCollectionImpressionsModule (upval), parametersOf (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local GridGameDualStartRow = GoldenSurfaceImpressionsModule["grid-game-dual-start-row"]
		LogCollectionImpressionsModule(GridGameDualStartRow.input.indexes, (parametersOf(GridGameDualStartRow, true)))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(GridGameDualStartRow))
	end)
	ItFunction("SHOULD send no shadow events WHEN both shadow flags are off (golden carousel-game-dual-no-shadow)", function()
		-- upvalues: DefaultHostFlagsModule (upval), v1 (upval), Callback (upval), GoldenSurfaceImpressionsModule (upval), LogCollectionImpressionsModule (upval), parametersOf (upval), ExpectFunction (upval), GoldenSurfaceModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = true
		DefaultHostFlagsModuleResult.FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = true
		DefaultHostFlagsModuleResult.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = false
		DefaultHostFlagsModuleResult.FFlagLuaAppGameEventsTelemetryServiceShadowTraffic = false
		v1 = Callback({ flags = DefaultHostFlagsModuleResult })
		local CarouselGameDualNoShadow = GoldenSurfaceImpressionsModule["carousel-game-dual-no-shadow"]
		LogCollectionImpressionsModule(CarouselGameDualNoShadow.input.indexes, (parametersOf(CarouselGameDualNoShadow, false)))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(CarouselGameDualNoShadow))
	end)
	ItFunction("SHOULD send only the unified send for an impression event name", function()
		-- upvalues: TelemetrySinkCheckModule (upval), GoldenSurfaceImpressionsModule (upval), LogCollectionImpressionsModule (upval), parametersOf (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		TelemetrySinkCheckModule.allow("gameImpressions", "the impression event name is data from the template and here names a declared event; the unified send carries the SDUI fields, not that event's")
		local CarouselGameEventName = GoldenSurfaceImpressionsModule["carousel-game-event-name"]
		LogCollectionImpressionsModule(CarouselGameEventName.input.indexes, (parametersOf(CarouselGameEventName, false)))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(CarouselGameEventName))
	end)
	ItFunction("SHOULD send only the unified send for non-Game content", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), LogCollectionImpressionsModule (upval), parametersOf (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		local CarouselNonGame = GoldenSurfaceImpressionsModule["carousel-non-game"]
		LogCollectionImpressionsModule(CarouselNonGame.input.indexes, (parametersOf(CarouselNonGame, false)))
		ExpectFunction(GoldenSurfaceModule.recordedEvents(v1)).toEqual(GoldenSurfaceModule.goldenEvents(CarouselNonGame))
	end)
end)