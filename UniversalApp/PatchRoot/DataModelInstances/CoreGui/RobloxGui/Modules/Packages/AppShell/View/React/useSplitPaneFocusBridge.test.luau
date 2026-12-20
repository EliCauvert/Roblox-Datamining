local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local UseSplitPaneFocusBridgeModule = require(script.Parent.useSplitPaneFocusBridge)
local Callback = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function _(Parent, XOffset, YOffset, XOffset1, YOffset1)
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(XOffset, YOffset)
	Button.Size = UDim2.fromOffset(XOffset1, YOffset1)
	Button.Parent = Parent
	
	return Button
end

local function layoutWithSupport(Frame, Button)
	-- upvalues: SignalsModule (copy), ReactTestingLibraryModule (copy)
	local Signal = SignalsModule.createSignal({ regions = { support = { key = "Support" } } })
	local Signal1 = SignalsModule.createSignal({ Support = Frame })
	local Signal2 = SignalsModule.createSignal({})
	local Signal3, Signal2_1 = SignalsModule.createSignal(if Button == nil then {} else { Support = Button })
	
	return {
		setDefault = function(Button)
			-- upvalues: ReactTestingLibraryModule (upval), Signal2_1 (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Signal2_1 (upval), Button (copy)
				Signal2_1(if Button == nil then {} else { Support = Button })
			end)
		end,
		shell = { active = Signal },
		focusFrames = {
			entries = Signal1,
			headerBars = Signal2,
			defaults = Signal3,
			screenDefaults = SignalsModule.createSignal({}),
			selectableVersion = SignalsModule.createSignal(0)
		}
	}
end

local function Bridge(p1)
	-- upvalues: UseSplitPaneFocusBridgeModule (copy)
	UseSplitPaneFocusBridgeModule(p1.layout, p1.contentFrames)
	
	return nil
end

ItFunction("moves Right from a row's last tile into the support pane, past a nearer object outside the row", function()
	-- upvalues: CoreGui (copy), List (copy), CreateFakeEngineInterfaceModule (copy), GuiService (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), Bridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(600, 400)
	Frame.Parent = ScreenGui
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Selectable = false
	ScrollFrame.Size = UDim2.fromOffset(600, 100)
	ScrollFrame.Parent = Frame
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(150, 100)
	Button.Parent = ScrollFrame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(200, 0)
	Button1.Size = UDim2.fromOffset(150, 100)
	Button1.Parent = ScrollFrame
	local Button2 = Instance.new("TextButton")
	Button2.Position = UDim2.fromOffset(400, 0)
	Button2.Size = UDim2.fromOffset(150, 100)
	Button2.Parent = ScrollFrame
	local Button11 = Instance.new("TextButton")
	Button11.Position = UDim2.fromOffset(500, 120)
	Button11.Size = UDim2.fromOffset(100, 40)
	Button11.Parent = Frame
	local Button21 = Instance.new("TextButton")
	Button21.Position = UDim2.fromOffset(700, 0)
	Button21.Size = UDim2.fromOffset(200, 100)
	Button21.Parent = ScreenGui
	local ContentFrames = { [Frame] = true }
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({ guiService = GuiService })
	table.insert(List, FakeEngineInterfaceModule.destroy)
	ReactTestingLibraryModule.render(TypedReactModule.createElement(Bridge, {
		layout = layoutWithSupport(Button21),
		contentFrames = ContentFrames
	}))
	FakeEngineInterfaceModule.setSelection(Button2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), Button2 (copy), Button21 (copy)
		ExpectFunction(Button2.NextSelectionRight).toBe(Button21)
	end)
	FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Button21)
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).never.toBe(Button11)
	Callback(function()
		-- upvalues: ExpectFunction (upval), Button2 (copy)
		ExpectFunction(Button2.NextSelectionRight).toBeNil()
	end)
end)

local function rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(600, 400)
	Frame.Parent = ScreenGui
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Selectable = false
	ScrollFrame.Size = UDim2.fromOffset(600, 100)
	ScrollFrame.Parent = Frame
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(150, 100)
	Button.Parent = ScrollFrame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(400, 0)
	Button1.Size = UDim2.fromOffset(150, 100)
	Button1.Parent = ScrollFrame
	local Button11 = Instance.new("TextButton")
	Button11.Position = UDim2.fromOffset(500, 120)
	Button11.Size = UDim2.fromOffset(100, 40)
	Button11.Parent = Frame
	
	return Frame, Button1, Button11
end

local _ = function(Parent)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = Parent
	
	return Frame
end

local _ = function()
	-- upvalues: CoreGui (copy), List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	
	return ScreenGui
end

local function mountBridge(Layout, p1)
	-- upvalues: CreateFakeEngineInterfaceModule (copy), GuiService (copy), List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), Bridge (copy)
	local ContentFrames = { [p1] = true }
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({ guiService = GuiService })
	table.insert(List, FakeEngineInterfaceModule.destroy)
	ReactTestingLibraryModule.render(TypedReactModule.createElement(Bridge, { layout = Layout, contentFrames = ContentFrames }))
	
	return FakeEngineInterfaceModule
end

