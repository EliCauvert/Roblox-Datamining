local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local RoutePageModule = require(Parent.PageRuntime.routePage)
local SubtabRowModule = require(Parent.ViewSwitcher.subtabRow)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(AfterEachFunction)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)

local function ProbeView(_)
	return nil
end

DescribeFunction("subtabRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), v1 (copy), Callback (copy), ProbeView (copy), Parent (copy), RoutePageModule (copy), SubtabRowModule (copy), Callback1 (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD be taken whole by routePage and draw the entry's subtabs as the ViewSwitcher's tabs", function()
		-- upvalues: v1 (upval), Callback (upval), ProbeView (upval), Parent (upval), RoutePageModule (upval), SubtabRowModule (upval), Callback1 (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		v1.install()
		Callback()
		local Probe = RoutePageModule({
			name = "Probe",
			layout = { content = "scroll", composition = "none" }
		}, {
			viewModel = function()
				return {}
			end,
			view = {
				react = function()
					-- upvalues: ProbeView (upval)
					return ProbeView
				end
			},
			runtime = {
				react = function()
					-- upvalues: Parent (upval)
					return require(Parent.PageRuntime.View.React.pageRuntimeReact)
				end
			},
			extensions = {}
		}, {
			subtabRow = function()
				-- upvalues: SubtabRowModule (upval)
				return SubtabRowModule
			end
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Host = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(700, 100)
			}, {
				Row = TypedReactModule.createElement(assert(Probe.subtabRow, "a container route has a subtab row").react(), {
					headerKey = Callback1({
						createEntryViewModel = function(p1, Tbl)
							-- upvalues: SignalsModule (upval), Probe (copy)
							local Copy = table.clone(Tbl)
							local list = {
								{ id = "probeA", route = "ProbeA", labelKey = "Probe.A" },
								{ id = "probeB", route = "ProbeB", labelKey = "Probe.B" }
							}
							Copy.subtabs = {
								visible = function()
									-- upvalues: list (copy)
									return list
								end,
								selectedSubtab = SignalsModule.createSignal("ProbeA"),
								pressSubtab = function(_) end
							}
							
							return Probe.createEntryViewModel(p1, Copy)
						end
					}).entry.key
				})
			})
		}))
		ExpectFunction(RenderResult.getByTestId("ShellFoundationContainer.SubTabs")).toBeDefined()
		ExpectFunction(RenderResult.getByTestId("--view-switcher--item-ProbeA")).toBeDefined()
		ExpectFunction(RenderResult.getByTestId("--view-switcher--item-ProbeB")).toBeDefined()
	end)
end)