local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local SduiHeroUnitBottomRowModule = require(DiscoverySdui.View.React.Components.SduiHeroUnitBottomRow)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local config = {
	labelText = "Maturity",
	secondaryLabelText = "Secondary",
	testId = "hero-row"
}

local function mountRows(p1)
	-- upvalues: MeasureMountModule (copy), config (copy), TypedReactModule (copy), SduiHeroUnitBottomRowModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local MeasureMountModuleResult = MeasureMountModule(function()
		-- upvalues: p1 (copy), config (upval), TypedReactModule (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			local Copy = table.clone(config)
			Copy.ctaButton = TypedReactModule.createElement("TextButton", { Text = "Play" })
			Elements[`Row{i}`] = TypedReactModule.createElement(SduiHeroUnitBottomRowModule, Copy)
		end
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
	end, { SduiHeroUnitBottomRow = "SduiHeroUnitBottomRow" })
	MeasureMountModuleResult.stop()
	
	return MeasureMountModuleResult.renders.SduiHeroUnitBottomRow or 0, MeasureMountModuleResult.nodes
end

DescribeFunction("SduiHeroUnitBottomRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mountRows (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiHeroUnitBottomRowModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD add no reactive node per row and render once per row, at or under lua-apps' row", function()
		-- upvalues: mountRows (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		mountRows(1)
		local MountRowsResult, MountRowsResult2 = mountRows(1)
		local MountRowsResult1, MountRowsResult2_1 = mountRows(6)
		ExpectFunction(MountRowsResult2_1).toEqual(MountRowsResult2)
		AssertWithinCostModule(ParityCostsModule["discovery-sdui:modules/discovery/server-driven-ui/src/Content/SduiHeroUnitBottomRow.lua"].mount, {
			signals = MountRowsResult2_1.signals,
			computeds = MountRowsResult2_1.computeds,
			effects = MountRowsResult2_1.effects,
			renders = (MountRowsResult1 - MountRowsResult) / 5
		})
	end)
	ItFunction("SHOULD draw the live branch: the CTA in a fit-to-content frame, the items centre-aligned", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiHeroUnitBottomRowModule (upval), ExpectFunction (upval)
		local HeroRowByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiHeroUnitBottomRowModule, {
			labelText = "Maturity",
			secondaryLabelText = "Secondary",
			testId = "hero-row",
			ctaButton = TypedReactModule.createElement("TextButton", { Text = "Play" })
		}))).getByTestId("hero-row")
		ExpectFunction(HeroRowByTestId:FindFirstChildOfClass("UIListLayout").ItemLineAlignment).toBe(Enum.ItemLineAlignment.Center)
		local CTAButtonContainer = HeroRowByTestId:FindFirstChild("CTAButtonContainer")
		ExpectFunction(CTAButtonContainer.ClassName).toBe("Frame")
		ExpectFunction(CTAButtonContainer.AutomaticSize).toBe(Enum.AutomaticSize.XY)
		ExpectFunction(CTAButtonContainer:FindFirstChild("ButtonContent")).never.toBeNil()
	end)
end)