local SduiVerticalFeed = script:FindFirstAncestor("SduiVerticalFeed")
local Parent = SduiVerticalFeed.Parent
local SduiLoggerTelemetryModule = require(Parent.SduiBuilder.Generated.SduiLoggerTelemetry)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local SignalsModule = require(Parent.Signals)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BuildPageRowsModule = require(SduiVerticalFeed.buildPageRows)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)

local function build(Configs, ViewportVideoAutoplayController, p1, Callback1: (any, any) -> (), p2)
	-- upvalues: Callback (copy), SduiComponentTypeModule (copy), GetSduiListRowsRegistryModule (copy), InstallTestEnvironmentModule (copy), SignalsModule (copy), CreatePageViewModelModule (copy), BuildPageRowsModule (copy)
	Callback({})
	local config = {
		[SduiComponentTypeModule.Text] = {
			getLazyMapper = function()
				return nil
			end
		}
	}
	local P2 = p1 or {}
	for i, GetLazyMapper in P2 do
		config[i] = { getLazyMapper = GetLazyMapper }
	end
	GetSduiListRowsRegistryModule().registerAll(config)
	InstallTestEnvironmentModule()
	local List = {}
	local config1 = {
		debugName = "Test",
		configKey = "Test",
		componentType = "Root",
		impressionsTag = "Test",
		content = {
			gapBetweenItems = 16,
			gapAfterFirstItem = 8,
			configs = Configs,
			pageBottomPadding = if p2 and p2.content then p2.content.pageBottomPadding else nil
		},
		pageBottomPadding = if p2 then p2.pageBottomPadding else nil,
		sduiContext = {
			appPage = "Test",
			dependencies = {
				logger = {
					reportError = function(p3)
						-- upvalues: List (copy)
						table.insert(List, p3)
					end
				}
			},
			videoPlaybackContext = if ViewportVideoAutoplayController then {
				viewportVideoAutoplayController = ViewportVideoAutoplayController
			} else nil
		},
		localAnalyticsData = { configKey = "Test", appPage = "Test" }
	}
	local v1 = nil
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = { page = "Test" },
		chromeLayout = if p2 then p2.chromeLayout else nil,
		create = function(p3)
			-- upvalues: v1 (ref), BuildPageRowsModule (upval), Signal (copy), config1 (copy)
			v1 = BuildPageRowsModule(p3, function(p4)
				-- upvalues: Signal (upval), config1 (upval)
				Signal(p4)
				
				return config1
			end)
			
			return {}
		end
	})
	local config11 = { items = v1.items(false), sidecar = v1.sidecar(false) }
	
	if Callback1 then
		Callback1(v1, function()
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(Signal(false) + 1)
		end)
	end
	PageViewModelModule2()
	
	return config11, List
end

