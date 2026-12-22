local Parent = script:FindFirstAncestor("AppFocus").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateFakeUserInputServiceModule = require(Parent.Dev.AdaptivityDev.createFakeUserInputService)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local RecordSelectionsModule = require(Parent.Dev.AppFocusDev.recordSelections)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local BindAppEventHandlersModule = require(script.Parent.bindAppEventHandlers)
local CaptureFocusOnMountModule = require(script.Parent.captureFocusOnMount)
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
local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
local config = {
	UserInputService = FakeUserInputServiceModule.userInput,
	Players = Folder
}

local function _(p1)
	-- upvalues: CaptureFocusOnMountModule (copy)
	local TextBox = Instance.new("TextBox")
	CaptureFocusOnMountModule.markCapturedOnMount(TextBox)
	p1.focusTextBox(TextBox)
end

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

local function setup(Callback1, ShouldClearRemovedSelection)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerModule (copy), List (copy)
	local CallbackResult = Callback()
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Focus")
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({
		shouldClearRemovedSelection = ShouldClearRemovedSelection
	})
	local FakeEngineInterfaceModule1 = CreateFakeEngineInterfaceModule()
	local FocusManager = CreateFocusManagerModule.createFocusManager({
		coreGui = FakeEngineInterfaceModule,
		playerGui = FakeEngineInterfaceModule1,
		inputStore = FakeInputStoreModule,
		clock = if Callback1 then Callback1(CallbackResult.clock) else CallbackResult.clock,
		onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
	})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: FocusManager (copy), ScreenGui (copy)
		FocusManager.destroy()
		ScreenGui:Destroy()
	end)
	
	return {
		host = CallbackResult,
		inputStore = FakeInputStoreModule,
		coreGui = FakeEngineInterfaceModule,
		playerGui = FakeEngineInterfaceModule1,
		manager = FocusManager,
		frame = function(Name, Shell)
			-- upvalues: ScreenGui (copy)
			local Frame = Instance.new("Frame")
			Frame.Name = Name
			Frame.BackgroundTransparency = 1
			Frame.Selectable = true
			Frame.Size = UDim2.fromOffset(10, 10)
			Frame.Parent = Shell or ScreenGui
			
			return Frame
		end
	}
end

local function targets(...)
	local list = { ... }
	
	return function()
		-- upvalues: list (copy)
		return list
	end
end

DescribeFunction("retry", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("tries the next target every 0.1 s, skipping targets outside CoreGui", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(SetupResult.frame("Detached", Instance.new("Folder")), NavigationBar)
		})
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(NavigationBar)
	end)
	ItFunction("reports one failure after 5 s without focus, then one recovery", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local List = {}
		local Count = 0
		SetupResult.manager.onAutoFocusFailure(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		SetupResult.manager.onAutoFocusRecovery(function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		local Content = SetupResult.frame("Content", (Instance.new("Folder")))
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.frame("Shell"),
			targets = targets(Content)
		})
		DeliverSignalsModule()
		SetupResult.host.advance(4.9)
		ExpectFunction(#List).toBe(0)
		SetupResult.host.advance(0.2)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].targets[1]).toBe(Content)
		ExpectFunction(List[1].selectedCoreObject).toBeNil()
		SetupResult.host.advance(10)
		ExpectFunction(#List).toBe(1)
		Content.Parent = SetupResult.frame("Shell2")
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("reports no targets as a failure with an empty list", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local List = {}
		SetupResult.manager.onAutoFocusFailure(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.frame("Shell"),
			targets = targets()
		})
		DeliverSignalsModule()
		SetupResult.host.advance(5.1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(#List[1].targets).toBe(0)
	end)
	ItFunction("makes one timer per attempt, no more than lua-apps' one task.delay", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local Count = 0
		local SetupResult = setup(function(p1)
			-- upvalues: Count (ref)
			return {
				now = p1.now,
				wallTimeMillis = p1.wallTimeMillis,
				delay = function(p2, p3)
					-- upvalues: Count (upval), p1 (copy)
					Count += 1
					
					return p1.delay(p2, p3)
				end
			}
		end)
		local Detached = SetupResult.frame("Detached", Instance.new("Folder"))
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.frame("Shell"),
			targets = targets(Detached, Detached, Detached)
		})
		DeliverSignalsModule()
		local Count1: number = Count
		
		for _ = 1, 5 do
			SetupResult.host.advance(0.1)
		end
		ExpectFunction(Count - Count1).toBeLessThanOrEqual(5)
	end)
	ItFunction("focus() inside the auto-focus timer stops retrying, without error", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), targets (upval), ExpectFunction (upval)
		local Count = 0
		local Flag = false
		local Count1 = 0
		local SetupResult = setup(function(p1)
			-- upvalues: Count (ref), Flag (ref), Count1 (ref)
			return {
				now = p1.now,
				wallTimeMillis = p1.wallTimeMillis,
				delay = function(p2, Callback)
					-- upvalues: Count (upval), p1 (copy), Flag (upval), Count1 (upval)
					Count += 1
					local DelayResult = p1.delay(p2, function()
						-- upvalues: Flag (upval), Callback (copy)
						Flag = true
						Callback()
						Flag = false
					end)
					
					return function()
						-- upvalues: Flag (upval), Count1 (upval), DelayResult (copy)
						if Flag then
							Count1 += 1
							
							return
						else
							DelayResult()
						end
					end
				end
			}
		end)
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		SetupResult.inputStore.setLastInputMode("Cursor")
		DeliverSignalsModule()
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Focus")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		SetupResult.host.advance(0.1)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
		ExpectFunction(Count1).toBeGreaterThan(0)
		local Count2: number = Count
		SetupResult.host.advance(1)
		ExpectFunction(Count).toBe(Count2)
	end)
