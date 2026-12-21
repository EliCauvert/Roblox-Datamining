local Parent = script:FindFirstAncestor("AppFocusDev").Parent.Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateFakeEngineInterfaceModule = require(script.Parent.createFakeEngineInterface)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function buttons()
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Button = Instance.new("TextButton")
	Button.Parent = ScreenGui
	local Button1 = Instance.new("TextButton")
	Button1.Parent = ScreenGui
	
	return Button, Button1
end

local function countChanges(p1)
	-- upvalues: List (copy)
	local config = { count = 0 }
	local SelectionChangedConnection = p1.SelectionChanged:Connect(function()
		-- upvalues: config (copy)
		config.count += 1
	end)
	table.insert(List, function()
		-- upvalues: SelectionChangedConnection (copy)
		SelectionChangedConnection:Disconnect()
	end)
	
	return config
end

DescribeFunction("createFakeEngineInterface: a selection that leaves the DataModel", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), buttons (copy), countChanges (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("stays selected with no change by default", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), buttons (upval), countChanges (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local ButtonsResult = buttons()
		FakeEngineInterfaceModule.setSelection(ButtonsResult)
		local CountChangesResult = countChanges(FakeEngineInterfaceModule)
		ButtonsResult:Destroy()
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(ButtonsResult)
		ExpectFunction(CountChangesResult.count).toBe(0)
	end)
	
	for _, value in { "destroyed", "detached" } do
		ItFunction(`becomes nil with one change when {value}, with clearsRemovedSelection`, function()
			-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), buttons (upval), countChanges (upval), value (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
			local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({ shouldClearRemovedSelection = true })
			table.insert(List, FakeEngineInterfaceModule.destroy)
			local ButtonsResult = buttons()
			FakeEngineInterfaceModule.setSelection(ButtonsResult)
			local CountChangesResult = countChanges(FakeEngineInterfaceModule)
			
			if value == "destroyed" then
				ButtonsResult:Destroy()
			else
				ButtonsResult.Parent = nil
			end
			DeliverSignalsModule()
			ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBeNil()
			ExpectFunction(CountChangesResult.count).toBe(1)
		end)
	end
	ItFunction("does not clear a later selection when an earlier one is removed, with clearsRemovedSelection", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), buttons (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({ shouldClearRemovedSelection = true })
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local ButtonsResult, ButtonsResult2 = buttons()
		FakeEngineInterfaceModule.setSelection(ButtonsResult)
		FakeEngineInterfaceModule.setSelection(ButtonsResult2)
		ButtonsResult:Destroy()
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(ButtonsResult2)
	end)
end)
DescribeFunction("createFakeEngineInterface: a held key", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), ExpectFunction (copy)
	ItFunction("fires InputBegan now and InputEnded once on release, with the processed flag", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local List1 = {}
		local InputBeganConnection = FakeEngineInterfaceModule.InputBegan:Connect(function(Input, GameProcessed)
			-- upvalues: List1 (copy)
			table.insert(List1, `began {Input.KeyCode.Name} {GameProcessed}`)
		end)
		local InputEndedConnection = FakeEngineInterfaceModule.InputEnded:Connect(function(Input, GameProcessed)
			-- upvalues: List1 (copy)
			table.insert(List1, `ended {Input.KeyCode.Name} {GameProcessed}`)
		end)
		table.insert(List, function()
			-- upvalues: InputBeganConnection (copy), InputEndedConnection (copy)
			InputBeganConnection:Disconnect()
			InputEndedConnection:Disconnect()
		end)
		local HoldResult: () -> () = FakeEngineInterfaceModule.hold(Enum.KeyCode.ButtonSelect)
		ExpectFunction(List1).toEqual({ "began ButtonSelect false" })
		HoldResult()
		HoldResult()
		FakeEngineInterfaceModule.hold(Enum.KeyCode.ButtonSelect, nil, true)()
		ExpectFunction(List1).toEqual({
			"began ButtonSelect false",
			"ended ButtonSelect false",
			"began ButtonSelect true",
			"ended ButtonSelect true"
		})
	end)
