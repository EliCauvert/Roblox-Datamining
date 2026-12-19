local Parent = script:FindFirstAncestor("AppSdui").Parent
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function textItem(Text)
	return {
		componentType = "Text",
		props = { text = Text },
		analyticsContext = {}
	}
end

local function circleIcon()
	return {
		componentType = "CircleIcon",
		props = { iconName = "home" },
		analyticsContext = {}
	}
end

local function renderConfig(Config)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), Parent (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	require(Parent.AppSdui.View.React.registerAppSdui)()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement(SduiNodeModule, {
			node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
				debugName = "bar",
				config = Config,
				sduiContext = {
					appPage = "Home",
					dependencies = {
						logger = { reportError = function() end }
					}
				}
			})))(false)
		})
	})), ViewModelParentModule2
end

local function barConfig(Data, Footer)
	-- upvalues: SignalsModule (copy)
	return {
		componentType = "ActionBar",
		hasBindings = true,
		props = {},
		propSignals = { items = SignalsModule.createSignal({ data = Data }) },
		nestedComponentConfigs = if Footer == nil then nil else { footer = Footer },
		analyticsContext = {}
	}
end

local function _(p1, Footer)
	-- upvalues: renderConfig (copy), barConfig (copy)
	return renderConfig((barConfig(p1, Footer)))
end

ItFunction("SHOULD draw each item as a child node with its list position as its layout order", function()
	-- upvalues: textItem (copy), renderConfig (copy), barConfig (copy), ExpectFunction (copy)
	local RenderConfigResult, RenderConfigResult2 = renderConfig((barConfig({ textItem("First"), (textItem("Second")) }, nil)))
	local FirstByText = RenderConfigResult.getByText("First")
	local SecondByText = RenderConfigResult.getByText("Second")
	ExpectFunction(FirstByText.LayoutOrder).toBe(1)
	ExpectFunction(SecondByText.LayoutOrder).toBe(2)
	ExpectFunction(FirstByText.Parent).toBe(SecondByText.Parent)
	RenderConfigResult2()
end)
ItFunction("SHOULD redraw the items when the server's item list changes", function()
	-- upvalues: SignalsModule (copy), textItem (copy), barConfig (copy), renderConfig (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({ data = { (textItem("First")) } })
	local BarConfigResult = barConfig({})
	BarConfigResult.propSignals = { items = Signal }
	local RenderConfigResult, RenderConfigResult2 = renderConfig(BarConfigResult)
	ExpectFunction(RenderConfigResult.queryByText("First")).never.toBeNil()
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy), textItem (upval)
		Signal2({ data = { (textItem("Second")) } })
	end)
	ExpectFunction(RenderConfigResult.queryByText("First")).toBeNil()
	ExpectFunction(RenderConfigResult.queryByText("Second")).never.toBeNil()
	RenderConfigResult2()
end)
ItFunction("SHOULD draw nothing for a bar without items", function()
	-- upvalues: renderConfig (copy), barConfig (copy), ExpectFunction (copy)
	local RenderConfigResult, RenderConfigResult2 = renderConfig((barConfig({}, nil)))
	ExpectFunction(#RenderConfigResult.queryAllByText(".*")).toBe(0)
	RenderConfigResult2()
end)
ItFunction("SHOULD draw the footer below the row of items, as a sibling of the row", function()
	-- upvalues: textItem (copy), renderConfig (copy), barConfig (copy), ExpectFunction (copy)
	local RenderConfigResult, RenderConfigResult2 = renderConfig((barConfig({ (textItem("First")) }, (textItem("Footer")))))
	local Parent = RenderConfigResult.getByText("First").Parent
	local FooterByText = RenderConfigResult.getByText("Footer")
	ExpectFunction(FooterByText.Parent).toBe(Parent.Parent)
	ExpectFunction(Parent.LayoutOrder).toBeLessThan(FooterByText.LayoutOrder)
	RenderConfigResult2()
end)
ItFunction("SHOULD add the reactive nodes the parity row states over a plain node, no more", function()
	-- upvalues: CountNodesModule (copy), renderConfig (copy), ReactTestingLibraryModule (copy), circleIcon (copy), barConfig (copy), ParityCostsModule (copy), ExpectFunction (copy)
	local function _(p1)
		-- upvalues: CountNodesModule (upval), renderConfig (upval), ReactTestingLibraryModule (upval)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: renderConfig (upval), p1 (copy)
			local _, RenderConfigResult2 = renderConfig(p1)
			RenderConfigResult2()
		end)
		ReactTestingLibraryModule.cleanup()
		
		return CountNodesModuleResult
	end
	
	local CircleIconResult = circleIcon()
	local _ = CountNodesModule(function()
		-- upvalues: renderConfig (upval), CircleIconResult (copy)
		local _, RenderConfigResult2 = renderConfig(CircleIconResult)
		RenderConfigResult2()
	end)
	ReactTestingLibraryModule.cleanup()
	local CircleIconResult1 = circleIcon()
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: renderConfig (upval), CircleIconResult1 (copy)
		local _, RenderConfigResult2 = renderConfig(CircleIconResult1)
		RenderConfigResult2()
	end)
	ReactTestingLibraryModule.cleanup()
	local BarConfigResult = barConfig({})
	local CountNodesModuleResult1 = CountNodesModule(function()
		-- upvalues: renderConfig (upval), BarConfigResult (copy)
		local _, RenderConfigResult2 = renderConfig(BarConfigResult)
		RenderConfigResult2()
	end)
	ReactTestingLibraryModule.cleanup()
	local Ours = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiActionBar.lua"].mount.ours
	ExpectFunction({
		signals = CountNodesModuleResult1.signals - CountNodesModuleResult.signals,
		computeds = CountNodesModuleResult1.computeds - CountNodesModuleResult.computeds,
		effects = CountNodesModuleResult1.effects - CountNodesModuleResult.effects
	}).toEqual({
		signals = Ours.signals,
		computeds = Ours.computeds,
		effects = Ours.effects
	})
end)