end)
DescribeFunction("focusRequest", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	local function _(Parent)
		local Pending = Instance.new("Frame")
		Pending.Name = "Pending"
		Pending.BackgroundTransparency = 1
		Pending.Parent = Parent
		
		return Pending
	end
	
	ItFunction("ends unlanded when its target unmounts, and the held removed-selection rule runs at once", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local Button = SetupResult.frame("Button", Shell)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		SetupResult.coreGui.setSelection(Button)
		DeliverSignalsModule()
		local Pending = Instance.new("Frame")
		Pending.Name = "Pending"
		Pending.BackgroundTransparency = 1
		Pending.Parent = Shell
		local List = {}
		SetupResult.manager.requestFocus(Pending, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		Button:Destroy()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Content)
		ExpectFunction(#List).toBe(0)
		Pending:Destroy()
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ false })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	ItFunction("ends unlanded when the user moves the selection, and a later Selectable in its target is not focused", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Other = SetupResult.frame("Other", Shell)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		local Pending = Instance.new("Frame")
		Pending.Name = "Pending"
		Pending.BackgroundTransparency = 1
		Pending.Parent = Shell
		local List = {}
		SetupResult.manager.requestFocus(Pending, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		SetupResult.coreGui.setSelection(Other)
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ false })
		SetupResult.frame("Tile", Pending)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Other)
		ExpectFunction(List).toEqual({ false })
	end)
end)
DescribeFunction("focusRequest while hidden", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("waits on a hidden ancestor's Visible change, re-waits on another hidden one, then lands", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		local Row = SetupResult.frame("Row", Shell)
		Row.Visible = false
		local Tile = SetupResult.frame("Tile", Row)
		Tile.Visible = false
		local List = {}
		SetupResult.manager.requestFocus(Tile, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		Row.Visible = true
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		Tile.Visible = true
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ true })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
end)
DescribeFunction("focusRequest before layout", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("waits for the enclosing ScrollingFrame's window, then lands once", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.ScrollBarThickness = 0
		ScrollFrame.Size = UDim2.fromOffset(0, 50)
		ScrollFrame.CanvasSize = UDim2.fromOffset(500, 50)
		ScrollFrame.Parent = Shell
		local Tile = SetupResult.frame("Tile", ScrollFrame)
		local List = {}
		SetupResult.manager.requestFocus(Tile, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		ScrollFrame.Size = UDim2.fromOffset(100, 50)
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ true })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
	ItFunction("waits for the target's own size", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Tile = SetupResult.frame("Tile", (SetupResult.frame("Shell")))
		Tile.Size = UDim2.fromOffset(0, 0)
		SetupResult.manager.requestFocus(Tile)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		Tile.Size = UDim2.fromOffset(10, 10)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
	ItFunction("keeps one wait through thousands of auto-focus retries on a blocked target", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local Other = SetupResult.frame("Other", Shell)
		Tile.Size = UDim2.fromOffset(0, 0)
		local Signal, Signal2 = SignalsModule.createSignal({ Tile })
		SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = Signal })
		DeliverSignalsModule()
		SetupResult.host.advance(4000)
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		local List = {}
		local ErrorConnection = game:GetService("ScriptContext").Error:Connect(function(Message)
			-- upvalues: List (copy)
			table.insert(List, Message)
		end)
		Tile.Size = UDim2.fromOffset(10, 10)
		DeliverSignalsModule()
		ErrorConnection:Disconnect()
		ExpectFunction(List).toEqual({})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
		Signal2({ Other, Shell })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Other)
	end)
end)
DescribeFunction("view switch before layout", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("selects the new default only once its carousel has a window", function()
		-- upvalues: setup (upval), SignalsModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.ScrollBarThickness = 0
		ScrollFrame.Size = UDim2.fromOffset(0, 50)
		ScrollFrame.CanvasSize = UDim2.fromOffset(500, 50)
		ScrollFrame.Parent = Shell
		local Tile = SetupResult.frame("Tile", ScrollFrame)
		local Signal, Signal2 = SignalsModule.createSignal({ Content })
		SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = Signal })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
		Signal2({ Tile })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		ScrollFrame.Size = UDim2.fromOffset(100, 50)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
end)
DescribeFunction("focusRequest landed then targets change", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("keeps the landed selection when the targets change under Directional input", function()
		-- upvalues: setup (upval), SignalsModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local Signal, Signal2 = SignalsModule.createSignal({ Content })
		SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = Signal })
		DeliverSignalsModule()
		local Target = SetupResult.frame("Target", Shell)
		SetupResult.manager.requestFocus(Target)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Target)
		Signal2({ Content, SetupResult.frame("Search", Shell) })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Target)
	end)
end)
DescribeFunction("focusRequest landed then owner change", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("focuses a modal scope's first target at once after a landing", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		local Target = SetupResult.frame("Target", Shell)
		SetupResult.manager.requestFocus(Target)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Target)
		local Modal = SetupResult.frame("Modal")
		SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = Modal })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Modal)
	end)
	ItFunction("moves the selection for scope.focus() after a landing", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		local Target = SetupResult.frame("Target", Shell)
		SetupResult.manager.requestFocus(Target)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Target)
		OpenScopeResult.focus(Content)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
end)
DescribeFunction("focusRequest landed then refocus", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("selects the first target for scope.focus() with no argument under Directional input", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		local Target = SetupResult.frame("Target", Shell)
		SetupResult.manager.requestFocus(Target)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Target)
		OpenScopeResult.focus()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
end)
DescribeFunction("focusRequest re-parented", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("lands when the target moves from a hidden ancestor into a shown parent", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		local Row = SetupResult.frame("Row", Shell)
		Row.Visible = false
		local Tile = SetupResult.frame("Tile", Row)
		local List = {}
		SetupResult.manager.requestFocus(Tile, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		Tile.Parent = Shell
		DeliverSignalsModule()
		ExpectFunction(List).toEqual({ true })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
end)
DescribeFunction("precedence", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("puts a modal over a newer non-modal and the newer of two modals on top", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.manager.openScope({ autoFocus = true, root = SetupResult.frame("Shell") })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		local Modal = SetupResult.frame("Modal")
		local OpenScopeResult = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = Modal })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Modal)
		local Sheet = SetupResult.frame("Sheet")
		SetupResult.manager.openScope({ autoFocus = true, root = Sheet })
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Modal)
		local Prompt = SetupResult.frame("Prompt")
		local OpenScopeResult1 = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = Prompt })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Prompt)
		OpenScopeResult1.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Modal)
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Sheet)
	end)