DescribeFunction("buildPageRows", function()
	-- upvalues: SduiComponentTypeModule (copy), ItFunction (copy), build (copy), ExpectFunction (copy), SduiErrorsModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy)
	local Text = SduiComponentTypeModule.Text
	local AnalyticsContext = { setLocalAnalyticsData = function() end }
	ItFunction("SHOULD build the rows in order with the previous child's spacing, and report a child with no type", function()
		-- upvalues: build (upval), Text (copy), AnalyticsContext (copy), ExpectFunction (upval), SduiErrorsModule (upval)
		local BuildResult, BuildResult2 = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			},
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			},
			{ analyticsContext = AnalyticsContext },
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		})
		local Items = BuildResult.items
		local Keys = {}
		
		for _, item in Items do
			table.insert(Keys, item.key)
		end
		ExpectFunction(Keys).toEqual({
			`Root1_{Text}`,
			`Root2_{Text}`,
			`Root4_{Text}`,
			"bottomSpacer"
		})
		ExpectFunction(Items[1].spacingBefore).toBeNil()
		ExpectFunction(Items[2].spacingBefore).toBe(8)
		ExpectFunction(Items[3].spacingBefore).toBe(16)
		ExpectFunction(BuildResult2).toEqual({ SduiErrorsModule.SduiErrorType.NilComponentType })
	end)
	ItFunction("SHOULD expand a type with a List rows mapper into its rows, and collect a returned sidecar by entry key", function()
		-- upvalues: Text (copy), build (upval), AnalyticsContext (copy), ExpectFunction (upval)
		local List = {}
		local t = {}
		local BuildResult = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			},
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			},
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, {
			[Text] = function()
				-- upvalues: List (copy), t (copy)
				return function(p3, p4, _, p5)
					-- upvalues: List (upval), t (upval)
					table.insert(List, p4)
					
					return if p4 == 3 then { rows = { p5 } } else {
						sidecar = if p4 == 2 then t else nil,
						rows = {
							{
								key = "header",
								kind = "gridHeader",
								estimatedHeight = 20,
								view = { viewModel = p3.key }
							},
							{
								key = "band1",
								kind = "gridBand",
								estimatedHeight = 80,
								view = { viewModel = p3.key }
							}
						}
					}
				end
			end
		})
		local Keys = {}
		
		for _, item in BuildResult.items do
			table.insert(Keys, item.key)
		end
		ExpectFunction(Keys).toEqual({
			`Root1_{Text}:header`, `Root1_{Text}:band1`, `Root2_{Text}:header`,
			`Root2_{Text}:band1`, `Root3_{Text}:entry`, "bottomSpacer"
		})
		ExpectFunction(List).toEqual({ 1, 2, 3 })
		ExpectFunction(BuildResult.sidecar.entries).toEqual({ [`Root2_{Text}`] = t })
		ExpectFunction(BuildResult.items[1].spacingBefore).toBeNil()
		ExpectFunction(BuildResult.items[3].spacingBefore).toBe(8)
		ExpectFunction(BuildResult.items[4].spacingBefore).toBeNil()
	end)
	ItFunction("SHOULD end the rows with the bottom spacer, the page's padding less the chrome's bottom inset", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), build (upval), Text (copy), AnalyticsContext (copy), ExpectFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(30)
		local BuildResult = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, nil, nil, {
			chromeLayout = ChromeLayoutStoreModule,
			content = { pageBottomPadding = 100 }
		})
		local Item = BuildResult.items[#BuildResult.items]
		ExpectFunction(Item.key).toBe("bottomSpacer")
		ExpectFunction(Item.view).toEqual({ kind = "bottomSpacer", height = 70 })
	end)
	ItFunction("SHOULD end the rows with the page's declared bottom padding over the server config's", function()
		-- upvalues: build (upval), Text (copy), AnalyticsContext (copy), ExpectFunction (upval)
		local BuildResult = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, nil, nil, {
			pageBottomPadding = 0,
			content = { pageBottomPadding = 100 }
		})
		ExpectFunction(BuildResult.items[#BuildResult.items].view).toEqual({ kind = "bottomSpacer", height = 0 })
	end)
	ItFunction("SHOULD default the bottom spacer to 80 with no inset", function()
		-- upvalues: build (upval), Text (copy), AnalyticsContext (copy), ExpectFunction (upval)
		local BuildResult = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		})
		ExpectFunction(BuildResult.items[#BuildResult.items].view).toEqual({ kind = "bottomSpacer", height = 80 })
	end)
	ItFunction("SHOULD stack every row of an expanded entry above the rows after it, in the feed's order", function()
		-- upvalues: Text (copy), AnalyticsContext (copy), build (upval), ExpectFunction (upval)
		local config = {
			componentType = Text,
			analyticsContext = AnalyticsContext
		}
		local BuildResult = build({ config, config, config }, nil, {
			[Text] = function()
				return function(p3, p4, _, p5)
					if p4 == 2 then
						return { rows = { p5 } }
					else
						local Key = p3.key
						
						return {
							rows = {
								{
									key = "header",
									kind = "gridHeader",
									view = { viewModel = Key }
								},
								{
									key = "band1",
									kind = "gridBand",
									view = { viewModel = Key }
								},
								{
									key = "band2",
									kind = "gridBand",
									view = { viewModel = Key }
								}
							}
						}
					end
				end
			end
		})
		ExpectFunction(#BuildResult.items).toBe(8)
		
		for i = 2, 7 do
			ExpectFunction(BuildResult.items[i].zIndex < BuildResult.items[i - 1].zIndex).toBe(true)
		end
	end)
	ItFunction("SHOULD keep an expanded entry's rows as the same tables across a rebuild that changes nothing in them", function()
		-- upvalues: Text (copy), build (upval), AnalyticsContext (copy), ExpectFunction (upval)
		local View = { viewModel = false }
		local ItemsResultEntry = nil
		local ItemsResultEntry1 = nil
		build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, {
			[Text] = function()
				-- upvalues: View (copy)
				return function()
					-- upvalues: View (upval)
					return {
						rows = { { key = "header", kind = "gridHeader", view = View } }
					}
				end
			end
		}, function(p3, Callback: () -> ())
			-- upvalues: ItemsResultEntry (ref), ItemsResultEntry1 (ref)
			ItemsResultEntry = p3.items(false)[1]
			Callback()
			ItemsResultEntry1 = p3.items(false)[1]
		end)
		ExpectFunction(ItemsResultEntry).never.toBeNil()
		ExpectFunction(ItemsResultEntry1).toBe(ItemsResultEntry)
	end)
	ItFunction("SHOULD keep an expanded entry attached while any of its rows is mounted", function()
		-- upvalues: Text (copy), build (upval), AnalyticsContext (copy), SignalsModule (upval), ExpectFunction (upval)
		local Root1Name: string = `Root1_{Text}`
		local List = {}
		build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, {
			[Text] = function()
				return function()
					return {
						rows = {
							{
								key = "header",
								kind = "gridHeader",
								view = { viewModel = false }
							},
							{
								key = "band1",
								kind = "gridBand",
								view = { viewModel = false }
							}
						}
					}
				end
			end
		}, function(p3)
			-- upvalues: Root1Name (copy), SignalsModule (upval), List (copy)
			local Mounts = p3.mounts
			local MountResult: () -> () = Mounts.mount(`{Root1Name}:header`)
			local MountResult1: () -> () = Mounts.mount(`{Root1Name}:band1`)
			local Computed = SignalsModule.createComputed(function(p4)
				-- upvalues: Mounts (copy), Root1Name (upval)
				return Mounts.attached(Root1Name, p4)
			end)
			table.insert(List, Computed(false))
			MountResult()
			table.insert(List, Computed(false))
			MountResult1()
			table.insert(List, Computed(false))
		end)
		ExpectFunction(List).toEqual({ true, true, false })
	end)
	ItFunction("SHOULD report the List's scroll to the page context's video autoplay controller", function()
		-- upvalues: build (upval), Text (copy), AnalyticsContext (copy), ExpectFunction (upval)
		local List = {}
		local Impressions = build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, {
			onScrollStart = function()
				-- upvalues: List (copy)
				table.insert(List, "start")
			end,
			onScrollSettled = function(_, p3, p4)
				-- upvalues: List (copy)
				table.insert(List, `settled {p3} {p4}`)
			end,
			setFeedScopeRef = function() end,
			setViewPortBounds = function() end
		}).sidecar.impressions
		ExpectFunction(Impressions.hasVideoScrollDetector(false)).toBe(true)
		Impressions.onVideoScrollStart()
		Impressions.onVideoScrollSettled(120)
		ExpectFunction(List).toEqual({ "start", "settled Y 120" })
	end)
