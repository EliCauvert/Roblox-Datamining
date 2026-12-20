local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ContentRatingLabelViewModule = require(Components.ContentRatingLabel.View.React.ContentRatingLabelView)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function Badge()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, { Text = "badge" })
end

local function render(List)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ContentRatingLabelViewModule (copy)
	local config = { mode = "legacy", width = 450 }
	
	for i, value in List do
		config[i] = value
	end
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(ContentRatingLabelViewModule, config)
	}))
end

DescribeFunction("ContentRatingLabel View", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), TypedReactModule (copy), Badge (copy), Callback (copy)
	ItFunction("SHOULD show the display text in the legacy label, not the IARC title or description", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local IARCTitle = render({
			mode = "legacy",
			displayText = "Rated Teen",
			title = "IARC title",
			description = "Violence"
		})
		ExpectFunction(IARCTitle.getByText("Rated Teen")).never.toBeNil()
		ExpectFunction(IARCTitle.queryByText("IARC title")).toBeNil()
		ExpectFunction(IARCTitle.queryByText("Violence")).toBeNil()
	end)
	ItFunction("SHOULD show the title over the description in the IARC label, not the display text", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local Ages13 = render({
			mode = "iarc",
			title = "Ages 13+",
			description = "Violence, Blood, Chat",
			displayText = "Rated Teen"
		})
		ExpectFunction(Ages13.getByText("Ages 13+")).never.toBeNil()
		ExpectFunction(Ages13.getByText("Violence, Blood, Chat")).never.toBeNil()
		ExpectFunction(Ages13.queryByText("Rated Teen")).toBeNil()
	end)
	ItFunction("SHOULD show the title alone when there is no description", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render({ mode = "iarc", title = "Ages 13+" }).getByText("Ages 13+")).never.toBeNil()
	end)
	ItFunction("SHOULD draw nothing in the none mode", function()
		-- upvalues: render (upval), TypedReactModule (upval), Badge (upval), ExpectFunction (upval)
		local RenderResult = render({
			mode = "none",
			displayText = "Rated Teen",
			testId = "label",
			iconComponent = TypedReactModule.createElement(Badge)
		})
		ExpectFunction(RenderResult.queryByText("Rated Teen")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("label")).toBeNil()
		ExpectFunction(RenderResult.queryByText("badge")).toBeNil()
	end)
	ItFunction("SHOULD draw the icon and call onActivated when pressed", function()
		-- upvalues: render (upval), TypedReactModule (upval), Badge (upval), ExpectFunction (upval), Callback (upval)
		local Count = 0
		local Ages13 = render({
			mode = "iarc",
			title = "Ages 13+",
			testId = "label",
			iconComponent = TypedReactModule.createElement(Badge),
			onActivated = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		ExpectFunction(Ages13.getByText("badge")).never.toBeNil()
		Callback(Ages13.getByTestId("label"))
		ExpectFunction(Count).toBe(1)
	end)
end)

local function _(p1)
	-- upvalues: CountNodesModule (copy), TypedReactModule (copy), ContentRatingLabelViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	return (CountNodesModule(function()
		-- upvalues: p1 (copy), TypedReactModule (upval), ContentRatingLabelViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			Elements[`Label{i}`] = TypedReactModule.createElement(ContentRatingLabelViewModule, {
				mode = "iarc",
				title = "Ages 13+",
				width = 450,
				descriptors = { "Violence" }
			})
		end
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
	end))
end

DescribeFunction("ContentRatingLabel cost per label", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), TypedReactModule (copy), ContentRatingLabelViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD add no reactive node per label, at or under lua-apps' label", function()
		-- upvalues: CountNodesModule (upval), TypedReactModule (upval), ContentRatingLabelViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local v1 = 1
		local _ = CountNodesModule(function()
			-- upvalues: v1 (copy), TypedReactModule (upval), ContentRatingLabelViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v1 do
				Elements[`Label{i}`] = TypedReactModule.createElement(ContentRatingLabelViewModule, {
					mode = "iarc",
					title = "Ages 13+",
					width = 450,
					descriptors = { "Violence" }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		local v2 = 1
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v2 (copy), TypedReactModule (upval), ContentRatingLabelViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v2 do
				Elements[`Label{i}`] = TypedReactModule.createElement(ContentRatingLabelViewModule, {
					mode = "iarc",
					title = "Ages 13+",
					width = 450,
					descriptors = { "Violence" }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		local v3 = 6
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: v3 (copy), TypedReactModule (upval), ContentRatingLabelViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v3 do
				Elements[`Label{i}`] = TypedReactModule.createElement(ContentRatingLabelViewModule, {
					mode = "iarc",
					title = "Ages 13+",
					width = 450,
					descriptors = { "Violence" }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		ExpectFunction(CountNodesModuleResult1).toEqual(CountNodesModuleResult)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiContentRatingLabel.lua"].mount, {
			signals = CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult1.effects
		})
	end)
end)