end)
DescribeFunction("returnToOrigin", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), targets (copy), ExpectFunction (copy)
	ItFunction("returns focus to the opener when a scope moves focus and closes in the same frame", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), targets (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Opener = SetupResult.frame("Opener", Shell)
		SetupResult.manager.openScope({ autoFocus = false, root = Shell }).focus(Opener)
		DeliverSignalsModule()
		local Sheet = SetupResult.frame("Sheet")
		local First = SetupResult.frame("First", Sheet)
		local Second = SetupResult.frame("Second", Sheet)
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = true, root = Sheet, targets = targets(First) })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(First)
		OpenScopeResult.focus(Second)
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Opener)
	end)
end)
DescribeFunction("removedSelection", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy), RecordSelectionsModule (copy), List (copy)
	ItFunction("auto-focuses a live target after a user's selection outside the owner's root is destroyed without a change event", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local Elsewhere = SetupResult.frame("Elsewhere")
		local Button = SetupResult.frame("Button", Elsewhere)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content, Elsewhere)
		})
		DeliverSignalsModule()
		SetupResult.coreGui.setSelection(Button)
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Button)
		Button:Destroy()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Button)
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	
	for _, ShouldClearRemovedSelection in { false, true } do
		local Cleared: string = if ShouldClearRemovedSelection then "cleared" else "kept"
		ItFunction(`removed selection {Cleared}: a selection inside the owner's root moves to its first target before it leaves, never through nil`, function()
			-- upvalues: setup (upval), ShouldClearRemovedSelection (copy), targets (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, ShouldClearRemovedSelection)
			local Shell = SetupResult.frame("Shell")
			local Content = SetupResult.frame("Content", Shell)
			local Button = SetupResult.frame("Button", Shell)
			SetupResult.manager.openScope({
				autoFocus = true,
				root = Shell,
				targets = targets(Content)
			})
			DeliverSignalsModule()
			SetupResult.coreGui.setSelection(Button)
			DeliverSignalsModule()
			local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			Button:Destroy()
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
			ExpectFunction(SetupResult.manager.getSelection(false)).toBe(Content)
			RecordSelectionsModuleResult.stop()
			ExpectFunction(#RecordSelectionsModuleResult.log).toBe(1)
			ExpectFunction(RecordSelectionsModuleResult.log[1].selection).toBe(Content)
		end)
		ItFunction(`removed selection {Cleared}: a selection re-hosted inside the owner's root stays`, function()
			-- upvalues: setup (upval), ShouldClearRemovedSelection (copy), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, ShouldClearRemovedSelection)
			local Shell = SetupResult.frame("Shell")
			local Content = SetupResult.frame("Content", Shell)
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Parent = Shell
			local Tile = SetupResult.frame("Tile", Frame)
			SetupResult.manager.openScope({
				autoFocus = true,
				root = Shell,
				targets = targets(Content)
			})
			DeliverSignalsModule()
			SetupResult.coreGui.rehost(Frame)
			SetupResult.coreGui.setSelection(Tile)
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
			Frame.Parent = nil
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
		end)
		ItFunction(`removed selection {Cleared}: a container target resolves to its first Selectable outside the removed object`, function()
			-- upvalues: setup (upval), ShouldClearRemovedSelection (copy), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, ShouldClearRemovedSelection)
			local Shell = SetupResult.frame("Shell")
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Parent = Shell
			local Close = SetupResult.frame("Close", Frame)
			local Action = SetupResult.frame("Action", Frame)
			SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = targets(Frame) })
			DeliverSignalsModule()
			SetupResult.coreGui.setSelection(Close)
			DeliverSignalsModule()
			Close:Destroy()
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Action)
		end)
		ItFunction(`removed selection {Cleared}: an auto-focused selection outside the owner's root moves at once after it leaves`, function()
			-- upvalues: setup (upval), ShouldClearRemovedSelection (copy), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, ShouldClearRemovedSelection)
			local Shell = SetupResult.frame("Shell")
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Parent = SetupResult.frame("Outside")
			local First = SetupResult.frame("First", Frame)
			local Second = SetupResult.frame("Second", Frame)
			SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = targets(Frame) })
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(First)
			First:Destroy()
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Second)
		end)
	end
	ItFunction("a removed selection stays removed when the owner would not auto-focus (Cursor input)", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), targets (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, true)
		SetupResult.inputStore.setLastInputMode("Cursor")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Button = SetupResult.frame("Button", Shell)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets((SetupResult.frame("Content", Shell)))
		})
		DeliverSignalsModule()
		SetupResult.coreGui.setSelection(Button)
		DeliverSignalsModule()
		Button:Destroy()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
	end)
end)
DescribeFunction("autoFocusGate", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), targets (copy), ExpectFunction (copy)
	ItFunction("holds auto-focus while the selection is in a foreign overlay, and resumes after", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), targets (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local DropdownMenu = SetupResult.frame("DropdownMenu")
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		SetupResult.coreGui.setSelection(DropdownMenu)
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DropdownMenu)
		SetupResult.coreGui.setSelection(nil)
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	ItFunction("does not take focus at once from a foreign overlay when a scope opens with targets", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), targets (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local DropdownMenu = SetupResult.frame("DropdownMenu")
		SetupResult.coreGui.setSelection(DropdownMenu)
		DeliverSignalsModule()
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DropdownMenu)
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DropdownMenu)
	end)
	ItFunction("leaves the selection alone in cursor mode", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMode("Cursor")
		DeliverSignalsModule()
		SetupResult.manager.openScope({ autoFocus = true, root = SetupResult.frame("Shell") })
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBeNil()
	end)
	ItFunction("does not auto-focus while the gamepad cursor is on", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setGamepadCursorEnabled(true)
		DeliverSignalsModule()
		SetupResult.manager.openScope({ autoFocus = true, root = SetupResult.frame("Shell") })
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
	end)