end)
DescribeFunction("SduiVerticalFeed List adapter (registered)", function()
	-- upvalues: SduiComponentTypeModule (copy), SduiVerticalFeed (copy), ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), ExpectFunction (copy), SduiLoggerTelemetryModule (copy), build (copy)
	local Text = SduiComponentTypeModule.Text
	local CollectionGrid = SduiComponentTypeModule.CollectionGrid
	local AnalyticsContext = { setLocalAnalyticsData = function() end }
	local ReadFeedListContentModule = require(SduiVerticalFeed.readFeedListContent)
	local ListAdapterModule = require(SduiVerticalFeed.listAdapter)
	ItFunction("SHOULD read the root's selection behaviors into the List content", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Text (copy), ReadFeedListContentModule (copy), ExpectFunction (upval)
		Callback({})
		InstallTestEnvironmentModule()
		local Test = ReadFeedListContentModule({
			config = {
				componentType = "AnyRoot",
				props = {
					feedItems = { { componentType = Text } },
					selectionBehaviorLeft = Enum.SelectionBehavior.Stop,
					selectionBehaviorRight = Enum.SelectionBehavior.Escape
				}
			},
			surfacing = { fullPage = { listContent = { itemsProp = "feedItems" } } }
		}, "Test", false, false)
		ExpectFunction(Test.selectionBehaviorLeft).toBe(Enum.SelectionBehavior.Stop)
		ExpectFunction(Test.selectionBehaviorRight).toBe(Enum.SelectionBehavior.Escape)
	end)
	ItFunction("R1 SHOULD read List content from any root type by the prop listContent names", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Text (copy), ReadFeedListContentModule (copy), ExpectFunction (upval), ListAdapterModule (copy)
		Callback({})
		InstallTestEnvironmentModule()
		local config = {
			config = {
				componentType = "AnyRoot",
				props = { rows = { { componentType = Text } } }
			},
			surfacing = { fullPage = { listContent = { itemsProp = "rows" } } }
		}
		ExpectFunction(#ReadFeedListContentModule(config, "Test", false, false).configs).toBe(1)
		ExpectFunction(ListAdapterModule.hasListContent(config, "Test", false, false)).toBe(true)
	end)
	ItFunction("SHOULD answer the mode latch false and report once when the root lacks the items prop", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), ListAdapterModule (copy), SduiLoggerTelemetryModule (upval)
		local CallbackResult = Callback({})
		InstallTestEnvironmentModule()
		ExpectFunction(ListAdapterModule.hasListContent({
			config = { componentType = "AnyRoot", props = {} },
			surfacing = { fullPage = { listContent = { itemsProp = "rows" } } }
		}, "Test", false, false)).toBe(false)
		local List = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			if value.config.eventName == SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorDetails then
				table.insert(List, value)
			end
		end
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("SHOULD keep 4 entries bound while the List content holds a CollectionGrid, and leave the default otherwise", function()
		-- upvalues: build (upval), CollectionGrid (copy), AnalyticsContext (copy), ExpectFunction (upval), Text (copy)
		build({
			{
				componentType = CollectionGrid,
				analyticsContext = AnalyticsContext
			}
		}, nil, nil, function(p3)
			-- upvalues: ExpectFunction (upval)
			ExpectFunction(p3.overscan(false)).toBe(4)
		end)
		build({
			{
				componentType = Text,
				analyticsContext = AnalyticsContext
			}
		}, nil, nil, function(p3)
			-- upvalues: ExpectFunction (upval)
			ExpectFunction(p3.overscan(false)).toBeNil()
		end)
	end)
end)