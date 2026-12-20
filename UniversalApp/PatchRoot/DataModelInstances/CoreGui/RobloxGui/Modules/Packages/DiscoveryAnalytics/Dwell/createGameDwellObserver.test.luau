local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local CreateGameDwellObserverModule = require(DiscoveryAnalytics.Dwell.createGameDwellObserver)
local GameDwellTelemetryModule = require(script.Parent.Parent.Generated.GameDwellTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function endReasons(p1)
	-- upvalues: GameDwellTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.method == "LogEvent" and value.config.eventName == GameDwellTelemetryModule.eventNames.gameDwellEnd then
			table.insert(List, value.data.customFields.endReasons)
		end
	end
	return List
end

DescribeFunction("createGameDwellObserver", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateGameDwellObserverModule (copy), ExpectFunction (copy), endReasons (copy), GetAppActiveModule (copy), SignalsModule (copy)
	ItFunction("SHOULD end the open dwells with reason background on a hide, once", function()
		-- upvalues: Callback (upval), CreateGameDwellObserverModule (upval), ExpectFunction (upval), endReasons (upval)
		local CallbackResult = Callback()
		local GameDwellObserverModule = CreateGameDwellObserverModule({
			pageContext = "Home",
			getCollectionData = function()
				return {
					collectionId = 7,
					collectionPosition = 1,
					itemsPerRow = 1,
					startRowNumber = 1
				}
			end,
			getItemData = function()
				return { universeId = 11 }
			end
		})
		GameDwellObserverModule.attach(function() end, 1)
		GameDwellObserverModule.sample({ 1 }, true)
		ExpectFunction((endReasons(CallbackResult))).toEqual({})
		CallbackResult.hide()
		ExpectFunction((endReasons(CallbackResult))).toEqual({ "background" })
		CallbackResult.show()
		GameDwellObserverModule.dispose("teardown")
		ExpectFunction((endReasons(CallbackResult))).toEqual({ "background" })
	end)
	ItFunction("SHOULD end the open dwells with reason experience on a join, even when a root detach follows the pause", function()
		-- upvalues: Callback (upval), GetAppActiveModule (upval), CreateGameDwellObserverModule (upval), SignalsModule (upval), ExpectFunction (upval), endReasons (upval)
		local CallbackResult = Callback()
		local AppActiveModule = GetAppActiveModule()
		local GameDwellObserverModule = CreateGameDwellObserverModule({
			pageContext = "Home",
			getCollectionData = function()
				return {
					collectionId = 7,
					collectionPosition = 1,
					itemsPerRow = 1,
					startRowNumber = 1
				}
			end,
			getItemData = function()
				return { universeId = 11 }
			end
		})
		GameDwellObserverModule.attach(function() end, 1)
		GameDwellObserverModule.sample({ 1 }, true)
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: AppActiveModule (copy), GameDwellObserverModule (copy)
			if not AppActiveModule(p2) then
				GameDwellObserverModule.dispose("teardown")
			end
		end)
		CallbackResult.emit("experienceJoin")
		Effect()
		ExpectFunction((endReasons(CallbackResult))).toEqual({ "experience" })
	end)
end)