end)
DescribeFunction("onTargetsChange", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("auto-focuses the top scope's first target at once", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content)
		})
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	ItFunction("focuses a modal scope's first target at once, in Focus and Directional input, never through nil", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval), targets (upval)
		for _, value in { "Pointer", "Directional" } do
			local SetupResult = setup()
			SetupResult.inputStore.setPreferredInput(value)
			DeliverSignalsModule()
			local Shell = SetupResult.frame("Shell")
			SetupResult.manager.openScope({ autoFocus = true, root = Shell })
			DeliverSignalsModule()
			SetupResult.host.advance(0.1)
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Shell)
			local List = {}
			local SelectionChangedConnection = SetupResult.coreGui.SelectionChanged:Connect(function()
				-- upvalues: List (copy), SetupResult (copy)
				table.insert(List, SetupResult.coreGui.getSelection() or false)
			end)
			local Dialog = SetupResult.frame("Dialog")
			local Action = SetupResult.frame("Action", Dialog)
			local OpenScopeResult = SetupResult.manager.openScope({
				isModal = true,
				autoFocus = true,
				root = Dialog,
				targets = targets(Action)
			})
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Action)
			SetupResult.host.advance(1)
			DeliverSignalsModule()
			SelectionChangedConnection:Disconnect()
			ExpectFunction(List).toEqual({ Action })
			OpenScopeResult.close()
			DeliverSignalsModule()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Shell)
		end
	end)
	ItFunction("focuses a non-modal scope's first target at once too", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Sheet = SetupResult.frame("Sheet")
		SetupResult.manager.openScope({ autoFocus = true, root = Sheet })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Sheet)
	end)
	ItFunction("moves a selection outside the first target to it at once when the targets change under directional input", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		local Search = SetupResult.frame("Search", Shell)
		local Signal, Signal2 = SignalsModule.createSignal({ Content, NavigationBar })
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = Signal })
		DeliverSignalsModule()
		OpenScopeResult.focus(NavigationBar)
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(NavigationBar)
		Signal2({ Content, NavigationBar, Search })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	ItFunction("clears a selection outside the first target when the targets change under directional input without auto-focus", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		local Signal, Signal2 = SignalsModule.createSignal({ Content, NavigationBar })
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = false, root = Shell, targets = Signal })
		DeliverSignalsModule()
		OpenScopeResult.focus(NavigationBar)
		DeliverSignalsModule()
		Signal2({
			Content,
			NavigationBar,
			SetupResult.frame("Search", Shell)
		})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
	end)
	ItFunction("focus() without a target moves to the first target at once, once the scope has targets", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval), SignalsModule (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Content = SetupResult.frame("Content", Shell)
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			targets = targets(Content, NavigationBar)
		})
		DeliverSignalsModule()
		OpenScopeResult.focus(NavigationBar)
		DeliverSignalsModule()
		OpenScopeResult.focus()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
		local Signal, Signal2 = SignalsModule.createSignal({})
		local OpenScopeResult1 = SetupResult.manager.openScope({
			isModal = true,
			autoFocus = true,
			root = Shell,
			targets = Signal
		})
		DeliverSignalsModule()
		OpenScopeResult1.focus(NavigationBar)
		OpenScopeResult1.focus()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(NavigationBar)
		Signal2({ Content })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Content)
	end)
	ItFunction("focus() without a target clears a selection inside a scope that does not auto-focus", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = false,
			root = Shell,
			targets = targets(SetupResult.frame("Content", Shell), NavigationBar)
		})
		DeliverSignalsModule()
		OpenScopeResult.focus(NavigationBar)
		DeliverSignalsModule()
		OpenScopeResult.focus()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
	end)
end)
DescribeFunction("lateDefault", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("moves from the target focused at once to a first target that registers later (a default action)", function()
		-- upvalues: setup (upval), SignalsModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Dialog = SetupResult.frame("Dialog")
		local Action = SetupResult.frame("Action", Dialog)
		local Signal, Signal2 = SignalsModule.createSignal({ Dialog })
		SetupResult.manager.openScope({
			isModal = true,
			autoFocus = true,
			root = Dialog,
			targets = Signal
		})
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Dialog)
		Signal2({ Action, Dialog })
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Action)
	end)
end)
DescribeFunction("pointerDismiss", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), FakeUserInputServiceModule (copy), ExpectFunction (copy)
	ItFunction("clears the selection on pointer input unless the preferred input is directional", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FakeUserInputServiceModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = false, root = Shell })
		DeliverSignalsModule()
		OpenScopeResult.focus(Shell)
		DeliverSignalsModule()
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseButton1)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		SetupResult.inputStore.setPreferredInput("Directional")
		DeliverSignalsModule()
		OpenScopeResult.focus(Shell)
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseButton1)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Shell)
	end)
