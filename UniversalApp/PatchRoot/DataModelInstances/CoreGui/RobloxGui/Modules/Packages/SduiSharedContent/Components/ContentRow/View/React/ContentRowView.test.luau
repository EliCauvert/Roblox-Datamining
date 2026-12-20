local Components = script:FindFirstAncestor("Components")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ContentRowViewModule = require(Components.ContentRow.View.React.ContentRowView)
local FireEvent = ReactTestingLibraryModule.fireEvent
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function _(Name)
	-- upvalues: TypedReactModule (copy)
	return {
		[Name] = TypedReactModule.createElement("Frame", { Name = Name })
	}
end

local function renderRows(p1, p2)
	-- upvalues: TypedReactModule (copy), ContentRowViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local Elements = {}
	
	for i = 1, p1 do
		local Copy = table.clone(p2 or {})
		Copy.layoutOrder = i
		Elements["Row" .. i] = TypedReactModule.createElement(ContentRowViewModule, Copy)
	end
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 500) }, Elements)
	}))
end

local function find(p3, ChildName)
	return p3.container:FindFirstChild(ChildName, true)
end

DescribeFunction("ContentRowView", function()
	-- upvalues: ItFunction (copy), renderRows (copy), TypedReactModule (copy), ExpectFunction (copy), find (copy), ReactTestingLibraryModule (copy), FireEvent (copy), FoundationModule (copy), CountNodesModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD draw a column only when its slot has a node, in leading, content, trailing order", function()
		-- upvalues: renderRows (upval), TypedReactModule (upval), ExpectFunction (upval), find (upval)
		local RenderRowsResult = renderRows(1, {
			leading = {
				L = TypedReactModule.createElement("Frame", { Name = "L" })
			},
			trailing = {
				T = TypedReactModule.createElement("Frame", { Name = "T" })
			}
		})
		ExpectFunction(find(RenderRowsResult, "LeadingColumn")).never.toBeNil()
		ExpectFunction(find(RenderRowsResult, "ContentColumn")).toBeNil()
		ExpectFunction(find(RenderRowsResult, "TrailingColumn")).never.toBeNil()
		ExpectFunction(RenderRowsResult.container:FindFirstChild("LeadingColumn", true).LayoutOrder).toBe(1)
		ExpectFunction(RenderRowsResult.container:FindFirstChild("TrailingColumn", true).LayoutOrder).toBe(3)
	end)
	ItFunction("SHOULD swap trailing for trailingHover while a pointer hovers the row", function()
		-- upvalues: renderRows (upval), TypedReactModule (upval), ExpectFunction (upval), find (upval), ReactTestingLibraryModule (upval), FireEvent (upval)
		local RenderRowsResult = renderRows(1, {
			content = {
				C = TypedReactModule.createElement("Frame", { Name = "C" })
			},
			trailing = {
				T = TypedReactModule.createElement("Frame", { Name = "T" })
			},
			trailingHover = {
				H = TypedReactModule.createElement("Frame", { Name = "H" })
			}
		})
		local Parent = RenderRowsResult.container:FindFirstChild("ContentColumn", true).Parent
		ExpectFunction(find(RenderRowsResult, "T")).never.toBeNil()
		ExpectFunction(find(RenderRowsResult, "H")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: FireEvent (upval), Parent (copy)
			FireEvent.mouseEnter(Parent)
		end)
		ExpectFunction(find(RenderRowsResult, "T")).toBeNil()
		ExpectFunction(find(RenderRowsResult, "H")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: FireEvent (upval), Parent (copy)
			FireEvent.mouseLeave(Parent)
		end)
		ExpectFunction(find(RenderRowsResult, "T")).never.toBeNil()
		ExpectFunction(find(RenderRowsResult, "H")).toBeNil()
	end)
	ItFunction("SHOULD never swap in trailingHover for a touch press, which reports Pressed with no Hover before it", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), renderRows (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), find (upval)
		local CreateElementFunction = TypedReactModule.createElement
		local OnStateChanged = nil
		
		function TypedReactModule.createElement(View, p3, ...)
			-- upvalues: FoundationModule (upval), OnStateChanged (ref), CreateElementFunction (copy)
			if View == FoundationModule.View and p3 ~= nil and p3.onStateChanged ~= nil then
				OnStateChanged = p3.onStateChanged
			end
			return CreateElementFunction(View, p3, ...)
		end
		
		local RenderRowsResult = renderRows(1, {
			content = {
				C = TypedReactModule.createElement("Frame", { Name = "C" })
			},
			trailing = {
				T = TypedReactModule.createElement("Frame", { Name = "T" })
			},
			trailingHover = {
				H = TypedReactModule.createElement("Frame", { Name = "H" })
			}
		})
		TypedReactModule.createElement = CreateElementFunction
		local Callback = OnStateChanged
		local ControlState = FoundationModule.Enums.ControlState
		ReactTestingLibraryModule.act(function()
			-- upvalues: Callback (copy), ControlState (copy)
			Callback(ControlState.Pressed)
		end)
		ExpectFunction(find(RenderRowsResult, "H")).toBeNil()
		ExpectFunction(find(RenderRowsResult, "T")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Callback (copy), ControlState (copy)
			Callback(ControlState.Default)
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Callback (copy), ControlState (copy)
			Callback(ControlState.Hover)
			Callback(ControlState.Pressed)
		end)
		ExpectFunction(find(RenderRowsResult, "H")).never.toBeNil()
	end)
	ItFunction("SHOULD make no reactive node and grow by the same elements for every added row", function()
		-- upvalues: TypedReactModule (upval), CountNodesModule (upval), renderRows (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local Count = 0
		local Count1 = 0
		local config = { signals = 0, computeds = 0, effects = 0 }
		local CreateElementFunction = TypedReactModule.createElement
		
		local function countedMount(p3): number
			-- upvalues: Count (ref), Count1 (ref), TypedReactModule (copy), CreateElementFunction (copy), CountNodesModule (upval), renderRows (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), config (ref)
			Count = 0
			Count1 = 0
			
			function TypedReactModule.createElement(ContentRowViewModule, ...)
				-- upvalues: Count (upval), Count1 (upval), CreateElementFunction (upval)
				Count += 1
				
				if type(ContentRowViewModule) == "string" then
					Count1 += 1
				end
				return CreateElementFunction(ContentRowViewModule, ...)
			end
			
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: renderRows (upval), p3 (copy), TypedReactModule (upval)
				renderRows(p3, {
					tag = "row gap-medium",
					contentTag = "col fill auto-y",
					trailingTag = "row auto-xy",
					onActivated = function() end,
					leading = {
						L = TypedReactModule.createElement("Frame", { Name = "L" })
					},
					content = {
						C = TypedReactModule.createElement("Frame", { Name = "C" })
					},
					trailing = {
						T = TypedReactModule.createElement("Frame", { Name = "T" })
					}
				})
			end)
			TypedReactModule.createElement = CreateElementFunction
			ReactTestingLibraryModule.cleanup()
			ExpectFunction(CountNodesModuleResult).toEqual({ signals = 0, computeds = 0, effects = 0 })
			config = CountNodesModuleResult
			
			return Count
		end
		
		countedMount(1)
		local CountedMountResult: number = countedMount(1)
		local CountedMountResult1: number = countedMount(3)
		local CountedMountResult2: number = countedMount(6)
		print(`ContentRow createElement per row: {(CountedMountResult1 - CountedMountResult) / 2} (host {Count1})`)
		ExpectFunction(CountedMountResult2 - CountedMountResult1).toBe((CountedMountResult1 - CountedMountResult) / 2 * 3)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiContentRow.lua"].mount, { effects = config.effects })
	end)
end)