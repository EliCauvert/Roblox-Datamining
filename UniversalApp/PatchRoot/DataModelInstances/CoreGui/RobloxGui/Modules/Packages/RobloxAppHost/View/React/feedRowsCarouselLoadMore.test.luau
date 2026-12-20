local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local Count = 0
Jest.mock(Parent.SduiRenderer.getEstimatedListHeight, function()
	-- upvalues: Jest (copy), Parent (copy), Count (ref)
	local RequireActualResult = Jest.requireActual(Parent.SduiRenderer.getEstimatedListHeight)
	
	return function(p1, p2)
		-- upvalues: Count (upval), RequireActualResult (copy)
		Count += 1
		
		return RequireActualResult(p1, p2)
	end
end)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local BuildPageRowsModule = require(Parent.SduiVerticalFeed.buildPageRows)
local NodeFunction = require(Parent.SduiRenderer.createSduiNode).node
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _()
	return { setLocalAnalyticsData = function() end }
end

local _ = function(Text)
	return {
		componentType = "Text",
		props = { text = Text },
		analyticsContext = { setLocalAnalyticsData = function() end }
	}
end

local function items(p1, p2)
	local t = {}
	
	for i = 1, p1 do
		t[i] = {
			componentType = "Text",
			props = { text = if i == p2 then `changed {i}` else `item {i}` },
			analyticsContext = { setLocalAnalyticsData = function() end }
		}
	end
	return t
end

DescribeFunction("feed rows build over a carousel's data", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), InstallTestEnvironmentModule (copy), SignalsModule (copy), items (copy), CreatePageViewModelModule (copy), BuildPageRowsModule (copy), ExpectFunction (copy), Count (ref), NodeFunction (copy)
	ItFunction("SHOULD NOT rebuild the feed's rows WHEN one carousel loads more items or one of its items updates", function()
		-- upvalues: Callback (upval), Parent (upval), InstallTestEnvironmentModule (upval), SignalsModule (upval), items (upval), CreatePageViewModelModule (upval), BuildPageRowsModule (upval), ExpectFunction (upval), Count (upval), NodeFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		require(Parent.AppSdui.View.React.registerAppSdui)()
		InstallTestEnvironmentModule()
		local Signal, Signal2 = SignalsModule.createSignal({ data = items(4) })
		local config = {
			debugName = "Test",
			configKey = "Test",
			componentType = "Root",
			impressionsTag = "Test",
			content = {
				gapBetweenItems = 16,
				gapAfterFirstItem = 8,
				configs = {
					{
						componentType = "CollectionCarousel",
						hasBindings = true,
						props = { itemHeightFromWidth = UDim.new(1, 40) },
						propSignals = { items = Signal },
						nestedComponentConfigs = {
							headerComponent = {
								componentType = "SectionHeader",
								props = { title = "Top" },
								analyticsContext = { setLocalAnalyticsData = function() end }
							}
						},
						analyticsContext = { setLocalAnalyticsData = function() end }
					},
					{
						componentType = "Text",
						props = { text = "after" },
						analyticsContext = { setLocalAnalyticsData = function() end }
					}
				}
			},
			sduiContext = {
				appPage = "Test",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			localAnalyticsData = { configKey = "Test", appPage = "Test" }
		}
		local v1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = { page = "Test" },
			create = function(p3)
				-- upvalues: v1 (ref), BuildPageRowsModule (upval), config (copy)
				v1 = BuildPageRowsModule(p3, function()
					-- upvalues: config (upval)
					return config
				end)
				
				return {}
			end
		})
		local ItemsResult = v1.items(false)
		ExpectFunction(ItemsResult[1].estimatedHeight).never.toBe(200)
		local Count1 = Count
		local NodeResult = NodeFunction(ItemsResult[1].view.node)
		Signal2({ data = items(8) })
		ExpectFunction(#NodeResult.props(false).items).toBe(8)
		ExpectFunction(v1.items(false)).toBe(ItemsResult)
		Signal2({ data = items(8, 2) })
		ExpectFunction(NodeResult.props(false).items[2].props.text).toBe("changed 2")
		ExpectFunction(v1.items(false)).toBe(ItemsResult)
		ExpectFunction(Count).toBe(Count1)
		PageViewModelModule2()
	end)
end)