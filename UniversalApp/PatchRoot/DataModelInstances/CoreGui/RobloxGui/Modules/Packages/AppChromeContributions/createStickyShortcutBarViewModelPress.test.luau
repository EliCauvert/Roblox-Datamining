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
local CreateStickyShortcutBarViewModelModule = require(script.Parent.createStickyShortcutBarViewModel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
ItFunction("dispatches a pressed item's event to the selection as its first key, a hold as its start", function()
	-- upvalues: Callback (copy), Jest (copy), CreateFocusManagerModule (copy), SignalsModule (copy), v1 (copy), CreateStickyShortcutBarViewModelModule (copy), ExpectFunction (copy)
	Callback()
	local config = { selection = nil, dispatched = {} }
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({
		getActiveEventMap = SignalsModule.createSignal({}),
		getSelection = function(_)
			-- upvalues: config (copy)
			return config.selection
		end,
		service = {
			dispatchSyntheticEvent = function(_, Event, Target, Data): boolean
				-- upvalues: config (copy)
				table.insert(config.dispatched, { event = Event, target = Target, data = Data })
				
				return true
			end
		}
	})
	v1.install()
	local StickyShortcutBarViewModelModule = CreateStickyShortcutBarViewModelModule()
	local config1 = {
		event = "Search",
		labelKey = "Search",
		keyCodes = { Enum.KeyCode.Slash }
	}
	StickyShortcutBarViewModelModule.press(config1)
	ExpectFunction(#config.dispatched).toBe(0)
	local Frame = Instance.new("Frame")
	config.selection = Frame
	StickyShortcutBarViewModelModule.press(config1)
	StickyShortcutBarViewModelModule.press({
		event = "HoldToPlay",
		labelKey = "Play",
		keyCodes = { Enum.KeyCode.ButtonA }
	})
	ExpectFunction(config.dispatched).toEqual({
		{
			event = "Search",
			target = Frame,
			data = {
				immediateDispatch = true,
				UserInputState = Enum.UserInputState.End,
				KeyCode = Enum.KeyCode.Slash,
				UserInputType = Enum.UserInputType.None
			}
		},
		{
			event = "HoldToPlay",
			target = Frame,
			data = {
				immediateDispatch = true,
				UserInputState = Enum.UserInputState.Begin,
				KeyCode = Enum.KeyCode.ButtonA,
				UserInputType = Enum.UserInputType.None
			}
		}
	})
	Frame:Destroy()
end)