ItFunction("links a plain support Surface Frame to its first Selectable control", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2, RowWithNearerButtonResult3 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	local MountBridgeResult = mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult)
	MountBridgeResult.setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	MountBridgeResult.navigate(Enum.KeyCode.Right)
	ExpectFunction(MountBridgeResult.getSelection()).toBe(Button)
	ExpectFunction(MountBridgeResult.getSelection()).never.toBe(RowWithNearerButtonResult3)
end)
ItFunction("links the support entry's registered default control over its first Selectable", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	local MountBridgeResult = mountBridge(layoutWithSupport(Frame, Button1), RowWithNearerButtonResult)
	MountBridgeResult.setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
	MountBridgeResult.navigate(Enum.KeyCode.Right)
	ExpectFunction(MountBridgeResult.getSelection()).toBe(Button1)
end)
ItFunction("writes no link while the support entry holds nothing Selectable, and links a control that arrives later", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy), GuiService (copy), DeliverSignalsModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2, RowWithNearerButtonResult3 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local MountBridgeResult = mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult)
	MountBridgeResult.setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval), RowWithNearerButtonResult2 (copy)
		ExpectFunction(GuiService.SelectedCoreObject).toBe(RowWithNearerButtonResult2)
	end)
	DeliverSignalsModule()
	ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBeNil()
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	MountBridgeResult.setSelection(RowWithNearerButtonResult3)
	MountBridgeResult.setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
end)
ItFunction("follows the support pane's control when its content loads after the selection is already on the last tile", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), layoutWithSupport (copy), mountBridge (copy), Callback (copy), ExpectFunction (copy), GuiService (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local LayoutWithSupportResult = layoutWithSupport(Frame)
	mountBridge(LayoutWithSupportResult, RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval), RowWithNearerButtonResult2 (copy)
		ExpectFunction(GuiService.SelectedCoreObject).toBe(RowWithNearerButtonResult2)
	end)
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	LayoutWithSupportResult.setDefault(Button)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
end)
ItFunction("moves the link when the support entry's default registers after a first-Selectable link was written", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), layoutWithSupport (copy), mountBridge (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	local LayoutWithSupportResult = layoutWithSupport(Frame)
	mountBridge(LayoutWithSupportResult, RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	LayoutWithSupportResult.setDefault(Button1)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("follows the linked control when it is unmounted and re-created", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), layoutWithSupport (copy), mountBridge (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local LayoutWithSupportResult = layoutWithSupport(Frame, Button)
	mountBridge(LayoutWithSupportResult, RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	Button:Destroy()
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 0)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	LayoutWithSupportResult.setDefault(Button1)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("skips a hidden first Selectable in the support entry", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	Button.Visible = false
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("links a control added to the support entry later with no registration, the selection staying on the last tile", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy), GuiService (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval), RowWithNearerButtonResult2 (copy)
		ExpectFunction(GuiService.SelectedCoreObject).toBe(RowWithNearerButtonResult2)
	end)
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
end)
ItFunction("follows an unregistered fallback control that is destroyed and re-created", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	Button:Destroy()
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 0)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("moves the link off an unregistered fallback control that becomes hidden", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	Button.Visible = false
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("does not link a registered default under a hidden container, and links a shown control elsewhere", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(200, 100)
	Frame1.Visible = false
	Frame1.Parent = Frame
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame1
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	mountBridge(layoutWithSupport(Frame, Button), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("moves the link when the linked fallback control stops being Selectable, and back when it becomes Selectable", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	Button.Selectable = false
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
	Button.Selectable = true
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
end)
ItFunction("moves the link to the remaining fallback control when the linked one is unparented, with nothing added", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	local Button1 = Instance.new("TextButton")
	Button1.Position = UDim2.fromOffset(0, 150)
	Button1.Size = UDim2.fromOffset(200, 100)
	Button1.Parent = Frame
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
	Button.Parent = nil
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button1 (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button1)
	end)
end)
ItFunction("links the first of many descendants added in one frame, ignoring non-GuiObject additions", function()
	-- upvalues: CoreGui (copy), List (copy), rowWithNearerButton (copy), mountBridge (copy), layoutWithSupport (copy), Callback (copy), ExpectFunction (copy), GuiService (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local RowWithNearerButtonResult, RowWithNearerButtonResult2 = rowWithNearerButton(ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.fromOffset(700, 0)
	Frame.Size = UDim2.fromOffset(300, 400)
	Frame.Parent = ScreenGui
	mountBridge(layoutWithSupport(Frame), RowWithNearerButtonResult).setSelection(RowWithNearerButtonResult2)
	Callback(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval), RowWithNearerButtonResult2 (copy)
		ExpectFunction(GuiService.SelectedCoreObject).toBe(RowWithNearerButtonResult2)
	end)
	local Button = Instance.new("TextButton")
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Size = UDim2.fromOffset(200, 100)
	Button.Parent = Frame
	
	for _ = 1, 20 do
		Instance.new("UICorner").Parent = Button
		local Button1 = Instance.new("TextButton")
		Button1.Position = UDim2.fromOffset(0, 150)
		Button1.Size = UDim2.fromOffset(200, 100)
		Button1.Parent = Frame
	end
	Callback(function()
		-- upvalues: ExpectFunction (upval), RowWithNearerButtonResult2 (copy), Button (copy)
		ExpectFunction(RowWithNearerButtonResult2.NextSelectionRight).toBe(Button)
	end)
end)