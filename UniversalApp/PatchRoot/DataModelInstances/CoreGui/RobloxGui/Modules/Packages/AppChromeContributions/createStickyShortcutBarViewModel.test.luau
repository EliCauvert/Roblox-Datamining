local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SignalsModule = require(Parent.Signals)
local CreateFocusManagerModule = require(Parent.AppFocus.createFocusManager)
local GetButtonHoldStoreFunction = require(Parent.AppFocus.createButtonHoldStore).getButtonHoldStore
local CreateStickyShortcutBarViewModelModule = require(script.Parent.createStickyShortcutBarViewModel)
local DefaultEventMapModule = require(Parent.AppFocus.defaultEventMap)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function setup()
	-- upvalues: Callback (copy), DefaultEventMapModule (copy), SignalsModule (copy), Jest (copy), CreateFocusManagerModule (copy), v1 (copy), CreateStickyShortcutBarViewModelModule (copy)
	Callback()
	local Copy = table.clone(DefaultEventMapModule)
	Copy[Enum.KeyCode.ButtonA] = "HoldToPlay"
	local Signal, Signal2 = SignalsModule.createSignal(Copy)
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({ getActiveEventMap = Signal })
	
	return CreateStickyShortcutBarViewModelModule(), v1.install(), Signal2
end

local function describeItem(Back): string
	local List = {}
	
	for _, keyCode in Back.keyCodes do
		table.insert(List, keyCode.Name)
	end
	return `{Back.event}: {table.concat(List, "+")}`
end

local function describeItems(p1)
	-- upvalues: describeItem (copy)
	local ItemsResult = p1.items(false)
	local List = {}
	
	for _, value in ItemsResult.right do
		table.insert(List, (describeItem(value)))
	end
	return if ItemsResult.back then describeItem(ItemsResult.back) else nil, List
end

ItFunction("lists each live event's keyboard keys under keyboard input and the gamepad keys under Directional input", function()
	-- upvalues: setup (copy), describeItems (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup()
	SetupResult2.setPreferredInput("Pointer")
	local DescribeItemsResult, DescribeItemsResult2 = describeItems(SetupResult)
	ExpectFunction(DescribeItemsResult).toBe("NavigateBack: Escape")
	ExpectFunction(DescribeItemsResult2).toEqual({
		"Search: Slash",
		"ScrollUp: LeftBracket+PageUp",
		"ScrollDown: RightBracket+PageDown"
	})
	SetupResult2.setPreferredInput("Directional")
	local DescribeItemsResult1, DescribeItemsResult2_1 = describeItems(SetupResult)
	ExpectFunction(DescribeItemsResult1).toBe("NavigateBack: ButtonB")
	ExpectFunction(DescribeItemsResult2_1).toEqual({ "Search: ButtonY", "HoldToPlay: ButtonA" })
	SetupResult2.setIsTvRemote(true)
	local DescribeItemsResult3, DescribeItemsResult2_2 = describeItems(SetupResult)
	ExpectFunction(DescribeItemsResult3).toBe(nil)
	ExpectFunction(DescribeItemsResult2_2).toEqual({})
	SetupResult2.setPreferredInput("Pointer")
	ExpectFunction((describeItems(SetupResult))).toBe("NavigateBack: Escape")
	SetupResult2.setIsTvRemote(false)
	SetupResult2.setPreferredInput("Directional")
	SetupResult3({
		[Enum.KeyCode.Slash] = "Search",
		[Enum.KeyCode.ButtonY] = "Search"
	})
	ExpectFunction((describeItems(SetupResult))).toBe(nil)
	SetupResult2.setPreferredInput("Pointer")
	ExpectFunction((describeItems(SetupResult))).toBe(nil)
end)
ItFunction("gives a hold event one progress getter that follows the store's hold and runs nothing else on it", function()
	-- upvalues: setup (copy), GetButtonHoldStoreFunction (copy), SignalsModule (copy), ExpectFunction (copy)
	local SetupResult = setup()
	local ButtonHoldStore = GetButtonHoldStoreFunction()
	local Count = 0
	local Effect: () -> () = SignalsModule.createEffect(function(p2)
		-- upvalues: SetupResult (copy), Count (ref)
		SetupResult.items(p2)
		Count += 1
	end)
	ExpectFunction(SetupResult.holdProgress("Search")).toBe(nil)
	local HoldToPlay = SetupResult.holdProgress("HoldToPlay")
	ExpectFunction(HoldToPlay(false)).toBe(0)
	ExpectFunction(SetupResult.holdProgress("HoldToPlay")).toBe(HoldToPlay)
	local Count1: number = Count
	ButtonHoldStore.start("HoldToPlay", 1)
	ExpectFunction(ButtonHoldStore.getHolds(false).HoldToPlay).never.toBe(nil)
	ExpectFunction(HoldToPlay(false)).toBe(0)
	ButtonHoldStore.stop("HoldToPlay")
	ExpectFunction(Count).toBe(Count1)
	Effect()
end)