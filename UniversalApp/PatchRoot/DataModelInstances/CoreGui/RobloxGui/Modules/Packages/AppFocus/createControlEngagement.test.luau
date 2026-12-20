local Parent = script:FindFirstAncestor("AppFocus").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateFakeUserInputServiceModule = require(Parent.Dev.AdaptivityDev.createFakeUserInputService)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateControlEngagementModule = require(script.Parent.createControlEngagement)
local CreateFocusManagerModule = require(script.Parent.createFocusManager)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local GetServiceFunction = game.GetService
local Folder = Instance.new("Folder")
local PlayerGui = Instance.new("Folder")
PlayerGui.Name = "PlayerGui"
PlayerGui.Parent = Folder
local config = {
	UserInputService = CreateFakeUserInputServiceModule(Enum.UserInputType.None).userInput,
	Players = Folder
}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), config (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: config (upval), GetServiceFunction (upval)
		return config[p1] or GetServiceFunction(game, p1)
	end)
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), PlayerGui (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
	PlayerGui:ClearAllChildren()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function setup()
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerModule (copy), List (copy), DeliverSignalsModule (copy)
	local CallbackResult = Callback()
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Focus")
	local Keyboard = Enum.UserInputType.Keyboard
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({
		keyState = {
			down = function(p1)
				-- upvalues: FakeInputStoreModule (copy), Keyboard (ref)
				FakeInputStoreModule.holdKey(p1, Keyboard)
			end,
			up = function(p1)
				-- upvalues: FakeInputStoreModule (copy), Keyboard (ref)
				FakeInputStoreModule.releaseKey(p1, Keyboard)
			end
		}
	})
	local FocusManager = CreateFocusManagerModule.createFocusManager({
		coreGui = FakeEngineInterfaceModule,
		playerGui = CreateFakeEngineInterfaceModule(),
		inputStore = FakeInputStoreModule,
		clock = CallbackResult.clock,
		onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
	})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: FocusManager (copy), ScreenGui (copy)
		FocusManager.destroy()
		ScreenGui:Destroy()
	end)
	
	local function _(Name, Parent)
		local Frame = Instance.new("Frame")
		Frame.Name = Name
		Frame.BackgroundTransparency = 1
		Frame.Selectable = true
		Frame.Size = UDim2.fromOffset(10, 10)
		Frame.Parent = Parent
		
		return Frame
	end
	
	local Shell = Instance.new("Frame")
	Shell.Name = "Shell"
	Shell.BackgroundTransparency = 1
	Shell.Selectable = true
	Shell.Size = UDim2.fromOffset(10, 10)
	Shell.Parent = ScreenGui
	local Rest = Instance.new("Frame")
	Rest.Name = "Rest"
	Rest.BackgroundTransparency = 1
	Rest.Selectable = true
	Rest.Size = UDim2.fromOffset(10, 10)
	Rest.Parent = Shell
	local Cursor = Instance.new("Frame")
	Cursor.Name = "Cursor"
	Cursor.BackgroundTransparency = 1
	Cursor.Selectable = true
	Cursor.Size = UDim2.fromOffset(10, 10)
	Cursor.Parent = Shell
	local Backs = { count = 0 }
	FocusManager.openScope({
		autoFocus = true,
		root = Shell,
		onBack = function()
			-- upvalues: Backs (copy)
			return function(): boolean
				-- upvalues: Backs (upval)
				Backs.count += 1
				
				return true
			end
		end
	})
	DeliverSignalsModule()
	FocusManager.select(Rest)
	DeliverSignalsModule()
	local EngageControlResult = FocusManager.engageControl(Rest)
	FocusManager.select(Cursor)
	DeliverSignalsModule()
	
	return {
		manager = FocusManager,
		inputStore = FakeInputStoreModule,
		coreGui = FakeEngineInterfaceModule,
		rest = Rest,
		cursor = Cursor,
		backs = Backs,
		endMode = EngageControlResult,
		foundationExit = function()
			-- upvalues: FocusManager (copy), Rest (copy), EngageControlResult (copy)
			FocusManager.select(Rest)
			EngageControlResult()
		end,
		setDevice = function(Gamepad)
			-- upvalues: Keyboard (ref)
			Keyboard = Gamepad
		end
	}
end