end)
DescribeFunction("playerGuiHandOff", function()
	-- upvalues: ItFunction (copy), setup (copy), PlayerGui (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("saves and clears SelectedObject when a scope takes focus and restores it when the last closes", function()
		-- upvalues: setup (upval), PlayerGui (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ExperienceButton = SetupResult.frame("ExperienceButton", PlayerGui)
		SetupResult.playerGui.setSelection(ExperienceButton)
		DeliverSignalsModule()
		local ExperienceMenu = SetupResult.frame("ExperienceMenu")
		local OpenScopeResult = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = ExperienceMenu })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(ExperienceMenu)
		ExpectFunction(SetupResult.playerGui.getSelection()).toBeNil()
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		ExpectFunction(SetupResult.playerGui.getSelection()).toBe(ExperienceButton)
	end)
	ItFunction("does not restore a saved object that left PlayerGui", function()
		-- upvalues: setup (upval), PlayerGui (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ExperienceButton = SetupResult.frame("ExperienceButton", PlayerGui)
		SetupResult.playerGui.setSelection(ExperienceButton)
		DeliverSignalsModule()
		local OpenScopeResult = SetupResult.manager.openScope({
			isModal = true,
			autoFocus = true,
			root = SetupResult.frame("EmotesMenu")
		})
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExperienceButton.Parent = nil
		DeliverSignalsModule()
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.playerGui.getSelection()).toBeNil()
	end)
end)
DescribeFunction("back", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy), CaptureFocusOnMountModule (copy)
	ItFunction("calls onBack on release while the selection is in the scope, and not while it is unbound", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Count = 0
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local OpenScopeResult = SetupResult.manager.openScope({
			root = Shell,
			onBack = function(p1)
				-- upvalues: Signal (copy), Count (ref)
				return if Signal(p1) then function(): boolean
					-- upvalues: Count (upval)
					Count += 1
					
					return true
				end else nil
			end
		})
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(Count).toBe(0)
		OpenScopeResult.focus(Shell)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		ExpectFunction(Count).toBe(2)
		Signal2(false)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("with no selection, calls the onBack of the scope that would take focus", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local List = {}
		
		local function _(p1)
			-- upvalues: List (copy)
			return function()
				-- upvalues: List (upval), p1 (copy)
				return function(): boolean
					-- upvalues: List (upval), p1 (upval)
					table.insert(List, p1)
					
					return true
				end
			end
		end
		
		local v1 = "chat"
		SetupResult.manager.openScope({
			root = SetupResult.frame("Chat"),
			onBack = function()
				-- upvalues: List (copy), v1 (copy)
				return function(): boolean
					-- upvalues: List (upval), v1 (upval)
					table.insert(List, v1)
					
					return true
				end
			end
		})
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(List).toEqual({})
		local v2 = "shell"
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.frame("Shell"),
			onBack = function()
				-- upvalues: List (copy), v2 (copy)
				return function(): boolean
					-- upvalues: List (upval), v2 (upval)
					table.insert(List, v2)
					
					return true
				end
			end
		})
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		ExpectFunction(List).toEqual({ "shell", "shell" })
		local v3 = "sheet"
		local OpenScopeResult = SetupResult.manager.openScope({
			isModal = true,
			autoFocus = true,
			root = SetupResult.frame("Sheet"),
			onBack = function()
				-- upvalues: List (copy), v3 (copy)
				return function(): boolean
					-- upvalues: List (upval), v3 (upval)
					table.insert(List, v3)
					
					return true
				end
			end
		})
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(List).toEqual({ "shell", "shell", "sheet" })
		OpenScopeResult.close()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(List).toEqual({ "shell", "shell", "sheet", "shell" })
	end)
	ItFunction("does nothing for a press that begins while typing, with or without a selection", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Count = 0
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			onBack = function()
				-- upvalues: Count (ref)
				return function(): boolean
					-- upvalues: Count (upval)
					Count += 1
					
					return true
				end
			end
		})
		SetupResult.inputStore.setTextBoxFocused(true)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard)
		OpenScopeResult.focus(Shell)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupResult.coreGui.press(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard, function()
			-- upvalues: SetupResult (copy), DeliverSignalsModule (upval)
			SetupResult.inputStore.setTextBoxFocused(false)
			DeliverSignalsModule()
		end)
		ExpectFunction(Count).toBe(0)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupResult.coreGui.setSelection(nil)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("closes in one press from a text box captured on mount, with no selection (keyboard) or a selection", function()
		-- upvalues: setup (upval), CaptureFocusOnMountModule (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Count = 0
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			onBack = function()
				-- upvalues: Count (ref)
				return function(): boolean
					-- upvalues: Count (upval)
					Count += 1
					
					return true
				end
			end
		})
		local InputStore = SetupResult.inputStore
		local TextBox = Instance.new("TextBox")
		CaptureFocusOnMountModule.markCapturedOnMount(TextBox)
		InputStore.focusTextBox(TextBox)
		DeliverSignalsModule()
		local HoldResult: () -> () = SetupResult.coreGui.hold(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard, true)
		SetupResult.inputStore.setTextBoxFocused(false)
		DeliverSignalsModule()
		HoldResult()
		ExpectFunction(Count).toBe(1)
		SetupResult.inputStore.setTextBoxFocused(true)
		DeliverSignalsModule()
		local HoldResult1: () -> () = SetupResult.coreGui.hold(Enum.KeyCode.Escape, Enum.UserInputType.Keyboard, true)
		SetupResult.inputStore.setTextBoxFocused(false)
		DeliverSignalsModule()
		HoldResult1()
		ExpectFunction(Count).toBe(1)
		OpenScopeResult.focus(Shell)
		local InputStore1 = SetupResult.inputStore
		local TextBox1 = Instance.new("TextBox")
		CaptureFocusOnMountModule.markCapturedOnMount(TextBox1)
		InputStore1.focusTextBox(TextBox1)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("runs a press with a selection once, even when its handler clears the selection", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Count = 0
		SetupResult.manager.openScope({
			autoFocus = true,
			root = Shell,
			onBack = function()
				-- upvalues: Count (ref), SetupResult (copy), DeliverSignalsModule (upval)
				return function(): boolean
					-- upvalues: Count (upval), SetupResult (upval), DeliverSignalsModule (upval)
					Count += 1
					SetupResult.coreGui.setSelection(nil)
					DeliverSignalsModule()
					
					return true
				end
			end
		}).focus(Shell)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("Case 3: two in-experience roots (subsumed yields)", function()
	-- upvalues: ItFunction (copy), setup (copy), targets (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("a purchase dialog over Inspect & Buy takes focus and returns it (lua-apps modules/economy/avatar-experience/inspect-and-buy/src/Hooks/useInspectAndBuyFocusNavigation.lua:112-115, which deregisters the CentralOverlay surface)", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local InspectAndBuy = SetupResult.frame("InspectAndBuy")
		local Item = SetupResult.frame("Item", InspectAndBuy)
		SetupResult.manager.openScope({
			isModal = true,
			autoFocus = true,
			root = InspectAndBuy,
			targets = targets(Item)
		})
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		local PurchasePrompt = SetupResult.frame("PurchasePrompt")
		local OpenScopeResult = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = PurchasePrompt })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(PurchasePrompt)
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(PurchasePrompt)
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item)
	end)
	ItFunction("a modal over the side sheet takes focus and close returns the sheet's element", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local SideSheet = SetupResult.frame("SideSheet")
		local Row = SetupResult.frame("Row", SideSheet)
		local OpenScopeResult = SetupResult.manager.openScope({
			autoFocus = true,
			root = SideSheet,
			targets = targets(Row)
		})
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		local Prompt = SetupResult.frame("Prompt")
		local OpenScopeResult1 = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = Prompt })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Prompt)
		OpenScopeResult1.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Row)
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
	end)
	ItFunction("app-chat's snooze menu takes focus without app-chat yielding (lua-apps modules/social/app-chat/src/App/InExperienceAppChat.lua:195-206)", function()
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local AppChat = SetupResult.frame("AppChat")
		local Conversation = SetupResult.frame("Conversation", AppChat)
		SetupResult.manager.openScope({
			autoFocus = true,
			root = AppChat,
			targets = targets(Conversation)
		})
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		local SnoozeMenu = SetupResult.frame("SnoozeMenu")
		local OpenScopeResult = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = SnoozeMenu })
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SnoozeMenu)
		OpenScopeResult.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Conversation)
	end)
	ItFunction("exp-chat (no autoFocus) is entered with focus and gets it back after a menu", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ExpChat = SetupResult.frame("ExpChat")
		local OpenScopeResult = SetupResult.manager.openScope({ root = ExpChat })
		DeliverSignalsModule()
		SetupResult.host.advance(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		OpenScopeResult.focus(ExpChat)
		DeliverSignalsModule()
		local GamepadMenu = SetupResult.frame("GamepadMenu")
		local OpenScopeResult1 = SetupResult.manager.openScope({ isModal = true, autoFocus = true, root = GamepadMenu })
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(GamepadMenu)
		OpenScopeResult1.close()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(ExpChat)
	end)
end)
DescribeFunction("app Search and scroll keys (bindAppEventHandlers)", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsModule (copy), DeliverSignalsModule (copy), List (copy), BindAppEventHandlersModule (copy), ExpectFunction (copy)
	ItFunction("binds scroll keys only while the selection is in a ScrollingFrame and Search only with a search bar", function()
		-- upvalues: setup (upval), SignalsModule (upval), DeliverSignalsModule (upval), List (upval), BindAppEventHandlersModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.BackgroundTransparency = 1
		ScrollFrame.Size = UDim2.fromOffset(100, 100)
		ScrollFrame.Parent = Shell
		local Tile = SetupResult.frame("Tile", ScrollFrame)
		local NavigationBar = SetupResult.frame("NavigationBar", Shell)
		local SearchBar = SetupResult.frame("SearchBar", Shell)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local OpenScopeResult = SetupResult.manager.openScope({ root = Shell })
		DeliverSignalsModule()
		table.insert(List, BindAppEventHandlersModule({
			manager = SetupResult.manager,
			root = Shell,
			searchBar = Signal
		}))
		
		local function _(p1)
			-- upvalues: SetupResult (copy)
			return SetupResult.manager.service.activeEventMap:getValue()[p1]
		end
		
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.manager.service.activeEventMap:getValue()[Enum.KeyCode.PageDown]).toBe("ScrollDown")
		ExpectFunction(SetupResult.manager.service.activeEventMap:getValue()[Enum.KeyCode.LeftBracket]).toBe("ScrollUp")
		ExpectFunction(SetupResult.manager.service.activeEventMap:getValue()[Enum.KeyCode.ButtonY]).toBeNil()
		OpenScopeResult.focus(NavigationBar)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.manager.service.activeEventMap:getValue()[Enum.KeyCode.PageDown]).toBeNil()
		Signal2(SearchBar)
		ExpectFunction(SetupResult.manager.service.activeEventMap:getValue()[Enum.KeyCode.Slash]).toBe("Search")
		SetupResult.coreGui.press(Enum.KeyCode.ButtonY)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SearchBar)
	end)
	ItFunction("does nothing for a Search press that begins while typing (scroll keys share the gate)", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval), BindAppEventHandlersModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local SearchBar = SetupResult.frame("SearchBar", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({ root = Shell })
		DeliverSignalsModule()
		table.insert(List, BindAppEventHandlersModule({
			manager = SetupResult.manager,
			root = Shell,
			searchBar = function()
				-- upvalues: SearchBar (copy)
				return SearchBar
			end
		}))
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		SetupResult.inputStore.setTextBoxFocused(true)
		SetupResult.coreGui.press(Enum.KeyCode.Slash, Enum.UserInputType.Keyboard)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
		SetupResult.inputStore.setTextBoxFocused(false)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.Slash, Enum.UserInputType.Keyboard)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SearchBar)
	end)
	ItFunction("does nothing for a Search key pressed while typing and released after the handlers rebind", function()
		-- upvalues: setup (upval), SignalsModule (upval), DeliverSignalsModule (upval), List (upval), BindAppEventHandlersModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local OtherSearchBar = SetupResult.frame("OtherSearchBar", Shell)
		local Signal, Signal2 = SignalsModule.createSignal((SetupResult.frame("SearchBar", Shell)))
		local OpenScopeResult = SetupResult.manager.openScope({ root = Shell })
		DeliverSignalsModule()
		table.insert(List, BindAppEventHandlersModule({
			manager = SetupResult.manager,
			root = Shell,
			searchBar = Signal
		}))
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		SetupResult.inputStore.setTextBoxFocused(true)
		local HoldResult: () -> () = SetupResult.coreGui.hold(Enum.KeyCode.Slash, Enum.UserInputType.Keyboard)
		Signal2(OtherSearchBar)
		SetupResult.inputStore.setTextBoxFocused(false)
		DeliverSignalsModule()
		HoldResult()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
	ItFunction("does nothing for a shortcut-bar Search tap while typing, with no press before it", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval), BindAppEventHandlersModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local SearchBar = SetupResult.frame("SearchBar", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({ root = Shell })
		DeliverSignalsModule()
		table.insert(List, BindAppEventHandlersModule({
			manager = SetupResult.manager,
			root = Shell,
			searchBar = function()
				-- upvalues: SearchBar (copy)
				return SearchBar
			end
		}))
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		SetupResult.inputStore.setTextBoxFocused(true)
		SetupResult.manager.service:dispatchSyntheticEvent("Search", Tile, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.Slash,
			UserInputState = Enum.UserInputState.End,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
	ItFunction("acts on a shortcut-bar tap after a Search press that began while typing was cancelled", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval), BindAppEventHandlersModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local SearchBar = SetupResult.frame("SearchBar", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({ root = Shell })
		DeliverSignalsModule()
		table.insert(List, BindAppEventHandlersModule({
			manager = SetupResult.manager,
			root = Shell,
			searchBar = function()
				-- upvalues: SearchBar (copy)
				return SearchBar
			end
		}))
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		SetupResult.inputStore.setTextBoxFocused(true)
		SetupResult.coreGui.hold(Enum.KeyCode.Slash, Enum.UserInputType.Keyboard)
		SetupResult.manager.service:dispatchSyntheticEvent("Search", Tile, {
			KeyCode = Enum.KeyCode.Slash,
			UserInputState = Enum.UserInputState.Cancel,
			UserInputType = Enum.UserInputType.Keyboard
		})
		SetupResult.inputStore.setTextBoxFocused(false)
		DeliverSignalsModule()
		SetupResult.manager.service:dispatchSyntheticEvent("Search", Tile, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.Slash,
			UserInputState = Enum.UserInputState.End,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SearchBar)
	end)
end)
DescribeFunction("holdKey", function()
	-- upvalues: setup (copy), List (copy), ItFunction (copy), ExpectFunction (copy), DeliverSignalsModule (copy), SignalsModule (copy)
	local function holdSetup(p1)
		-- upvalues: setup (upval), List (upval)
		local SetupResult = setup()
		local List1 = {}
		local config = { count = 0 }
		table.insert(List, (SetupResult.manager.holdKey({
			action = "HoldToEnterOverlay",
			enabled = p1 or function(): boolean
				return true
			end,
			onHoldChanged = function(p2)
				-- upvalues: List1 (copy)
				table.insert(List1, if p2 == nil then "ended" else p2)
			end,
			onComplete = function()
				-- upvalues: config (copy)
				config.count += 1
			end
		})))
		
		return SetupResult, List1, config
	end
	
	ItFunction("reports the press time, completes after the hold time and then ends the hold", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup()
		local NowResult = HoldSetupResult.host.clock.now()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		ExpectFunction(HoldSetupResult2).toEqual({ NowResult })
		HoldSetupResult.host.advance(0.99)
		ExpectFunction(HoldSetupResult3.count).toBe(0)
		HoldSetupResult.host.advance(0.01)
		ExpectFunction(HoldSetupResult3.count).toBe(1)
		ExpectFunction(HoldSetupResult2).toEqual({ NowResult, "ended" })
		HoldResult()
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult3.count).toBe(1)
		ExpectFunction(HoldSetupResult2).toEqual({ NowResult, "ended" })
	end)
	ItFunction("completes from the key on any gamepad", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect, Enum.UserInputType.Gamepad2)
		HoldSetupResult.host.advance(1)
		ExpectFunction(HoldSetupResult3.count).toBe(1)
		HoldResult()
		ExpectFunction(#HoldSetupResult2).toBe(2)
	end)
	ItFunction("does not complete when released early, and ends the hold on release", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		HoldSetupResult.host.advance(0.5)
		HoldResult()
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult3.count).toBe(0)
		ExpectFunction(HoldSetupResult2[2]).toBe("ended")
	end)
	ItFunction("ignores another key, a processed press and a press that begins while typing", function()
		-- upvalues: holdSetup (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup()
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect, nil, true)
		HoldSetupResult.inputStore.setTextBoxFocused(true)
		DeliverSignalsModule()
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult2).toEqual({})
		ExpectFunction(HoldSetupResult3.count).toBe(0)
	end)
	ItFunction("starts only while enabled and ends a hold when disabled", function()
		-- upvalues: SignalsModule (upval), holdSetup (copy), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup(Signal)
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		ExpectFunction(HoldSetupResult2).toEqual({})
		Signal2(true)
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		ExpectFunction(#HoldSetupResult2).toBe(1)
		Signal2(false)
		ExpectFunction(HoldSetupResult2[2]).toBe("ended")
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult3.count).toBe(0)
	end)
	ItFunction("ends a running hold and stops listening when stopped", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local List = {}
		local HoldKeyResult: () -> () = SetupResult.manager.holdKey({
			action = "HoldToEnterOverlay",
			enabled = function(): boolean
				return true
			end,
			onHoldChanged = function(p1)
				-- upvalues: List (copy)
				table.insert(List, if p1 == nil then "ended" else p1)
			end,
			onComplete = function()
				-- upvalues: List (copy)
				table.insert(List, "complete")
			end
		})
		SetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		HoldKeyResult()
		SetupResult.host.advance(2)
		SetupResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2]).toBe("ended")
	end)
