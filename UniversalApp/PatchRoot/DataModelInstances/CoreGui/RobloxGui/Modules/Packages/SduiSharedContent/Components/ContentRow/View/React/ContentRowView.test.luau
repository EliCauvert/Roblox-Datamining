local Components = script:FindFirstAncestor("Components")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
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
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ContentRowViewModule = require(Components.ContentRow.View.React.ContentRowView)
local FireEvent = ReactTestingLibraryModule.fireEvent
local Callback1 = nil
AfterEachFunction(function()
	-- upvalues: Callback1 (ref), ReactTestingLibraryModule (copy)
	if Callback1 ~= nil then
		Callback1()
		Callback1 = nil
	end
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
	-- upvalues: ItFunction (copy), renderRows (copy), TypedReactModule (copy), ExpectFunction (copy), find (copy), ReactTestingLibraryModule (copy), FireEvent (copy), WaitForLayoutModule (copy), Callback1 (ref), MeasureMountModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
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
		-- upvalues: renderRows (upval), TypedReactModule (upval), WaitForLayoutModule (upval), Callback1 (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), find (upval), FireEvent (upval)
		local RenderRowsResult = renderRows(1, {
			content = {
				C = TypedReactModule.createElement("Frame", { Name = "C" })
			},
			trailing = {
				T = TypedReactModule.createElement("Frame", { Name = "T" })
			},
			trailingHover = {
				H = TypedReactModule.createElement("Frame", { Name = "H" })
			},
			onActivated = function() end
		})
		local Parent = RenderRowsResult.container:FindFirstChild("ContentColumn", true).Parent
		WaitForLayoutModule(RenderRowsResult.container)
		local NewX = Parent.AbsolutePosition.X + Parent.AbsoluteSize.X / 2
		local NewY = Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y / 2
		local VirtualInputManager = game:GetService("VirtualInputManager")
		
		Callback1 = function()
			-- upvalues: VirtualInputManager (copy), NewX (copy), NewY (copy)
			VirtualInputManager:SendTouchEvent(1, 2, NewX, NewY)
			VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 0, false, nil, 1)
			VirtualInputManager:WaitForInputEventsProcessed()
		end
		
		ReactTestingLibraryModule.act(function()
			-- upvalues: VirtualInputManager (copy), NewX (copy), NewY (copy)
			VirtualInputManager:SendTouchEvent(1, 0, NewX, NewY)
			VirtualInputManager:WaitForInputEventsProcessed()
		end)
		ExpectFunction(Parent.GuiState).toBe(Enum.GuiState.Press)
		ExpectFunction(find(RenderRowsResult, "H")).toBeNil()
		ExpectFunction(find(RenderRowsResult, "T")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: VirtualInputManager (copy), NewX (copy), NewY (copy)
			VirtualInputManager:SendTouchEvent(1, 2, NewX, NewY)
			VirtualInputManager:WaitForInputEventsProcessed()
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: FireEvent (upval), Parent (copy), VirtualInputManager (copy), NewX (copy), NewY (copy)
			FireEvent.mouseEnter(Parent)
			VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 0, true, nil, 1)
			VirtualInputManager:WaitForInputEventsProcessed()
		end)
		ExpectFunction(Parent.GuiState).toBe(Enum.GuiState.Press)
		ExpectFunction(find(RenderRowsResult, "H")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: VirtualInputManager (copy), NewX (copy), NewY (copy)
			VirtualInputManager:SendMouseButtonEvent(NewX, NewY, 0, false, nil, 1)
			VirtualInputManager:WaitForInputEventsProcessed()
		end)
		Callback1 = nil
	end)
	ItFunction("SHOULD make no reactive node and draw the row once for every added row", function()
		-- upvalues: MeasureMountModule (upval), renderRows (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local Nodes = { signals = 0, computeds = 0, effects = 0 }
		
		local function mountDrawn(p3)
			-- upvalues: MeasureMountModule (upval), renderRows (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Nodes (ref)
			local MeasureMountModuleResult = MeasureMountModule(function()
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
			MeasureMountModuleResult.stop()
			ReactTestingLibraryModule.cleanup()
			ExpectFunction(MeasureMountModuleResult.nodes).toEqual({ signals = 0, computeds = 0, effects = 0 })
			Nodes = MeasureMountModuleResult.nodes
			
			return MeasureMountModuleResult.renders.ContentRowView or 0
		end
		
		mountDrawn(1)
		ExpectFunction((mountDrawn(1))).toBe(1)
		ExpectFunction((mountDrawn(3))).toBe(3)
		ExpectFunction((mountDrawn(6))).toBe(6)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiContentRow.lua"].mount, { effects = Nodes.effects })
	end)
end)