local list = {
	{
		name = "Escape on the keyboard",
		back = function(p1)
			p1.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		end
	},
	{
		name = "ButtonB on gamepad 1",
		back = function(p1)
			p1.setDevice(Enum.UserInputType.Gamepad1)
			p1.coreGui.press(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad1)
		end
	},
	{
		name = "ButtonB on gamepad 2",
		back = function(p1)
			p1.setDevice(Enum.UserInputType.Gamepad2)
			p1.coreGui.press(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad2)
		end
	},
	{
		name = "ButtonB on gamepad 1 with Foundation's own exit at the press, after core's handler",
		back = function(p1)
			p1.setDevice(Enum.UserInputType.Gamepad1)
			p1.coreGui.press(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad1, p1.foundationExit)
		end
	},
	{
		name = "ButtonB on gamepad 2 with Foundation's own exit at the press, before core's handler",
		back = function(p1)
			p1.setDevice(Enum.UserInputType.Gamepad2)
			p1.inputStore.holdKey(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad2)
			p1.foundationExit()
			p1.coreGui.press(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad2)
		end
	},
	{
		name = "the shortcut bar's Back (a synthetic NavigateBack)",
		back = function(p1)
			p1.manager.service:dispatchSyntheticEvent("NavigateBack", p1.manager.getSelection(false), {
				immediateDispatch = true,
				KeyCode = Enum.KeyCode.Escape,
				UserInputState = Enum.UserInputState.End,
				UserInputType = Enum.UserInputType.None
			})
		end
	},
	{
		name = "system back and the header's Back button (manager.back)",
		back = function(p1)
			-- upvalues: ExpectFunction (copy)
			ExpectFunction(p1.manager.back()).toBe(true)
		end
	}
}
DescribeFunction("an engaged control", function()
	-- upvalues: list (copy), DescribeFunction (copy), ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	for _, value in list do
		DescribeFunction(value.name, function()
			-- upvalues: ItFunction (upval), setup (upval), value (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
			ItFunction("SHOULD only end the mode: focus lands on rest and no scope's Back runs", function()
				-- upvalues: setup (upval), value (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
				local SetupResult = setup()
				value.back(SetupResult)
				DeliverSignalsModule()
				ExpectFunction(SetupResult.backs.count).toBe(0)
				ExpectFunction(SetupResult.manager.getSelection(false)).toBe(SetupResult.rest)
			end)
			ItFunction("SHOULD let the next Back run the scope's", function()
				-- upvalues: setup (upval), value (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
				local SetupResult = setup()
				value.back(SetupResult)
				DeliverSignalsModule()
				SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
				ExpectFunction(SetupResult.backs.count).toBe(1)
			end)
		end)
	end
	ItFunction("SHOULD let Back through when the control never engaged (no inner mode)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.endMode()
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		ExpectFunction(SetupResult.backs.count).toBe(1)
	end)
	ItFunction("SHOULD ignore a stale end after a re-engage", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local EngageControlResult: () -> () = SetupResult.manager.engageControl(SetupResult.rest)
		SetupResult.endMode()
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		ExpectFunction(SetupResult.backs.count).toBe(0)
		EngageControlResult()
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		ExpectFunction(SetupResult.backs.count).toBe(1)
	end)
	ItFunction("SHOULD let the shortcut bar's Back run after a press whose release an inner scope took", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Count = 0
		SetupResult.manager.openScope({
			root = SetupResult.cursor,
			onBack = function()
				-- upvalues: Count (ref)
				return function(): boolean
					-- upvalues: Count (upval)
					Count += 1
					
					return true
				end
			end
		})
		DeliverSignalsModule()
		SetupResult.manager.select(SetupResult.cursor)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.backs.count).toBe(0)
		ExpectFunction(Count).toBe(0)
		SetupResult.manager.select(SetupResult.rest)
		DeliverSignalsModule()
		SetupResult.manager.service:dispatchSyntheticEvent("NavigateBack", SetupResult.rest, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.Escape,
			UserInputState = Enum.UserInputState.End,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(SetupResult.backs.count).toBe(1)
	end)
end)
DescribeFunction("a press that began while typing and was cancelled", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("SHOULD NOT swallow the shortcut bar's later Back", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.endMode()
		SetupResult.inputStore.setTextBoxFocused(true)
		SetupResult.manager.service:dispatchSyntheticEvent("NavigateBack", SetupResult.rest, {
			KeyCode = Enum.KeyCode.Escape,
			UserInputState = Enum.UserInputState.Begin,
			UserInputType = Enum.UserInputType.Keyboard
		})
		SetupResult.inputStore.setTextBoxFocused(false)
		SetupResult.manager.service:dispatchSyntheticEvent("NavigateBack", SetupResult.rest, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.Escape,
			UserInputState = Enum.UserInputState.End,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(SetupResult.backs.count).toBe(1)
	end)
end)
DescribeFunction("createControlEngagement", function()
	-- upvalues: ItFunction (copy), CreateFakeInputStoreModule (copy), CreateControlEngagementModule (copy), ExpectFunction (copy)
	ItFunction("blocks Back until the Back press that ended the mode is let go", function()
		-- upvalues: CreateFakeInputStoreModule (upval), CreateControlEngagementModule (upval), ExpectFunction (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		local ControlEngagementModule = CreateControlEngagementModule(FakeInputStoreModule, function()
			return function() end
		end)
		local EngageResult: () -> () = ControlEngagementModule.engage(Instance.new("Frame"))
		FakeInputStoreModule.holdKey(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad2)
		EngageResult()
		ExpectFunction(ControlEngagementModule.getBlocksBack()).toBe(true)
		FakeInputStoreModule.releaseKey(Enum.KeyCode.ButtonB, Enum.UserInputType.Gamepad2)
		ExpectFunction(ControlEngagementModule.getBlocksBack()).toBe(false)
		ExpectFunction(ControlEngagementModule.takeBack()).toBe(false)
		ControlEngagementModule.destroy()
	end)
	ItFunction("takes a Back only while engaged, asking for the resting target once", function()
		-- upvalues: CreateFakeInputStoreModule (upval), CreateControlEngagementModule (upval), ExpectFunction (upval)
		local List = {}
		local ControlEngagementModule = CreateControlEngagementModule(CreateFakeInputStoreModule(), function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end)
		local Frame = Instance.new("Frame")
		ExpectFunction(ControlEngagementModule.takeBack()).toBe(false)
		ControlEngagementModule.engage(Frame)
		ExpectFunction(ControlEngagementModule.getBlocksBack()).toBe(true)
		ExpectFunction(ControlEngagementModule.takeBack()).toBe(true)
		ExpectFunction(ControlEngagementModule.takeBack()).toBe(false)
		ExpectFunction(List).toEqual({ Frame })
		ExpectFunction(ControlEngagementModule.getBlocksBack()).toBe(false)
		ControlEngagementModule.destroy()
	end)
end)