end)
DescribeFunction("holdOnTarget", function()
	-- upvalues: setup (copy), targets (copy), DeliverSignalsModule (copy), List (copy), ItFunction (copy), ExpectFunction (copy), SignalsModule (copy)
	local function holdSetup(p1)
		-- upvalues: setup (upval), targets (upval), DeliverSignalsModule (upval), List (upval)
		local SetupResult = setup()
		local Shell = SetupResult.frame("Shell")
		local Tile = SetupResult.frame("Tile", Shell)
		local Other = SetupResult.frame("Other", Shell)
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = true, root = Shell, targets = targets(Tile) })
		DeliverSignalsModule()
		OpenScopeResult.focus(Tile)
		DeliverSignalsModule()
		local List1 = {}
		local HoldOnTargetResult = SetupResult.manager.holdOnTarget({
			action = "HoldToPlay",
			target = Tile,
			enabled = p1 or function(): boolean
				return true
			end,
			onHoldChanged = function(p2)
				-- upvalues: List1 (copy)
				table.insert(List1, if p2 == nil then "ended" else "started")
			end,
			onIntent = function()
				-- upvalues: List1 (copy)
				table.insert(List1, "intent")
			end,
			onComplete = function()
				-- upvalues: List1 (copy)
				table.insert(List1, "complete")
			end
		})
		table.insert(List, HoldOnTargetResult)
		
		return SetupResult, List1, HoldOnTargetResult, OpenScopeResult, Other, Tile
	end
	
	ItFunction("completes a press held 0.75 s, even one the GUI processed, and ends at the release", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA, nil, true)
		HoldSetupResult.host.advance(0.25)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent" })
		HoldSetupResult.host.advance(0.5)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete" })
		HoldSetupResult.host.advance(1)
		HoldResult()
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete", "ended" })
	end)
	ItFunction("completes from the key on any gamepad", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA, Enum.UserInputType.Gamepad2)
		HoldSetupResult.host.advance(0.75)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete" })
		HoldResult()
	end)
	ItFunction("completes at once and holds nothing when the shortcut bar taps the item", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, _, _, _, HoldSetupResult6 = holdSetup()
		HoldSetupResult.manager.service:dispatchSyntheticEvent("HoldToPlay", HoldSetupResult6, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.ButtonA,
			UserInputState = Enum.UserInputState.Begin,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "complete", "ended" })
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "complete", "ended" })
	end)
	ItFunction("completes once when a bar tap lands during a key hold of the same action", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, _, _, _, HoldSetupResult6 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		HoldSetupResult.host.advance(0.3)
		HoldSetupResult.manager.service:dispatchSyntheticEvent("HoldToPlay", HoldSetupResult6, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.ButtonA,
			UserInputState = Enum.UserInputState.Begin,
			UserInputType = Enum.UserInputType.None
		})
		HoldSetupResult.host.advance(2)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete" })
		HoldResult()
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete", "ended" })
		local Count = 0
		
		for _, value in HoldSetupResult2 do
			if value == "complete" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("keeps a server hold on its own event and key beside a Hold to play on the same target", function()
		-- upvalues: holdSetup (copy), List (upval), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2, _, _, _, HoldSetupResult6 = holdSetup()
		local List1 = {}
		table.insert(List, (HoldSetupResult.manager.holdOnTarget({
			action = "HoldToPlay",
			eventName = "HoldToAddFriend",
			target = HoldSetupResult6,
			keyCodes = { Enum.KeyCode.ButtonX },
			enabled = function(): boolean
				return true
			end,
			onHoldChanged = function(p1)
				-- upvalues: List1 (copy)
				table.insert(List1, if p1 == nil then "ended" else "started")
			end,
			onComplete = function()
				-- upvalues: List1 (copy)
				table.insert(List1, "complete")
			end
		})))
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonX)
		HoldSetupResult.host.advance(1)
		HoldResult()
		ExpectFunction(List1).toEqual({ "started", "complete", "ended" })
		ExpectFunction(HoldSetupResult2).toEqual({})
		local HoldResult1: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		HoldSetupResult.host.advance(1)
		HoldResult1()
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "complete", "ended" })
		ExpectFunction(List1).toEqual({ "started", "complete", "ended" })
		HoldSetupResult.manager.service:dispatchSyntheticEvent("HoldToPlay", HoldSetupResult6, {
			immediateDispatch = true,
			KeyCode = Enum.KeyCode.ButtonA,
			UserInputState = Enum.UserInputState.Begin,
			UserInputType = Enum.UserInputType.None
		})
		ExpectFunction(List1).toEqual({ "started", "complete", "ended" })
	end)
	ItFunction("does not complete when released at 0.5 s", function()
		-- upvalues: holdSetup (copy), ExpectFunction (upval)
		local HoldSetupResult, HoldSetupResult2 = holdSetup()
		local HoldResult: () -> () = HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		HoldSetupResult.host.advance(0.5)
		HoldResult()
		HoldSetupResult.host.advance(1)
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "intent", "ended" })
	end)
	ItFunction("starts only while enabled, and stops listening when stopped", function()
		-- upvalues: SignalsModule (upval), holdSetup (copy), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local HoldSetupResult, HoldSetupResult2, HoldSetupResult3 = holdSetup(Signal)
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)()
		ExpectFunction(HoldSetupResult2).toEqual({})
		Signal2(true)
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)()
		ExpectFunction(HoldSetupResult2).toEqual({ "started", "ended" })
		HoldSetupResult3()
		HoldSetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		HoldSetupResult.host.advance(1)
		ExpectFunction(#HoldSetupResult2).toBe(2)
	end)
