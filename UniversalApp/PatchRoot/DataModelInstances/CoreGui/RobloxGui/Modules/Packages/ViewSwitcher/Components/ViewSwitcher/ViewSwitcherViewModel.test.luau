local Parent = script.Parent.Parent.Parent.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local ViewSwitcherModule = require(Parent.ViewSwitcher.Components.ViewSwitcher)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
DescribeFunction("ViewSwitcherViewModel fillBehavior", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateTestDisplayStoreModule (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy), SignalsModule (copy), CreateViewModelParentModule (copy), ViewSwitcherModule (copy)
	ItFunction("compares the row width to compactMaxWidth in design-space pixels at a non-1 scale", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ViewSwitcherModule (upval)
		local DisplayStore = Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		}).getDisplayStore()
		DisplayStore.setTokenScale(2)
		local PlatformScale: number = DisplayStore.getPlatformScale(false)
		
		if TokenScaleAtPreferenceModule(2) == 2 then
			ExpectFunction(PlatformScale).never.toBe(1)
		end
		local Signal, Signal2 = SignalsModule.createSignal(600 * PlatformScale)
		local Child = CreateViewModelParentModule({}).createChild(ViewSwitcherModule.definition, (SignalsModule.createSignal({
			activeId = "Home",
			subtabs = {},
			onActivated = function() end,
			width = Signal
		})))
		ExpectFunction(Child(false).fillBehavior(false)).toBe("Fill")
		Signal2(600 * PlatformScale + 1)
		ExpectFunction(Child(false).fillBehavior(false)).toBe("Fit")
	end)
end)