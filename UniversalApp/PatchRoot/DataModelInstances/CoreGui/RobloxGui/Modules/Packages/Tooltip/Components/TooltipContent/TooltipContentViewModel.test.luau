local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AwaitThemeFontsLoadedModule = require(Parent.Dev.LayoutCoreDev.awaitThemeFontsLoaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local TooltipContentModule = require(Parent.Tooltip.Components.TooltipContent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = { name = "Classic", colorMode = "Dark" }
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
DescribeFunction("TooltipContentViewModel.contentWidth under Classic", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), config (copy), Callback (copy), InstallTestEnvironmentModule (copy), AwaitThemeFontsLoadedModule (copy), CreateViewModelParentModule (copy), List (copy), TooltipContentModule (copy), GetStoreModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD be the short title's width, under the max width", function()
		-- upvalues: SignalsModule (upval), config (upval), Callback (upval), InstallTestEnvironmentModule (upval), AwaitThemeFontsLoadedModule (upval), CreateViewModelParentModule (upval), List (upval), TooltipContentModule (upval), GetStoreModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback(nil, { getTheme = SignalsModule.createSignal(config) })
		InstallTestEnvironmentModule()
		AwaitThemeFontsLoadedModule(config, CallbackResult2)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local v1 = ViewModelParentModule.createChild(TooltipContentModule.definition, SignalsModule.createComputed(function()
			-- upvalues: SignalsModule (upval)
			return {
				title = "Short",
				text = "",
				mode = "hover",
				onClose = function() end,
				controller = {
					isOpen = SignalsModule.createSignal(false),
					ref = function() end
				}
			}
		end))(false)
		local TokenScaleDelta = 240 * CallbackResult2.getTokenScale(false) - 2 * GetStoreModule().getTokens(false).Size.Size_150
		local ContentWidthResult = v1.contentWidth(false)
		ExpectFunction(ContentWidthResult).toBeGreaterThan(0)
		ExpectFunction(ContentWidthResult).toBeLessThan(TokenScaleDelta)
	end)
end)
DescribeFunction("TooltipContentViewModel.contentWidth on a device with a base scale", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List (copy), TooltipContentModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD cap the box at the 240 scaled by the scale the tokens are built at", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), List (upval), TooltipContentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ device = "Console" })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local ContentWidthResult = ViewModelParentModule.createChild(TooltipContentModule.definition, SignalsModule.createComputed(function()
			-- upvalues: SignalsModule (upval)
			return {
				text = "",
				mode = "hover",
				title = string.rep("a long title ", 30),
				onClose = function() end,
				controller = {
					isOpen = SignalsModule.createSignal(false),
					ref = function() end
				}
			}
		end))(false).contentWidth(false)
		ExpectFunction(ContentWidthResult).toBeLessThanOrEqual(240 * CallbackResult2.getPlatformScale(false))
		
		if CallbackResult2.getTokenScale(false) < CallbackResult2.getPlatformScale(false) then
			ExpectFunction(ContentWidthResult).toBeGreaterThan(240 * CallbackResult2.getTokenScale(false))
		end
	end)
end)