end)
DescribeFunction("sweep fixes", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("a second write for a waiting request's target keeps the request's landing", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Tile = SetupResult.frame("Tile", (SetupResult.frame("Shell")))
		Tile.Size = UDim2.fromOffset(0, 0)
		local List = {}
		SetupResult.manager.requestFocus(Tile, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		SetupResult.manager.select(Tile)
		DeliverSignalsModule()
		ExpectFunction(#List).toBe(0)
		Tile.Size = UDim2.fromOffset(10, 10)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
		ExpectFunction(List).toEqual({ true })
	end)
	ItFunction("a write waits for a hidden ancestor above a Folder", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Hidden = SetupResult.frame("Hidden", (SetupResult.frame("Shell")))
		Hidden.Visible = false
		local Folder = Instance.new("Folder")
		Folder.Parent = Hidden
		local Tile = SetupResult.frame("Tile", Folder)
		SetupResult.manager.select(Tile)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(Tile)
		Hidden.Visible = true
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Tile)
	end)
	ItFunction("closing a scope after the manager is destroyed does nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local OpenScopeResult = SetupResult.manager.openScope({ autoFocus = false, root = SetupResult.frame("Shell") })
		SetupResult.manager.destroy()
		ExpectFunction(function()
			-- upvalues: OpenScopeResult (copy)
			OpenScopeResult.close()
		end).never.toThrow()
	end)
end)