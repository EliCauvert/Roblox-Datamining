local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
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

local function _(p1)
	-- upvalues: TypedReactModule (copy), CountNodesModule (copy), config (copy), SduiHeroUnitBottomRowModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local v1 = 0
	local CreateElement = TypedReactModule.createElement
	
	function TypedReactModule.createElement(SduiHeroUnitBottomRowModule, ...)
		-- upvalues: v1 (ref), CreateElement (copy)
		if type(SduiHeroUnitBottomRowModule) ~= "string" then
			v1 += 1
		end
		return CreateElement(SduiHeroUnitBottomRowModule, ...)
	end
	
	TypedReactModule.createElement = CreateElement
	
	return v1, (CountNodesModule(function()
		-- upvalues: p1 (copy), config (upval), CreateElement (copy), TypedReactModule (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			local Copy = table.clone(config)
			Copy.ctaButton = CreateElement("TextButton", { Text = "Play" })
			Elements[`Row{i}`] = TypedReactModule.createElement(SduiHeroUnitBottomRowModule, Copy)
		end
		ReactTestingLibraryModule.render(CreateElement(FoundationModule.FoundationProvider, nil, CreateElement("Frame", nil, Elements)))
	end))
end

DescribeFunction("SduiHeroUnitBottomRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), TypedReactModule (copy), CountNodesModule (copy), config (copy), SduiHeroUnitBottomRowModule (copy), FoundationModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD add no reactive node per row and render once per row, at or under lua-apps' row", function()
		-- upvalues: TypedReactModule (upval), CountNodesModule (upval), config (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local v2 = 0
		local CreateElement = TypedReactModule.createElement
		
		function TypedReactModule.createElement(SduiHeroUnitBottomRowModule, ...)
			-- upvalues: v2 (ref), CreateElement (copy)
			if type(SduiHeroUnitBottomRowModule) ~= "string" then
				v2 += 1
			end
			return CreateElement(SduiHeroUnitBottomRowModule, ...)
		end
		
		local v3 = 1
		local _ = CountNodesModule(function()
			-- upvalues: v3 (copy), config (upval), CreateElement (copy), TypedReactModule (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v3 do
				local Copy = table.clone(config)
				Copy.ctaButton = CreateElement("TextButton", { Text = "Play" })
				Elements[`Row{i}`] = TypedReactModule.createElement(SduiHeroUnitBottomRowModule, Copy)
			end
			ReactTestingLibraryModule.render(CreateElement(FoundationModule.FoundationProvider, nil, CreateElement("Frame", nil, Elements)))
		end)
		TypedReactModule.createElement = CreateElement
		local v4 = 0
		local CreateElement1 = TypedReactModule.createElement
		
		function TypedReactModule.createElement(SduiHeroUnitBottomRowModule, ...)
			-- upvalues: v4 (ref), CreateElement1 (copy)
			if type(SduiHeroUnitBottomRowModule) ~= "string" then
				v4 += 1
			end
			return CreateElement1(SduiHeroUnitBottomRowModule, ...)
		end
		
		local v5 = 1
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v5 (copy), config (upval), CreateElement1 (copy), TypedReactModule (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v5 do
				local Copy = table.clone(config)
				Copy.ctaButton = CreateElement1("TextButton", { Text = "Play" })
				Elements[`Row{i}`] = TypedReactModule.createElement(SduiHeroUnitBottomRowModule, Copy)
			end
			ReactTestingLibraryModule.render(CreateElement1(FoundationModule.FoundationProvider, nil, CreateElement1("Frame", nil, Elements)))
		end)
		TypedReactModule.createElement = CreateElement1
		local v6: number = v4
		local v7 = 0
		local CreateElementFunction = TypedReactModule.createElement
		
		function TypedReactModule.createElement(SduiHeroUnitBottomRowModule, ...)
			-- upvalues: v7 (ref), CreateElementFunction (copy)
			if type(SduiHeroUnitBottomRowModule) ~= "string" then
				v7 += 1
			end
			return CreateElementFunction(SduiHeroUnitBottomRowModule, ...)
		end
		
		local v8 = 6
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: v8 (copy), config (upval), CreateElementFunction (copy), TypedReactModule (upval), SduiHeroUnitBottomRowModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v8 do
				local Copy = table.clone(config)
				Copy.ctaButton = CreateElementFunction("TextButton", { Text = "Play" })
				Elements[`Row{i}`] = TypedReactModule.createElement(SduiHeroUnitBottomRowModule, Copy)
			end
			ReactTestingLibraryModule.render(CreateElementFunction(FoundationModule.FoundationProvider, nil, CreateElementFunction("Frame", nil, Elements)))
		end)
		TypedReactModule.createElement = CreateElementFunction
		local v9: number = v7
		ExpectFunction(CountNodesModuleResult1).toEqual(CountNodesModuleResult)
		AssertWithinCostModule(ParityCostsModule["discovery-sdui:modules/discovery/server-driven-ui/src/Content/SduiHeroUnitBottomRow.lua"].mount, {
			signals = CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult1.effects,
			renders = (v9 - v6) / 5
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