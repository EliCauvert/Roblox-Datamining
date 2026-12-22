local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local SduiTextIconRowModule = require(SduiSharedContent.View.React.Components.SduiTextIconRow)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function mountRows(p1, p2)
	-- upvalues: MeasureMountModule (copy), TypedReactModule (copy), SduiTextIconRowModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local MeasureMountModuleResult = MeasureMountModule(function()
		-- upvalues: p1 (copy), TypedReactModule (upval), SduiTextIconRowModule (upval), p2 (copy), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			Elements[`Row{i}`] = TypedReactModule.createElement(SduiTextIconRowModule, (table.clone(p2 or {})))
		end
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
	end, { SduiTextIconRow = "SduiTextIconRow" })
	MeasureMountModuleResult.stop()
	
	return MeasureMountModuleResult.renders.SduiTextIconRow or 0, MeasureMountModuleResult.nodes
end

local config = {
	text = "text",
	icon = "icons/status/games/rating_small",
	iconWidth = 16,
	gap = 4
}
DescribeFunction("SduiTextIconRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mountRows (copy), config (copy), ExpectFunction (copy), TypedReactModule (copy), FoundationModule (copy), SduiTextIconRowModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD draw the row component once per row, whatever the row count", function()
		-- upvalues: mountRows (upval), config (upval), ExpectFunction (upval)
		mountRows(1, config)
		ExpectFunction((mountRows(1, config))).toBe(1)
		ExpectFunction((mountRows(3, config))).toBe(3)
		ExpectFunction((mountRows(6, config))).toBe(6)
	end)
	ItFunction("SHOULD add no reactive node per row", function()
		-- upvalues: mountRows (upval), config (upval), ExpectFunction (upval)
		mountRows(1, config)
		local _, MountRowsResult2 = mountRows(1, config)
		local _, MountRowsResult2_1 = mountRows(6, config)
		ExpectFunction(MountRowsResult2_1).toEqual(MountRowsResult2)
	end)
	ItFunction("SHOULD make a text with link markers rich text and a pressable row a button", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiTextIconRowModule (upval), ExpectFunction (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiTextIconRowModule, {
			text = "Read {linkStart}terms{linkEnd}",
			onActivated = function() end
		})))
		local SduiTextIconRowTextByTestId = RenderResult.getByTestId("--sdui-text-icon-row-text")
		ExpectFunction(SduiTextIconRowTextByTestId.RichText).toBe(true)
		ExpectFunction(SduiTextIconRowTextByTestId.Text).toBe("Read <u><b>terms</b></u>")
		ExpectFunction(RenderResult.getByTestId("--sdui-text-icon-row-button").ClassName).toBe("TextButton")
	end)
end)