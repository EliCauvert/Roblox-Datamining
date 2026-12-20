local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RoutePageModule = require(Parent.PageRuntime.routePage)
local SignalsModule = require(Parent.Signals)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback2 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback1 = TestEntriesModule(AfterEachFunction)
local Runtime = {
	react = function()
		-- upvalues: Parent (copy)
		return require(Parent.PageRuntime.View.React.pageRuntimeReact)
	end
}

local function _(p1, p2)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy)
	return function(p3)
		-- upvalues: UseViewModelModule (upval), p1 (copy), TypedReactModule (upval), p2 (copy)
		local ViewModel = p3.viewModel
		local Greeting = UseViewModelModule(ViewModel)(ViewModel.greeting)
		table.insert(p1, {
			greeting = Greeting,
			defaultFocusRef = p3.defaultFocusRef,
			viewModel = ViewModel
		})
		
		return TypedReactModule.createElement("TextLabel", { Text = p2 or Greeting, Size = UDim2.fromOffset(100, 20) })
	end
end

local function probePage(_)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), SignalsModule (copy), Runtime (copy)
	local t = {}
	local List = {}
	local v2 = nil
	
	local function RecordingView(p1)
		-- upvalues: UseViewModelModule (upval), t (copy), TypedReactModule (upval), v2 (copy)
		local ViewModel = p1.viewModel
		local Greeting = UseViewModelModule(ViewModel)(ViewModel.greeting)
		table.insert(t, {
			greeting = Greeting,
			defaultFocusRef = p1.defaultFocusRef,
			viewModel = ViewModel
		})
		
		return TypedReactModule.createElement("TextLabel", { Text = v2 or Greeting, Size = UDim2.fromOffset(100, 20) })
	end
	
	return {
		viewModel = function(p1)
			-- upvalues: SignalsModule (upval), List (copy)
			local config = {
				greeting = SignalsModule.createComputed(function(p2)
					-- upvalues: p1 (copy)
					return p1.routeParameters(p2).greeting or "hello"
				end),
				onPressed = function() end
			}
			table.insert(List, config)
			
			return config
		end,
		view = {
			react = function()
				-- upvalues: RecordingView (copy)
				return RecordingView
			end
		},
		runtime = Runtime,
		extensions = {}
	}, t, List
end

local config = {
	name = "StandInRow",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy)
		return {
			activeId = SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).activeId
			end)
		}
	end
}

local function StandInRowView(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "StandInSubtabRow",
		Size = UDim2.fromOffset(10, 10)
	})
end

local _ = function()
	-- upvalues: config (copy), StandInRowView (copy)
	return {
		attach = function(p1, p2)
			-- upvalues: config (upval), StandInRowView (upval)
			p1.createChild(config, p2)
			
			return {
				react = function()
					-- upvalues: StandInRowView (upval)
					return StandInRowView
				end
			}
		end
	}
end

local config1 = {
	attach = function(p1, p2)
		-- upvalues: config (copy), StandInRowView (copy)
		p1.createChild(config, p2)
		
		return {
			react = function()
				-- upvalues: StandInRowView (upval)
				return StandInRowView
			end
		}
	end
}

local function definitionOf(p1)
	local config = {
		name = "Probe",
		layout = { content = "scroll", composition = "none" }
	}
	local P11 = p1 or {}
	for i, value in P11 do
		config[i] = value
	end
	return (table.freeze(config))
end

local function mount(ElementResult)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(700, 500)
		}, { Page = ElementResult })
	})))
end

local function countNodes(p2): number
	-- upvalues: countNodes (copy)
	local Total = 1
	
	for _, child in p2.children do
		Total += countNodes(child)
	end
	return Total
end

