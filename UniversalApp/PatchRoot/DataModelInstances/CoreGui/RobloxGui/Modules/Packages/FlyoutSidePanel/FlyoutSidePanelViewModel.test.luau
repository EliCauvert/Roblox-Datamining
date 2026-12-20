local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local config = { FFlagDebugEnableDebugSettings = false }
JestGlobalsModule.jest.mock(FlyoutSidePanel.FlyoutSidePanelFlags, function()
	-- upvalues: config (copy)
	return config
end)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local HoldUntilTestEndModule = require(Parent.Dev.HostDev.holdUntilTestEnd)
local FlyoutSidePanelViewModelModule = require(script.Parent.FlyoutSidePanelViewModel)
local NavigationStructureOfModule = require(Parent.AppShell.navigationStructureOf)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(AfterEachFunction)
local Callback = HoldUntilTestEndModule(AfterEachFunction)

local function registerStructure(p1, p2)
	-- upvalues: NavigationStructureOfModule (copy), Callback (copy)
	NavigationStructureOfModule.register(p1, Callback({
		canOpen = function(p3): boolean
			-- upvalues: p2 (copy)
			return p3 == p2
		end
	}))
end

DescribeFunction("FlyoutSidePanel ViewModel", function()
	-- upvalues: AfterEachFunction (copy), config (copy), ItFunction (copy), registerStructure (copy), Callback1 (copy), ExpectFunction (copy), FlyoutSidePanelViewModelModule (copy)
	AfterEachFunction(function()
		-- upvalues: config (upval)
		config.FFlagDebugEnableDebugSettings = false
	end)
	ItFunction("SHOULD show the Debug item WHEN its flag is on and the app can open the DebugSettings page", function()
		-- upvalues: config (upval), registerStructure (upval), Callback1 (upval), ExpectFunction (upval), FlyoutSidePanelViewModelModule (upval)
		config.FFlagDebugEnableDebugSettings = true
		registerStructure(Callback1({}), "DebugSettings")
		ExpectFunction(FlyoutSidePanelViewModelModule({}).isDebugShown(false)).toBe(true)
	end)
	ItFunction("SHOULD hide the Debug item WHEN its flag is on and the app cannot open the DebugSettings page", function()
		-- upvalues: config (upval), registerStructure (upval), Callback1 (upval), ExpectFunction (upval), FlyoutSidePanelViewModelModule (upval)
		config.FFlagDebugEnableDebugSettings = true
		registerStructure(Callback1({}), "Charts")
		ExpectFunction(FlyoutSidePanelViewModelModule({}).isDebugShown(false)).toBe(false)
	end)
	ItFunction("SHOULD hide the Debug item WHEN its flag is on and the app has no navigation structure", function()
		-- upvalues: config (upval), Callback1 (upval), ExpectFunction (upval), FlyoutSidePanelViewModelModule (upval)
		config.FFlagDebugEnableDebugSettings = true
		Callback1({})
		ExpectFunction(FlyoutSidePanelViewModelModule({}).isDebugShown(false)).toBe(false)
	end)
	ItFunction("SHOULD hide the Debug item WHEN its flag is off", function()
		-- upvalues: registerStructure (upval), Callback1 (upval), ExpectFunction (upval), FlyoutSidePanelViewModelModule (upval)
		registerStructure(Callback1({}), "DebugSettings")
		ExpectFunction(FlyoutSidePanelViewModelModule({}).isDebugShown(false)).toBe(false)
	end)
	ItFunction("SHOULD open the DebugSettings page on a press", function()
		-- upvalues: config (upval), Callback1 (upval), registerStructure (upval), FlyoutSidePanelViewModelModule (upval), ExpectFunction (upval)
		config.FFlagDebugEnableDebugSettings = true
		local CallbackResult = Callback1({})
		registerStructure(CallbackResult, "DebugSettings")
		FlyoutSidePanelViewModelModule({}).onDebugActivated()
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({ { method = "navigate", route = "DebugSettings" } })
	end)
end)