end)
DescribeFunction("createFakeEngineInterface: where D-pad navigation can land", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), buttons (copy), ExpectFunction (copy)
	ItFunction("is every Selectable object under the root, never a SelectionGroup frame, with the engine's defaults", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), buttons (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local ButtonsResult, ButtonsResult2 = buttons()
		local Frame = Instance.new("Frame")
		Frame.SelectionGroup = true
		Frame.Parent = ButtonsResult.Parent
		local ImageButton = Instance.new("ImageButton")
		ImageButton.Parent = Frame
		ExpectFunction(ButtonsResult.Selectable).toBe(true)
		ExpectFunction(ImageButton.Selectable).toBe(true)
		ExpectFunction(Frame.Selectable).toBe(false)
		ExpectFunction(Instance.new("ScrollingFrame").Selectable).toBe(true)
		ExpectFunction(FakeEngineInterfaceModule.navigable(Frame)).toEqual({ ImageButton })
		ButtonsResult2.Selectable = false
		ImageButton.Selectable = false
		ExpectFunction(FakeEngineInterfaceModule.navigable(Frame)).toEqual({})
		Frame.Selectable = true
		ExpectFunction(FakeEngineInterfaceModule.navigable(Frame)).toEqual({ Frame })
	end)
end)
DescribeFunction("createFakeEngineInterface: selecting a container", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), buttons (copy), ExpectFunction (copy)
	ItFunction("picks the lowest SelectionOrder, tree order on ties", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), buttons (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local ButtonsResult, ButtonsResult2 = buttons()
		local Frame = Instance.new("Frame")
		Frame.Parent = ButtonsResult.Parent
		ButtonsResult.Parent = Frame
		ButtonsResult2.Parent = Frame
		ButtonsResult.SelectionOrder = 2
		ButtonsResult2.SelectionOrder = 1
		FakeEngineInterfaceModule.setSelection(Frame)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(ButtonsResult2)
		ButtonsResult2.SelectionOrder = 2
		FakeEngineInterfaceModule.setSelection(nil)
		FakeEngineInterfaceModule.setSelection(Frame)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(ButtonsResult)
	end)
end)

local function row(Enabled)
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(1000, 720)
	Frame.SelectionGroup = Enabled ~= false
	Frame.Parent = ScreenGui
	
	local function _(Name, XOffset)
		-- upvalues: Frame (copy)
		local Frame1 = Instance.new("Frame")
		Frame1.Name = Name
		Frame1.Selectable = true
		Frame1.Position = UDim2.fromOffset(XOffset, 187)
		Frame1.Size = UDim2.fromOffset(138, 82)
		Frame1.Parent = Frame
		
		return Frame1
	end
	
	local A = Instance.new("Frame")
	A.Name = "A"
	A.Selectable = true
	A.Position = UDim2.fromOffset(32, 187)
	A.Size = UDim2.fromOffset(138, 82)
	A.Parent = Frame
	local B = Instance.new("Frame")
	B.Name = "B"
	B.Selectable = true
	B.Position = UDim2.fromOffset(186, 187)
	B.Size = UDim2.fromOffset(138, 82)
	B.Parent = Frame
	local C = Instance.new("ImageButton")
	C.Name = "C"
	C.Position = UDim2.fromOffset(887, 667)
	C.Size = UDim2.fromOffset(100, 40)
	C.Parent = Frame
	
	return Frame, A, B, C
end

