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
local BuildPageRowsModule = require(Parent.SduiVerticalFeed.buildPageRows)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _()
	return { setLocalAnalyticsData = function() end }
end

DescribeFunction("feed rows build over the sort control's open form", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), InstallTestEnvironmentModule (copy), CreatePageViewModelModule (copy), BuildPageRowsModule (copy), ExpectFunction (copy), Count (ref)
	ItFunction("SHOULD NOT rebuild the feed's rows WHEN the sort menu or the sort Sheet opens or closes", function()
		-- upvalues: Callback (upval), Parent (upval), InstallTestEnvironmentModule (upval), CreatePageViewModelModule (upval), BuildPageRowsModule (upval), ExpectFunction (upval), Count (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		require(Parent.AppSdui.View.React.registerAppSdui)()
		InstallTestEnvironmentModule()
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
						componentType = "GameSortDropDown",
						props = {},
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
			create = function(p1)
				-- upvalues: v1 (ref), BuildPageRowsModule (upval), config (copy)
				v1 = BuildPageRowsModule(p1, function()
					-- upvalues: config (upval)
					return config
				end)
				
				return {}
			end
		})
		local ItemsResult = v1.items(false)
		local ComponentResult = ItemsResult[1].view.node.component(false)
		ExpectFunction(ComponentResult.estimatedListHeight).never.toBeNil()
		local Count1 = Count
		ComponentResult.onMenuScroller(Instance.new("ScrollingFrame"))
		ExpectFunction(ComponentResult.shouldUsePeekView(false)).toBe(false)
		ComponentResult.onMenuScroller(nil)
		ComponentResult.onOpenSheetMenu()
		ExpectFunction(ComponentResult.isSheetOpen(false)).toBe(true)
		ExpectFunction(v1.items(false)).toBe(ItemsResult)
		ExpectFunction(Count).toBe(Count1)
		PageViewModelModule2()
	end)
end)