DescribeFunction("routePage", function()
	-- upvalues: ItFunction (copy), v1 (copy), Callback (copy), probePage (copy), definitionOf (copy), RoutePageModule (copy), Callback1 (copy), ExpectFunction (copy), GetFunction (copy), countNodes (copy), mount (copy), Parent (copy), Runtime (copy), Callback2 (copy), UseViewModelModule (copy), TypedReactModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), config1 (copy)
	ItFunction("SHOULD make the page's own ViewModel the entry's ViewModel, its one node", function()
		-- upvalues: v1 (upval), Callback (upval), probePage (upval), definitionOf (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval), GetFunction (upval), countNodes (upval)
		v1.install()
		Callback()
		local ProbePageResult, _, ProbePageResult3 = probePage((definitionOf()))
		local CallbackResult = Callback1(RoutePageModule(definitionOf(), ProbePageResult), { name = "Probe" })
		ExpectFunction(#ProbePageResult3).toBe(1)
		ExpectFunction(CallbackResult.viewModel).toBe(ProbePageResult3[1])
		local RootsResultEntry = GetFunction().roots()[CallbackResult.entry.key]
		ExpectFunction(RootsResultEntry).never.toBeNil()
		local Total = 1
		
		for _, child in RootsResultEntry.children do
			Total += countNodes(child)
		end
		ExpectFunction(Total).toBe(1)
		ExpectFunction(RootsResultEntry.viewModel).toBe(ProbePageResult3[1])
	end)
	ItFunction("SHOULD hand the View its ViewModel and the focus ref, and keep one component per route", function()
		-- upvalues: v1 (upval), Callback (upval), probePage (upval), definitionOf (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval), mount (upval)
		v1.install()
		Callback()
		
		local function DefaultFocusRef(_) end
		
		local ProbePageResult, ProbePageResult2, ProbePageResult3 = probePage((definitionOf()))
		local RoutePageModuleResult = RoutePageModule(definitionOf(), ProbePageResult)
		local CallbackResult = Callback1(RoutePageModuleResult, {
			routeParameters = { greeting = "hi" },
			defaultFocusRef = DefaultFocusRef
		})
		ExpectFunction(RoutePageModuleResult.react()).toBe(RoutePageModuleResult.react())
		mount(CallbackResult.element(RoutePageModuleResult.react()))
		ExpectFunction(#ProbePageResult2).toBe(1)
		ExpectFunction(ProbePageResult2[1].greeting).toBe("hi")
		ExpectFunction(ProbePageResult2[1].viewModel).toBe(ProbePageResult3[1])
		ExpectFunction(ProbePageResult2[1].defaultFocusRef).toBe(DefaultFocusRef)
	end)
	ItFunction("SHOULD route a page on the defaults: an empty ViewModel per entry, a blank full-width View", function()
		-- upvalues: v1 (upval), Callback (upval), Parent (upval), Runtime (upval), RoutePageModule (upval), definitionOf (upval), Callback1 (upval), mount (upval), ExpectFunction (upval), Callback2 (upval)
		v1.install()
		Callback()
		local RoutePageModuleResult = RoutePageModule(definitionOf(), {
			viewModel = require(Parent.PageRuntime.emptyViewModel),
			view = {
				react = function()
					-- upvalues: Parent (upval)
					return require(Parent.PageRuntime.View.React.blankView)
				end
			},
			runtime = Runtime,
			extensions = {}
		})
		local CallbackResult = Callback1(RoutePageModuleResult)
		local CallbackResult1 = Callback1(RoutePageModuleResult)
		local MountResult = mount(CallbackResult.element(RoutePageModuleResult.react()))
		ExpectFunction(CallbackResult.viewModel).toEqual({})
		ExpectFunction(CallbackResult.viewModel).never.toBe(CallbackResult1.viewModel)
		local BlankPageView = MountResult.queryByTestId("BlankPageView")
		ExpectFunction(BlankPageView).never.toBeNil()
		Callback2(function()
			-- upvalues: ExpectFunction (upval), BlankPageView (copy)
			ExpectFunction(BlankPageView.AbsoluteSize).toEqual(Vector2.new(700, 0))
		end)
		ExpectFunction(#BlankPageView:GetChildren()).toBe(0)
	end)
	ItFunction("SHOULD draw no body title for a definition with a titleKey (the route header carries it)", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), mount (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local DefinitionOfResult = definitionOf({ titleKey = "Probe.Title" })
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, (probePage(DefinitionOfResult)))
		local MountResult = mount(Callback1(RoutePageModuleResult).element(RoutePageModuleResult.react()))
		ExpectFunction(MountResult.container:FindFirstChild("Probe.Title", true) or MountResult.queryByText("Probe.Title")).toBeNil()
	end)
	ItFunction("SHOULD draw the sticky header View from the same ViewModel in its own memoized Container", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), UseViewModelModule (upval), TypedReactModule (upval), RoutePageModule (upval), mount (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local t = {}
		local DefinitionOfResult = definitionOf({
			layout = { content = "scroll", composition = "none", sticky = true }
		})
		local ProbePageResult, ProbePageResult2 = probePage(DefinitionOfResult)
		
		function ProbePageResult.view.stickyHeader()
			-- upvalues: t (copy), UseViewModelModule (upval), TypedReactModule (upval)
			local v2 = "Sticky"
			
			return function(p3)
				-- upvalues: UseViewModelModule (upval), t (copy), TypedReactModule (upval), v2 (copy)
				local ViewModel = p3.viewModel
				local Greeting = UseViewModelModule(ViewModel)(ViewModel.greeting)
				table.insert(t, {
					greeting = Greeting,
					defaultFocusRef = p3.defaultFocusRef,
					viewModel = ViewModel
				})
				
				return TypedReactModule.createElement("TextLabel", { Text = v2 or Greeting, Size = UDim2.fromOffset(100, 20) })
			end
		end
		
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, ProbePageResult)
		mount(Callback1(RoutePageModuleResult).element(RoutePageModuleResult.react()))
		ExpectFunction(#t).toBe(1)
		ExpectFunction(t[1].greeting).toBe("hello")
		ExpectFunction(#ProbePageResult2).toBe(1)
	end)
	ItFunction("SHOULD log the route's mount exposures when each entry is created", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), RoutePageModule (upval), probePage (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		local CallbackResult = Callback()
		local DefinitionOfResult = definitionOf({
			mountExposures = { { layer = "Dev.Probe", kind = "user" } }
		})
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, (probePage(DefinitionOfResult)))
		Callback1(RoutePageModuleResult)
		Callback1(RoutePageModuleResult)
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({
			{ layer = "Dev.Probe", kind = "user" },
			{ layer = "Dev.Probe", kind = "user" }
		})
	end)
	ItFunction("SHOULD call the extension hooks with the runtime's defaults", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), Callback1 (upval), mount (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local DefinitionOfResult = definitionOf()
		local ProbePageResult = probePage(DefinitionOfResult)
		local List = {}
		
		local function Wrapper(_)
			-- upvalues: List (copy)
			table.insert(List, "routeView")
			
			return nil
		end
		
		ProbePageResult.extensions = {
			createEntryViewModel = function(p3, Callback)
				-- upvalues: List (copy)
				table.insert(List, "createEntryViewModel")
				
				return Callback(p3)
			end,
			routeView = function(_)
				-- upvalues: Wrapper (copy)
				return Wrapper
			end
		}
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, ProbePageResult)
		mount(Callback1(RoutePageModuleResult).element(RoutePageModuleResult.react()))
		ExpectFunction(List).toEqual({ "createEntryViewModel", "routeView" })
	end)
	ItFunction("SHOULD load each entry's own data when a declared request field reads a route parameter", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hi\"}",
				headers = {}
			}
		end)
		local SortedPage = definitionOf({
			name = "SortedPage",
			data = {
				request = {
					name = "SortedPage",
					method = "GET",
					base = "apis",
					path = "/sorted/v1",
					encoding = "json"
				}
			},
			requestOptions = {
				requestFields = { sortId = { routeParameter = "greeting" } }
			}
		})
		local ProbePageResult = probePage(SortedPage)
		local List = {}
		ProbePageResult.extensions = {
			beforePageBuild = function(_, p3)
				-- upvalues: List (copy)
				table.insert(List, (tostring(p3.greeting)))
			end
		}
		local RoutePageModuleResult = RoutePageModule(SortedPage, ProbePageResult)
		Callback1(RoutePageModuleResult, {
			name = "SortedPage",
			routeParameters = { greeting = "top" }
		})
		Callback1(RoutePageModuleResult, {
			name = "SortedPage",
			routeParameters = { greeting = "bottom" }
		})
		ExpectFunction(List).toEqual({ "top", "bottom" })
	end)
	ItFunction("SHOULD load again when a navigate changes a route parameter a declared request field reads", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hi\"}",
				headers = {}
			}
		end)
		local SortedPage = definitionOf({
			name = "SortedPage",
			data = {
				request = {
					name = "SortedPage",
					method = "GET",
					base = "apis",
					path = "/sorted/v1",
					encoding = "json"
				}
			},
			requestOptions = {
				requestFields = { sortId = { routeParameter = "greeting" } }
			}
		})
		local ProbePageResult = probePage(SortedPage)
		local List = {}
		ProbePageResult.extensions = {
			beforePageBuild = function(_, p3)
				-- upvalues: List (copy)
				table.insert(List, (tostring(p3.greeting)))
			end
		}
		local CallbackResult = Callback1(RoutePageModule(SortedPage, ProbePageResult), {
			name = "SortedPage",
			changingRouteParameters = true,
			routeParameters = { greeting = "top" }
		})
		ExpectFunction(List).toEqual({ "top" })
		CallbackResult.setRouteParameters({ greeting = "bottom" })
		ExpectFunction(List).toEqual({ "top", "bottom" })
		CallbackResult.setRouteParameters({ greeting = "bottom", other = "x" })
		ExpectFunction(List).toEqual({ "top", "bottom" })
	end)
	ItFunction("SHOULD release a resource the entry switched away from, so an account switch re-sends only the current key", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		local CallbackResult = Callback()
		local Count = 0
		CallbackResult.respond(function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hi\"}",
				headers = {}
			}
		end)
		local SortedPage = definitionOf({
			name = "SortedPage",
			data = {
				request = {
					name = "SortedPage",
					method = "GET",
					base = "apis",
					path = "/sorted/v1",
					encoding = "json"
				}
			},
			requestOptions = {
				requestFields = { sortId = { routeParameter = "greeting" } }
			}
		})
		local CallbackResult1 = Callback1(RoutePageModule(SortedPage, (probePage(SortedPage))), {
			name = "SortedPage",
			changingRouteParameters = true,
			routeParameters = { greeting = "top" }
		})
		CallbackResult1.setRouteParameters({ greeting = "bottom" })
		CallbackResult1.setRouteParameters({ greeting = "middle" })
		ExpectFunction(Count).toBe(3)
		CallbackResult.set.userId(2)
		ExpectFunction(Count).toBe(4)
	end)
	ItFunction("SHOULD merge the parameters a test entry's setRouteParameters gives into its current ones, as a navigate does", function()
		-- upvalues: v1 (upval), Callback (upval), probePage (upval), definitionOf (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local CallbackResult = Callback1(RoutePageModule(definitionOf(), (probePage((definitionOf())))), {
			changingRouteParameters = true,
			routeParameters = { greeting = "top" }
		})
		CallbackResult.setRouteParameters({ other = "x" })
		ExpectFunction(CallbackResult.viewModel.greeting(false)).toBe("top")
	end)
	ItFunction("SHOULD give the page's beforePageBuild each response with the entry's route parameters", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval)
		v1.install()
		Callback().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hi\"}",
				headers = {}
			}
		end)
		local Greeted = definitionOf({
			name = "Greeted",
			data = {
				request = {
					name = "Greeted",
					method = "GET",
					base = "apis",
					path = "/greeted/v1",
					encoding = "json"
				}
			}
		})
		local ProbePageResult = probePage(Greeted)
		local List = {}
		ProbePageResult.extensions = {
			beforePageBuild = function(Response, RouteParameters, IsStoredCopy)
				-- upvalues: List (copy)
				table.insert(List, {
					response = Response,
					routeParameters = RouteParameters,
					isStoredCopy = IsStoredCopy
				})
			end
		}
		Callback1(RoutePageModule(Greeted, ProbePageResult), { name = "Greeted", routeParameters = { greeting = "yo" } })
		ExpectFunction(List).toEqual({
			{
				isStoredCopy = false,
				response = { message = "hi" },
				routeParameters = { greeting = "yo" }
			}
		})
	end)
	ItFunction("SHOULD draw a List page's rows by kind, a mapped kind through its shared row view", function()
		-- upvalues: v1 (upval), Callback (upval), TypedReactModule (upval), definitionOf (upval), SignalsModule (upval), Runtime (upval), RoutePageModule (upval), mount (upval), Callback1 (upval), Callback2 (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local List = {}
		local List1 = {}
		
		local function _(p3)
			-- upvalues: List (copy), TypedReactModule (upval)
			return function()
				-- upvalues: List (upval), p3 (copy), TypedReactModule (upval)
				return function(p4)
					-- upvalues: List (upval), p3 (upval), TypedReactModule (upval)
					table.insert(List, `{p3}:{p4.item.key}`)
					p4.viewModel.onRowShown(p4.item.key)
					
					return TypedReactModule.createElement("TextLabel", { Text = p4.item.key, Size = UDim2.new(1, 0, 0, 40) })
				end
			end
		end
		
		local v2 = "text"
		
		local function Text()
			-- upvalues: List (copy), v2 (copy), TypedReactModule (upval)
			return function(p3)
				-- upvalues: List (upval), v2 (upval), TypedReactModule (upval)
				table.insert(List, `{v2}:{p3.item.key}`)
				p3.viewModel.onRowShown(p3.item.key)
				
				return TypedReactModule.createElement("TextLabel", { Text = p3.item.key, Size = UDim2.new(1, 0, 0, 40) })
			end
		end
		
		local v3 = "grid"
		local RoutePageModuleResult = RoutePageModule(definitionOf({
			layout = {
				content = "list",
				composition = "none",
				rowViews = { gridHeader = "grid", gridBand = "grid" }
			}
		}), {
			viewModel = function(_)
				-- upvalues: SignalsModule (upval), List1 (copy)
				return {
					listItems = SignalsModule.createComputed(function()
						return {
							{ key = "a", kind = "text" },
							{ key = "b", kind = "gridHeader" },
							{ key = "c", kind = "gridBand" }
						}
					end),
					onRowShown = function(p3)
						-- upvalues: List1 (upval)
						table.insert(List1, p3)
					end
				}
			end,
			view = {
				react = function()
					return function()
						return nil
					end
				end
			},
			rows = {
				react = {
					text = Text,
					grid = function()
						-- upvalues: List (copy), v3 (copy), TypedReactModule (upval)
						return function(p3)
							-- upvalues: List (upval), v3 (upval), TypedReactModule (upval)
							table.insert(List, `{v3}:{p3.item.key}`)
							p3.viewModel.onRowShown(p3.item.key)
							
							return TypedReactModule.createElement("TextLabel", { Text = p3.item.key, Size = UDim2.new(1, 0, 0, 40) })
						end
					end
				}
			},
			runtime = Runtime,
			extensions = {}
		})
		mount(Callback1(RoutePageModuleResult).element(RoutePageModuleResult.react()))
		Callback2(function()
			-- upvalues: List (copy), ExpectFunction (upval), List1 (copy)
			local Copy = table.clone(List)
			table.sort(Copy)
			ExpectFunction(Copy).toEqual({ "grid:b", "grid:c", "text:a" })
			table.sort(List1)
			ExpectFunction(List1).toEqual({ "a", "b", "c" })
		end)
	end)
	ItFunction("SHOULD NOT re-render a row that uses the page ViewModel for actions when page state changes", function()
		-- upvalues: v1 (upval), Callback (upval), UseViewModelModule (upval), TypedReactModule (upval), definitionOf (upval), SignalsModule (upval), Runtime (upval), RoutePageModule (upval), mount (upval), Callback1 (upval), Callback2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		v1.install()
		Callback()
		local List = {}
		local v2 = nil
		local RoutePageModuleResult = RoutePageModule(definitionOf({ layout = { content = "list", composition = "none" } }), {
			viewModel = function(_)
				-- upvalues: SignalsModule (upval), v2 (ref)
				local One, One2 = SignalsModule.createSignal("one")
				v2 = One2
				
				return {
					label = One,
					listItems = SignalsModule.createComputed(function()
						return {
							{ key = "a", kind = "actions" },
							{ key = "b", kind = "bound" }
						}
					end),
					onRowShown = function() end
				}
			end,
			view = {
				react = function()
					return function()
						return nil
					end
				end
			},
			rows = {
				react = {
					actions = function()
						-- upvalues: List (copy), TypedReactModule (upval)
						return function(p3)
							-- upvalues: List (upval), TypedReactModule (upval)
							p3.viewModel.onRowShown(p3.item.key)
							table.insert(List, `actions:{p3.item.key}`)
							
							return TypedReactModule.createElement("TextLabel", { Text = p3.item.key, Size = UDim2.new(1, 0, 0, 40) })
						end
					end,
					bound = function()
						-- upvalues: UseViewModelModule (upval), List (copy), TypedReactModule (upval)
						return function(p3)
							-- upvalues: UseViewModelModule (upval), List (upval), TypedReactModule (upval)
							table.insert(List, `bound:{UseViewModelModule(p3.viewModel)(p3.viewModel.label)}`)
							
							return TypedReactModule.createElement("TextLabel", { Text = p3.item.key, Size = UDim2.new(1, 0, 0, 40) })
						end
					end
				}
			},
			runtime = Runtime,
			extensions = {}
		})
		mount(Callback1(RoutePageModuleResult).element(RoutePageModuleResult.react()))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), List (copy)
			ExpectFunction(table.find(List, "actions:a")).never.toBeNil()
			ExpectFunction(table.find(List, "bound:one")).never.toBeNil()
		end)
		table.clear(List)
		ReactTestingLibraryModule.act(function()
			-- upvalues: v2 (ref)
			assert(v2, "built")("two")
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), List (copy)
			ExpectFunction(List).toEqual({ "bound:two" })
		end)
	end)
	ItFunction("SHOULD give a drawer page's footer slot the same entry ViewModel", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), UseViewModelModule (upval), TypedReactModule (upval), RoutePageModule (upval), Callback1 (upval), ExpectFunction (upval), mount (upval)
		v1.install()
		Callback()
		local List = {}
		local DefinitionOfResult = definitionOf()
		local ProbePageResult, _, ProbePageResult3 = probePage(DefinitionOfResult)
		
		function ProbePageResult.view.footer()
			-- upvalues: List (copy), UseViewModelModule (upval), TypedReactModule (upval)
			local v2 = nil
			
			return function(p3)
				-- upvalues: UseViewModelModule (upval), List (copy), TypedReactModule (upval), v2 (copy)
				local ViewModel = p3.viewModel
				local Greeting = UseViewModelModule(ViewModel)(ViewModel.greeting)
				table.insert(List, {
					greeting = Greeting,
					defaultFocusRef = p3.defaultFocusRef,
					viewModel = ViewModel
				})
				
				return TypedReactModule.createElement("TextLabel", {
					Text = v2 or Greeting,
					Size = UDim2.fromOffset(100, 20)
				})
			end
		end
		
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, ProbePageResult)
		local TheRouteHasAFooterSlot = assert(RoutePageModuleResult.slots, "the route has a footer slot")
		local CallbackResult = Callback1(RoutePageModuleResult)
		ExpectFunction(TheRouteHasAFooterSlot.footer.react()).toBe(TheRouteHasAFooterSlot.footer.react())
		mount(CallbackResult.element(TheRouteHasAFooterSlot.footer.react()))
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].greeting).toBe("hello")
		ExpectFunction(List[1].viewModel).toBe(ProbePageResult3[1])
	end)
	ItFunction("SHOULD make a container page's subtab row a child of the page's ViewModel and draw it by the entry's key", function()
		-- upvalues: v1 (upval), Callback (upval), definitionOf (upval), probePage (upval), SignalsModule (upval), RoutePageModule (upval), config1 (upval), Callback1 (upval), ExpectFunction (upval), GetFunction (upval), countNodes (upval), mount (upval), TypedReactModule (upval)
		v1.install()
		Callback()
		local List = {}
		local DefinitionOfResult = definitionOf()
		local ProbePageResult, _, ProbePageResult3 = probePage(DefinitionOfResult)
		local ProbeA, ProbeA2 = SignalsModule.createSignal("ProbeA")
		local List1 = {}
		local RoutePageModuleResult = RoutePageModule(DefinitionOfResult, ProbePageResult, {
			subtabRow = function()
				-- upvalues: List (copy), config1 (upval)
				return {
					attach = function(p3, Callback)
						-- upvalues: List (upval), config1 (upval)
						table.insert(List, Callback(false))
						
						return config1.attach(p3, Callback)
					end
				}
			end
		})
		local CallbackResult = Callback1({
			createEntryViewModel = function(p3, Tbl)
				-- upvalues: ProbeA (copy), List1 (copy), RoutePageModuleResult (copy)
				local Copy = table.clone(Tbl)
				Copy.subtabs = {
					visible = function()
						return {
							{ route = "ProbeA", labelKey = "Probe.A" },
							{ route = "ProbeB", labelKey = "Probe.B" }
						}
					end,
					selectedSubtab = ProbeA,
					pressSubtab = function(p4)
						-- upvalues: List1 (upval)
						table.insert(List1, p4)
					end
				}
				
				return RoutePageModuleResult.createEntryViewModel(p3, Copy)
			end
		})
		ExpectFunction(CallbackResult.viewModel).toBe(ProbePageResult3[1])
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].activeId).toBe("ProbeA")
		ExpectFunction(#List[1].subtabs).toBe(2)
		List[1].onActivated("ProbeB")
		ExpectFunction(List1).toEqual({ "ProbeB" })
		ProbeA2("ProbeB")
		local Total = 1
		
		for _, child in GetFunction().roots()[CallbackResult.entry.key].children do
			Total += countNodes(child)
		end
		ExpectFunction(Total).toBe(2)
		local AContainerRouteHasASubtabRow = assert(RoutePageModuleResult.subtabRow, "a container route has a subtab row")
		ExpectFunction(AContainerRouteHasASubtabRow.react()).toBe(AContainerRouteHasASubtabRow.react())
		ExpectFunction(mount(TypedReactModule.createElement(AContainerRouteHasASubtabRow.react(), { headerKey = CallbackResult.entry.key })).getByTestId("StandInSubtabRow")).toBeDefined()
	end)
end)