DescribeFunction("createFakeEngineInterface: a directional press", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), row (copy), ExpectFunction (copy), buttons (copy)
	ItFunction("ranks a button over an adjacent Selectable Frame, then the nearest", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local _, RowResult2, RowResult3, RowResult4 = row()
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult4)
		RowResult4.Selectable = false
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.DPadRight)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult3)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult3)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Left)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult2)
	end)
	ItFunction("moves only inside the selection's SelectionGroup", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local RowResult, RowResult2 = row()
		local Button = Instance.new("TextButton")
		Button.Position = UDim2.fromOffset(400, 187)
		Button.Parent = RowResult.Parent
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection().Parent).toBe(RowResult)
	end)
	ItFunction("leaves a SelectionGroup only in a direction whose SelectionBehavior is Escape (Stop holds, as Foundation's modal trap does)", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local RowResult, RowResult2 = row()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 720)
		Frame.SelectionGroup = true
		Frame.Parent = RowResult.Parent
		RowResult.Parent = Frame
		local Button = Instance.new("TextButton")
		Button.Position = UDim2.fromOffset(400, 187)
		Button.Parent = Frame
		RowResult:FindFirstChild("C").Selectable = false
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Button)
		RowResult.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection().Name).toBe("B")
	end)
	ItFunction("searches every selectable on screen once a move leaves all groups (Escape), never after Stop", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local RowResult, RowResult2 = row()
		local Button = Instance.new("TextButton")
		Button.Position = UDim2.fromOffset(400, 187)
		Button.Parent = RowResult.Parent
		RowResult:FindFirstChild("C").Selectable = false
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Button)
		RowResult.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection().Name).toBe("B")
		RowResult.SelectionGroup = false
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Button)
	end)
	ItFunction("never lands on a hidden object (it or an ancestor not Visible)", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local RowResult, RowResult2, RowResult3, RowResult4 = row()
		RowResult4.Visible = false
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult3)
		local Frame = Instance.new("Frame")
		Frame.Visible = false
		Frame.Parent = RowResult
		RowResult4.Visible = true
		RowResult4.Parent = Frame
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.navigate(Enum.KeyCode.Right)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult3)
		ExpectFunction(table.find(FakeEngineInterfaceModule.navigable(RowResult), RowResult4)).toBeNil()
	end)
	ItFunction("navigable skips an object under an ancestor that is not Interactable", function()
		-- upvalues: buttons (upval), CreateFakeEngineInterfaceModule (upval), List (upval), ExpectFunction (upval)
		local Parent = buttons().Parent
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local Frame = Instance.new("Frame")
		Frame.Parent = Parent
		local CanvasGroup = Instance.new("CanvasGroup")
		CanvasGroup.Parent = Frame
		local Button = Instance.new("TextButton")
		Button.Parent = CanvasGroup
		ExpectFunction(table.find(FakeEngineInterfaceModule.navigable(Frame), Button)).never.toBeNil()
		CanvasGroup.Interactable = false
		ExpectFunction(table.find(FakeEngineInterfaceModule.navigable(Frame), Button)).toBeNil()
		Button.Interactable = true
		ExpectFunction(table.find(FakeEngineInterfaceModule.navigable(Frame), Button)).toBeNil()
	end)
end)
DescribeFunction("createFakeEngineInterface: keyboard Return", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), row (copy), ExpectFunction (copy)
	ItFunction("activates the selected button on the release, once, and nothing else", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local _, RowResult2, _, RowResult4 = row()
		local List1 = {}
		local ActivatedConnection = FakeEngineInterfaceModule.Activated:Connect(function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, `activated {p1.Name}`)
		end)
		local InputEndedConnection = FakeEngineInterfaceModule.InputEnded:Connect(function(Input)
			-- upvalues: List1 (copy)
			table.insert(List1, `ended {Input.KeyCode.Name}`)
		end)
		table.insert(List, function()
			-- upvalues: ActivatedConnection (copy), InputEndedConnection (copy)
			ActivatedConnection:Disconnect()
			InputEndedConnection:Disconnect()
		end)
		FakeEngineInterfaceModule.setSelection(RowResult4)
		FakeEngineInterfaceModule.press(Enum.KeyCode.Return, Enum.UserInputType.Keyboard)
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.press(Enum.KeyCode.Return, Enum.UserInputType.Keyboard)
		ExpectFunction(List1).toEqual({ "ended Return", "activated C", "ended Return" })
	end)
