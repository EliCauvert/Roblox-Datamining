local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuildAnalyticsContextForClientBindingModule = require(Parent.SduiBuilder.buildAnalyticsContextForClientBinding)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local SignalsModule = require(Parent.Signals)
local SduiComponentRegistrationsModule = require(AppSdui.Generated.SduiComponentRegistrations)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function install()
	-- upvalues: Callback (copy), GetInputStoreModule (copy), InstallTestEnvironmentModule (copy), SduiComponentRegistrationsModule (copy), GetSduiNodeDefinitionsModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	GetInputStoreModule()
	InstallTestEnvironmentModule()
	SduiComponentRegistrationsModule()
	GetSduiNodeDefinitionsModule().register("FeedChild", function()
		return {}
	end)
end

local function inputsOf(Config)
	return {
		debugName = "root",
		config = Config,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
	}
end

local function child()
	return {
		componentType = "FeedChild",
		props = {},
		analyticsContext = {}
	}
end

local function overviewConfig(Props, AnalyticsContext)
	-- upvalues: SignalsModule (copy), child (copy)
	return {
		componentType = "AiOverview",
		hasBindings = true,
		props = Props,
		propSignals = {
			content = SignalsModule.createSignal({ data = { child(), (child()) } }),
			footer = SignalsModule.createSignal({ data = { (child()) } })
		},
		nestedComponentConfigListPropSignalNames = { content = true, footer = true },
		analyticsContext = AnalyticsContext
	}
end

ItFunction("SHOULD give every content and footer child the node's index and startRow", function()
	-- upvalues: install (copy), SignalsModule (copy), inputsOf (copy), overviewConfig (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), ExpectFunction (copy)
	install()
	local Signal = SignalsModule.createSignal((inputsOf((overviewConfig({ index = 2, startRow = 5 }, {})))))
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local v1 = ChildNodeFunction(ViewModelParentModule, Signal)(false)
	local Content = v1.lists("content", false)
	
	for _, value in { Content[1], Content[2], v1.lists("footer", false)[1] } do
		ExpectFunction(value.viewModel.props(false).index).toBe(2)
		ExpectFunction(value.viewModel.props(false).startRow).toBe(5)
	end
	ViewModelParentModule2()
end)
ItFunction("SHOULD default the children's startRow to the node's index when the server sent none", function()
	-- upvalues: install (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), inputsOf (copy), overviewConfig (copy), ExpectFunction (copy)
	install()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((overviewConfig({ index = 4 }, {})))))))(false).lists("content", false)[1].viewModel.props(false).startRow).toBe(4)
	ViewModelParentModule2()
end)
ItFunction("SHOULD give children index and startRow when content arrives after the node is made", function()
	-- upvalues: install (copy), CreateViewModelParentModule (copy), overviewConfig (copy), SignalsModule (copy), ChildNodeFunction (copy), inputsOf (copy), child (copy), ExpectFunction (copy)
	install()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local OverviewConfigResult = overviewConfig({ index = 3, startRow = 7 }, {})
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	OverviewConfigResult.propSignals.content = Signal
	OverviewConfigResult.propSignals.footer = Signal1
	local v2 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(OverviewConfigResult)))))(false)
	Signal2({ data = { (child()) } })
	Signal2_1({ data = { (child()) } })
	
	for _, value in { "content", "footer" } do
		local ListsResult = v2.lists(value, false)
		ExpectFunction(ListsResult[1].viewModel.props(false).index).toBe(3)
		ExpectFunction(ListsResult[1].viewModel.props(false).startRow).toBe(7)
	end
	ViewModelParentModule2()
end)
ItFunction("SHOULD keep the node's analytics context, so a context built under it reads its fields", function()
	-- upvalues: install (copy), BuildAnalyticsContextForClientBindingModule (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), inputsOf (copy), overviewConfig (copy), ExpectFunction (copy)
	install()
	local config = { appPage = "Home", debugName = "test" }
	local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({ searchQuery = "cats" }, nil, nil, config)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((overviewConfig({ index = 1 }, AnalyticsContextForClientBindingModule)))))))(false).props(false).analyticsContext).toBe(AnalyticsContextForClientBindingModule)
	ExpectFunction(BuildAnalyticsContextForClientBindingModule({ action = "x" }, nil, AnalyticsContextForClientBindingModule, config).ancestorAnalyticsData.searchQuery).toBe("cats")
	ViewModelParentModule2()
end)