local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local BuildPageRowsModule = require(Parent.SduiVerticalFeed.buildPageRows)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(Kind, ListRowViews, p1)
	-- upvalues: Callback (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy)
	local CallbackResult = Callback()
	require(Parent.SduiRenderer.View.React.getSduiComponentViews)().register("Thing", function()
		-- upvalues: ListRowViews (copy)
		return {
			component = function()
				return nil
			end,
			listRowViews = ListRowViews
		}
	end)
	local SduiListRowModule = require(script.Parent.SduiListRow)
	local config = {
		item = { key = "row", kind = Kind, view = table.clone(p1 or {}) }
	}
	config.item.view.kind = "mapperRow"
	config.item.view.row = config.item.view.row or { viewModel = "vm" }
	config.item.view.componentType = "Thing"
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiListRowModule, config)), CallbackResult
end

DescribeFunction("SduiListRow mapper rows", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), Parent (copy), Jest (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy)
	ItFunction("reports NoComponentRegistered for a kind with no View", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local MissingKind, MissingKind2 = render("missingKind", {})
		local List = {}
		
		for _, call in MissingKind2.calls do
			if call.method == "reportError" then
				table.insert(List, call)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].arguments[1]).toBe("NoComponentRegistered")
		ExpectFunction(List[1].arguments[2].componentType).toBe("missingKind")
		ExpectFunction(#MissingKind2.takeReportedErrors()).toBe(1)
		ExpectFunction(MissingKind.container).never.toBeNil()
	end)
	ItFunction("SHOULD stamp the entry's first row for impressions when its kind has no View", function()
		-- upvalues: Parent (upval), Jest (upval), Callback (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local ImpressionFramesModule = require(Parent.Impressions.impressionFrames)
		local List = {}
		local WriteFunction = ImpressionFramesModule.write
		Jest.spyOn(ImpressionFramesModule, "write").mockImplementation(function(p1, p2, p3, p4)
			-- upvalues: List (copy), WriteFunction (copy)
			table.insert(List, p2)
			
			return WriteFunction(p1, p2, p3, p4)
		end)
		local ImpressionStamp = { tag = "Test" }
		local CallbackResult = Callback()
		require(Parent.SduiRenderer.View.React.getSduiComponentViews)().register("Thing", function()
			return {
				component = function()
					return nil
				end,
				listRowViews = {}
			}
		end)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(require(script.Parent.SduiListRow), {
			item = {
				key = "row",
				kind = "missingKind",
				view = {
					kind = "mapperRow",
					componentType = "Thing",
					impressionIndex = 1,
					row = { viewModel = "vm" },
					impressionStamp = ImpressionStamp
				}
			}
		}))
		ExpectFunction(List).toContain(ImpressionStamp)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("draws the entry's own row passed through a mapper as an empty frame, reporting nothing", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local SduiFeedRow, SduiFeedRow2 = render("sduiFeedRow", {})
		ExpectFunction(#SduiFeedRow2.calls).toBe(0)
		ExpectFunction(SduiFeedRow.container).never.toBeNil()
	end)
	ItFunction("SHOULD draw a list mapper row's frame as a selection group with the entry's behaviors", function()
		-- upvalues: render (upval), TypedReactModule (upval), ExpectFunction (upval)
		local Parent = render("thingKind", {
			thingKind = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("TextLabel", { Text = "inside the row frame" })
			end
		}, {
			isListRow = true,
			selectionBehaviorLeft = Enum.SelectionBehavior.Escape,
			selectionBehaviorRight = Enum.SelectionBehavior.Stop
		}).getByText("inside the row frame").Parent
		ExpectFunction(Parent.SelectionGroup).toBe(true)
		ExpectFunction(Parent.SelectionBehaviorLeft).toBe(Enum.SelectionBehavior.Escape)
		ExpectFunction(Parent.SelectionBehaviorRight).toBe(Enum.SelectionBehavior.Stop)
	end)
	ItFunction("SHOULD draw a grid band's frame as no selection group: the band walks its own tiles", function()
		-- upvalues: render (upval), TypedReactModule (upval), ExpectFunction (upval)
		ExpectFunction(render("thingKind", {
			thingKind = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("TextLabel", { Text = "inside the band frame" })
			end
		}, {
			isListRow = true,
			row = { band = { columns = 1 } },
			selectionBehaviorLeft = Enum.SelectionBehavior.Escape,
			selectionBehaviorRight = Enum.SelectionBehavior.Stop
		}).getByText("inside the band frame").Parent.SelectionGroup).toBe(false)
	end)
	ItFunction("draws the View of a registered kind without reporting", function()
		-- upvalues: Jest (upval), render (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local _, ThingKind2 = render("thingKind", {
			thingKind = function(p1)
				-- upvalues: FnResult (copy)
				FnResult(p1.viewModel)
				
				return nil
			end
		})
		ExpectFunction(FnResult).toHaveBeenCalledWith("vm")
		ExpectFunction(#ThingKind2.calls).toBe(0)
	end)
end)
DescribeFunction("SduiListRow render cache", function()
	-- upvalues: ItFunction (copy), Callback (copy), SduiComponentTypeModule (copy), Parent (copy), GetSduiListRowsRegistryModule (copy), InstallTestEnvironmentModule (copy), SignalsModule (copy), CreatePageViewModelModule (copy), BuildPageRowsModule (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD leave an unchanged mapper entry's tagged first row alone when buildPageRows recomputes", function()
		-- upvalues: Callback (upval), SduiComponentTypeModule (upval), Parent (upval), GetSduiListRowsRegistryModule (upval), InstallTestEnvironmentModule (upval), SignalsModule (upval), CreatePageViewModelModule (upval), BuildPageRowsModule (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Text = SduiComponentTypeModule.Text
		local Tbl = {}
		require(Parent.SduiRenderer.View.React.getSduiComponentViews)().register(Text, function()
			-- upvalues: Tbl (copy)
			return {
				component = function()
					return nil
				end,
				listRowViews = {
					header = function(p1)
						-- upvalues: Tbl (upval)
						Tbl[p1.viewModel] = (Tbl[p1.viewModel] or 0) + 1
						
						return nil
					end
				}
			}
		end)
		GetSduiListRowsRegistryModule().registerAll({
			[Text] = {
				getLazyMapper = function()
					return function(p1)
						return {
							rows = {
								{
									key = "header",
									kind = "header",
									view = { viewModel = p1.key }
								}
							}
						}
					end
				end
			}
		})
		InstallTestEnvironmentModule()
		local config = {
			componentType = Text,
			analyticsContext = { setLocalAnalyticsData = function() end }
		}
		local Signal, Signal2 = SignalsModule.createSignal({ config, config })
		local v1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = { page = "Test" },
			create = function(p1)
				-- upvalues: v1 (ref), BuildPageRowsModule (upval), Signal (copy)
				v1 = BuildPageRowsModule(p1, function(p2)
					-- upvalues: Signal (upval)
					return {
						debugName = "Test",
						configKey = "Test",
						componentType = "Root",
						impressionsTag = "Test",
						content = {
							gapBetweenItems = 16,
							gapAfterFirstItem = 8,
							configs = Signal(p2)
						},
						sduiContext = {
							appPage = "Test",
							dependencies = {
								logger = { reportError = function() end }
							}
						},
						localAnalyticsData = { configKey = "Test", appPage = "Test" }
					}
				end)
				
				return {}
			end
		})
		
		local function tree(ItemsResult)
			-- upvalues: TypedReactModule (upval)
			local Elements = {}
			
			for _, Item in ItemsResult do
				Elements[Item.key] = TypedReactModule.createElement(require(script.Parent.SduiListRow), { item = Item })
			end
			return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
		end
		
		local RenderResult = ReactTestingLibraryModule.render(tree(v1.items(false)))
		local Copy = table.clone(Tbl)
		ExpectFunction(next(Copy) ~= nil).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy), config (copy)
			Signal2({ config, config, config })
		end)
		RenderResult.rerender(tree(v1.items(false)))
		ExpectFunction(Tbl[`Root1_{Text}`]).toBe(Copy[`Root1_{Text}`])
		ExpectFunction(#CallbackResult.calls).toBe(0)
		PageViewModelModule2()
	end)
end)
DescribeFunction("SDUI List contract (row view)", function()
	-- upvalues: ItFunction (copy), Callback (copy), SduiComponentTypeModule (copy), Parent (copy), TypedReactModule (copy), GetSduiListRowsRegistryModule (copy), InstallTestEnvironmentModule (copy), CreatePageViewModelModule (copy), BuildPageRowsModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("R2 SHOULD draw an unregistered type's one row through the normal component registry", function()
		-- upvalues: Callback (upval), SduiComponentTypeModule (upval), Parent (upval), TypedReactModule (upval), GetSduiListRowsRegistryModule (upval), InstallTestEnvironmentModule (upval), CreatePageViewModelModule (upval), BuildPageRowsModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		Callback()
		local Text = SduiComponentTypeModule.Text
		local Count = 0
		require(Parent.SduiRenderer.getSduiNodeDefinitions)().register(Text, function()
			return {}
		end)
		require(Parent.SduiRenderer.View.React.getSduiComponentViews)().register(Text, function()
			-- upvalues: Count (ref), TypedReactModule (upval)
			return {
				component = function()
					-- upvalues: Count (upval), TypedReactModule (upval)
					Count += 1
					
					return TypedReactModule.createElement("Frame", { Name = "NormalText" })
				end
			}
		end)
		GetSduiListRowsRegistryModule().registerAll({
			[Text] = {
				getLazyMapper = function()
					return nil
				end
			}
		})
		InstallTestEnvironmentModule()
		local v1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = { page = "Test" },
			create = function(p1)
				-- upvalues: v1 (ref), BuildPageRowsModule (upval), Text (copy)
				v1 = BuildPageRowsModule(p1, function()
					-- upvalues: Text (upval)
					return {
						debugName = "Test",
						configKey = "Test",
						componentType = "Root",
						impressionsTag = "Test",
						content = {
							configs = {
								{
									componentType = Text,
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
				end)
				
				return {}
			end
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(require(script.Parent.SduiListRow), { item = v1.items(false)[1] }))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(RenderResult.container:FindFirstChild("NormalText", true)).never.toBeNil()
		RenderResult.unmount()
		PageViewModelModule2()
	end)
end)