end)
DescribeFunction("createFakeEngineInterface: gamepad A", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), row (copy), ExpectFunction (copy)
	ItFunction("activates the selected button on the release, once, as the keyboard Return does", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local _, RowResult2, _, RowResult4 = row()
		local List1 = {}
		local ActivatedConnection = FakeEngineInterfaceModule.Activated:Connect(function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, `activated {p1.Name}`)
		end)
		local InputEndedConnection = FakeEngineInterfaceModule.InputEnded:Connect(function(Input)
			-- upvalues: List1 (copy)
			table.insert(List1, `ended {Input.KeyCode.Name}`)
		end)
		table.insert(List, function()
			-- upvalues: ActivatedConnection (copy), InputEndedConnection (copy)
			ActivatedConnection:Disconnect()
			InputEndedConnection:Disconnect()
		end)
		FakeEngineInterfaceModule.setSelection(RowResult4)
		FakeEngineInterfaceModule.press(Enum.KeyCode.ButtonA, Enum.UserInputType.Gamepad1)
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.press(Enum.KeyCode.ButtonA, Enum.UserInputType.Gamepad1)
		ExpectFunction(List1).toEqual({ "ended ButtonA", "activated C", "ended ButtonA" })
	end)
end)
DescribeFunction("createFakeEngineInterface: a re-hosted object", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), row (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("is back in its parent when its DescendantRemoving arrives (deferred signals)", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), row (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local RowResult, RowResult2 = row()
		local List1 = {}
		local DescendantRemovingConnection = RowResult.DescendantRemoving:Connect(function(Descendant)
			-- upvalues: RowResult2 (copy), List1 (copy)
			if Descendant == RowResult2 then
				table.insert(List1, Descendant.Parent)
			end
		end)
		table.insert(List, function()
			-- upvalues: DescendantRemovingConnection (copy)
			DescendantRemovingConnection:Disconnect()
		end)
		FakeEngineInterfaceModule.setSelection(RowResult2)
		FakeEngineInterfaceModule.rehost(RowResult2)
		DeliverSignalsModule()
		ExpectFunction(List1).toEqual({ RowResult })
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(RowResult2)
	end)
end)
DescribeFunction("createFakeEngineInterface: a NextSelection link", function()
	-- upvalues: List (copy), CreateFakeEngineInterfaceModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function linked(p1)
		-- upvalues: List (upval), CreateFakeEngineInterfaceModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 100)
		Button.Parent = ScreenGui
		local Button1 = Instance.new("TextButton")
		Button1.Position = UDim2.fromOffset(200, 0)
		Button1.Size = UDim2.fromOffset(100, 100)
		Button1.Parent = ScreenGui
		local Frame = Instance.new("Frame")
		Frame.Position = UDim2.fromOffset(500, 0)
		Frame.Size = UDim2.fromOffset(100, 100)
		Frame.Parent = ScreenGui
		local Button2 = Instance.new("TextButton")
		Button2.Size = UDim2.fromOffset(100, 100)
		Button2.Position = if p1 then UDim2.fromOffset(0, 0) else UDim2.fromOffset(560, 200)
		Button2.Parent = if p1 then Frame else ScreenGui
		Button.NextSelectionRight = Frame
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		FakeEngineInterfaceModule.setSelection(Button)
		
		return FakeEngineInterfaceModule, Button, Button2, Frame
	end
	
	ItFunction("lands on a Selectable control inside a non-Selectable target", function()
		-- upvalues: linked (copy), ExpectFunction (upval)
		local LinkedResult, _, LinkedResult3 = linked(true)
		LinkedResult.navigate(Enum.KeyCode.Right)
		ExpectFunction(LinkedResult.getSelection()).toBe(LinkedResult3)
	end)
	ItFunction("re-picks the closest Selectable object when the target holds none", function()
		-- upvalues: linked (copy), ExpectFunction (upval)
		local LinkedResult, _, LinkedResult3 = linked(false)
		LinkedResult.navigate(Enum.KeyCode.Right)
		ExpectFunction(LinkedResult.getSelection()).toBe(LinkedResult3)
	end)
	ItFunction("re-picks a visible control, never a hidden one, inside a linked container", function()
		-- upvalues: linked (copy), ExpectFunction (upval)
		local LinkedResult, _, LinkedResult3, LinkedResult4 = linked(true)
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(50, 50)
		Button.Visible = false
		Button.Parent = LinkedResult4
		LinkedResult3.Parent = nil
		LinkedResult3.Parent = LinkedResult4
		LinkedResult.navigate(Enum.KeyCode.Right)
		ExpectFunction(LinkedResult.getSelection()).toBe(LinkedResult3)
	end)
	ItFunction("ignores a link to a hidden object", function()
		-- upvalues: linked (copy), ExpectFunction (upval)
		local LinkedResult, LinkedResult2, LinkedResult3, LinkedResult4 = linked(true)
		LinkedResult4.Visible = false
		LinkedResult.navigate(Enum.KeyCode.Right)
		ExpectFunction(LinkedResult.getSelection()).never.toBe(LinkedResult3)
		ExpectFunction(LinkedResult.getSelection()).never.toBe(LinkedResult2)
	end)
end)

local function scroller()
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.fromOffset(100, 100)
	ScrollFrame.CanvasSize = UDim2.fromOffset(100, 1000)
	ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
	ScrollFrame.Parent = ScreenGui
	
	local function _(YOffset)
		-- upvalues: ScrollFrame (copy)
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 20)
		Button.Position = UDim2.fromOffset(0, YOffset)
		Button.Parent = ScrollFrame
		
		return Button
	end
	
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(100, 20)
	Button.Position = UDim2.fromOffset(0, 0)
	Button.Parent = ScrollFrame
	local Button1 = Instance.new("TextButton")
	Button1.Size = UDim2.fromOffset(100, 20)
	Button1.Position = UDim2.fromOffset(0, 40)
	Button1.Parent = ScrollFrame
	local Button2 = Instance.new("TextButton")
	Button2.Size = UDim2.fromOffset(100, 20)
	Button2.Position = UDim2.fromOffset(0, 500)
	Button2.Parent = ScrollFrame
	
	return ScrollFrame, Button, Button1, Button2
end

DescribeFunction("createFakeEngineInterface: selection auto-scroll", function()
	-- upvalues: ItFunction (copy), CreateFakeEngineInterfaceModule (copy), List (copy), scroller (copy), ExpectFunction (copy)
	ItFunction("moves the selection's ScrollingFrame only as far as shows it, and leaves a selection already in the window", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), scroller (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({ autoScrollsSelection = true })
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local ScrollerResult, ScrollerResult2, ScrollerResult3, ScrollerResult4 = scroller()
		FakeEngineInterfaceModule.setSelection(ScrollerResult3)
		ExpectFunction(ScrollerResult.CanvasPosition.Y).toBe(0)
		FakeEngineInterfaceModule.setSelection(ScrollerResult4)
		ExpectFunction(ScrollerResult.CanvasPosition.Y).toBe(ScrollerResult4.Position.Y.Offset + ScrollerResult4.Size.Y.Offset - ScrollerResult.AbsoluteWindowSize.Y)
		FakeEngineInterfaceModule.setSelection(ScrollerResult2)
		ExpectFunction(ScrollerResult.CanvasPosition.Y).toBe(ScrollerResult2.Position.Y.Offset)
	end)
	ItFunction("leaves the canvas where it is unless asked", function()
		-- upvalues: CreateFakeEngineInterfaceModule (upval), List (upval), scroller (upval), ExpectFunction (upval)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local ScrollerResult, _, _, ScrollerResult4 = scroller()
		FakeEngineInterfaceModule.setSelection(ScrollerResult4)
		ExpectFunction(ScrollerResult.CanvasPosition.Y).toBe(0)
	end)
end)