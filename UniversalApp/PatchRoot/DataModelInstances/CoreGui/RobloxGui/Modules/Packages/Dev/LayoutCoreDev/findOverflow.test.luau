local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FindOverflowModule = require(script.Parent.findOverflow)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function mount()
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.Size = UDim2.fromOffset(400, 300)
	Root.Parent = ScreenGui
	
	return Root
end

local function _(Parent, Name, Size, p1)
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.Size = Size
	Frame.Position = p1 or UDim2.new()
	Frame.Parent = Parent
	
	return Frame
end

local _ = function(Parent, Text, XOffset)
	local Label = Instance.new("TextLabel")
	Label.Name = "Label"
	Label.Size = UDim2.fromOffset(XOffset, 20)
	Label.TextSize = 14
	Label.Text = Text
	Label.Parent = Parent
	
	return Label
end

DescribeFunction("engine behaviors findOverflow relies on", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), WaitUntilModule (copy), FindOverflowModule (copy)
	ItFunction("places UIGridLayout cells and re-places them when the parent resizes", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		local GridLayout = Instance.new("UIGridLayout")
		GridLayout.CellSize = UDim2.new(0.5, -5, 0, 50)
		GridLayout.CellPadding = UDim2.fromOffset(10, 10)
		GridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		GridLayout.Parent = MountResult
		local Frames = {}
		
		for i = 1, 3 do
			local CellName: string = `Cell{i}`
			local _UDim2, UDim22 = UDim2.new()
			local Frame = Instance.new("Frame")
			Frame.Name = CellName
			Frame.Size = _UDim2
			Frame.Position = UDim22 or UDim2.new()
			Frame.Parent = MountResult
			Frames[i] = Frame
			Frames[i].LayoutOrder = i
		end
		ExpectFunction(Frames[2].AbsolutePosition).toEqual(Vector2.new(205, 0))
		ExpectFunction(Frames[3].AbsolutePosition).toEqual(Vector2.new(0, 60))
		MountResult.Size = UDim2.fromOffset(200, 300)
		ExpectFunction(Frames[2].AbsoluteSize).toEqual(Vector2.new(95, 50))
	end)
	ItFunction("computes TextFits and TextBounds with loaded font metrics, and fails to fetch a missing family", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(50, 20)
		Label.TextSize = 14
		Label.Text = "A label far longer than fifty pixels"
		Label.Parent = MountResult
		local _UDim2, UDim22 = UDim2.fromOffset(300, 20)
		local Other = Instance.new("Frame")
		Other.Name = "Other"
		Other.Size = _UDim2
		Other.Position = UDim22 or UDim2.new()
		Other.Parent = MountResult
		local Label1 = Instance.new("TextLabel")
		Label1.Name = "Label"
		Label1.Size = UDim2.fromOffset(300, 20)
		Label1.TextSize = 14
		Label1.Text = "short"
		Label1.Parent = Other
		ExpectFunction(Label.TextFits).toBe(false)
		ExpectFunction(Label1.TextFits).toBe(true)
		ExpectFunction(Label1.TextBounds.X < Label.TextBounds.X and Label1.TextBounds.X > 0).toBe(true)
		
		local function fetch(Family)
			local v1 = nil
			game:GetService("ContentProvider"):PreloadAsync({ Family }, function(_, p1)
				-- upvalues: v1 (ref)
				v1 = p1
			end)
			
			return v1
		end
		
		ExpectFunction((fetch(Label1.FontFace.Family))).toBe(Enum.AssetFetchStatus.Success)
		ExpectFunction((fetch("rbxasset://fonts/families/NotInTheTestEngine.json"))).toBe(Enum.AssetFetchStatus.Failure)
	end)
	ItFunction("applies StyleRule properties without changing the property read (GetStyled reads them)", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local StyleSheet = Instance.new("StyleSheet")
		StyleSheet.Parent = MountResult.Parent
		local StyleRule = Instance.new("StyleRule")
		StyleRule.Selector = ".truncate"
		StyleRule:SetProperty("TextTruncate", Enum.TextTruncate.AtEnd)
		StyleRule.Parent = StyleSheet
		local StyleLink = Instance.new("StyleLink")
		StyleLink.StyleSheet = StyleSheet
		StyleLink.Parent = MountResult.Parent
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(50, 20)
		Label.TextSize = 14
		Label.Text = "A label far longer than fifty pixels"
		Label.Parent = MountResult
		Label:AddTag("truncate")
		WaitUntilModule(function(): boolean
			-- upvalues: Label (copy)
			return Label:GetStyled("TextTruncate") == Enum.TextTruncate.AtEnd
		end, "the style sheet applied to the label")
		ExpectFunction(Label.TextTruncate).toBe(Enum.TextTruncate.None)
		ExpectFunction(Label:GetStyled("TextTruncate")).toBe(Enum.TextTruncate.AtEnd)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
	end)
	ItFunction("reports AbsoluteSize unrotated", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromOffset(100, 10)
		local Bar = Instance.new("Frame")
		Bar.Name = "Bar"
		Bar.Size = _UDim2
		Bar.Position = UDim22 or UDim2.new()
		Bar.Parent = MountResult
		Bar.Rotation = 90
		ExpectFunction(Bar.AbsoluteSize).toEqual(Vector2.new(100, 10))
		ExpectFunction(Bar.AbsoluteRotation).toBe(90)
	end)
end)
DescribeFunction("findOverflow", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), FindOverflowModule (copy), WaitUntilModule (copy)
	ItFunction("returns nothing for a tree that fits", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromScale(1, 1)
		local List = Instance.new("Frame")
		List.Name = "List"
		List.Size = _UDim2
		List.Position = UDim22 or UDim2.new()
		List.Parent = MountResult
		Instance.new("UIListLayout").Parent = List
		local _UDim2_1, UDim22_1 = UDim2.new(1, 0, 0, 40)
		local A = Instance.new("Frame")
		A.Name = "A"
		A.Size = _UDim2_1
		A.Position = UDim22_1 or UDim2.new()
		A.Parent = List
		local _UDim2_2, UDim22_2 = UDim2.new(1, 0, 0, 40)
		local B = Instance.new("Frame")
		B.Name = "B"
		B.Size = _UDim2_2
		B.Position = UDim22_2 or UDim2.new()
		B.Parent = List
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(200, 20)
		Label.TextSize = 14
		Label.Text = "fits"
		Label.Parent = List
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
	end)
	ItFunction("reports a child leaving its parent", function()
		-- upvalues: mount (upval), FindOverflowModule (upval), ExpectFunction (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromOffset(500, 20)
		local Wide = Instance.new("Frame")
		Wide.Name = "Wide"
		Wide.Size = _UDim2
		Wide.Position = UDim22 or UDim2.new()
		Wide.Parent = MountResult
		local OverflowModule = FindOverflowModule(MountResult)
		ExpectFunction(#OverflowModule).toBe(1)
		ExpectFunction(OverflowModule[1]).toMatchObject({ path = "Root/Wide", kind = "overflow" })
		ExpectFunction(OverflowModule[1].rect).toEqual(Rect.new(0, 0, 500, 20))
		ExpectFunction(OverflowModule[1].parentRect).toEqual(Rect.new(0, 0, 400, 300))
	end)
	ItFunction("reports overlapping siblings under a layout, not a deliberate stack without one", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromScale(1, 0.5)
		local Grid = Instance.new("Frame")
		Grid.Name = "Grid"
		Grid.Size = _UDim2
		Grid.Position = UDim22 or UDim2.new()
		Grid.Parent = MountResult
		local GridLayout = Instance.new("UIGridLayout")
		GridLayout.CellSize = UDim2.fromOffset(100, 50)
		GridLayout.CellPadding = UDim2.fromOffset(-20, 0)
		GridLayout.Parent = Grid
		local _UDim2_1, UDim22_1 = UDim2.new()
		local Left = Instance.new("Frame")
		Left.Name = "Left"
		Left.Size = _UDim2_1
		Left.Position = UDim22_1 or UDim2.new()
		Left.Parent = Grid
		local _UDim2_2, UDim22_2 = UDim2.new()
		local Right = Instance.new("Frame")
		Right.Name = "Right"
		Right.Size = _UDim2_2
		Right.Position = UDim22_2 or UDim2.new()
		Right.Parent = Grid
		local _UDim2_3 = UDim2.fromScale(0, 0.5)
		local Stack = Instance.new("Frame")
		Stack.Name = "Stack"
		Stack.Size = UDim2.fromScale(1, 0.5)
		Stack.Position = _UDim2_3 or UDim2.new()
		Stack.Parent = MountResult
		local _UDim2_4, UDim22_3 = UDim2.fromOffset(50, 50)
		local Back = Instance.new("Frame")
		Back.Name = "Back"
		Back.Size = _UDim2_4
		Back.Position = UDim22_3 or UDim2.new()
		Back.Parent = Stack
		local _UDim2_5 = UDim2.fromOffset(10, 10)
		local Front = Instance.new("Frame")
		Front.Name = "Front"
		Front.Size = UDim2.fromOffset(50, 50)
		Front.Position = _UDim2_5 or UDim2.new()
		Front.Parent = Stack
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({
				kind = "overlap",
				path = "Root/Grid/Left",
				other = "Root/Grid/Right"
			})
		})
	end)
	ItFunction("reports text that neither fits nor truncates", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(50, 20)
		Label.TextSize = 14
		Label.Text = "A label far longer than fifty pixels"
		Label.Parent = MountResult
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Label", kind = "text" })
		})
		Label.TextTruncate = Enum.TextTruncate.AtEnd
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Label.TextTruncate = Enum.TextTruncate.None
		Label.FontFace = Font.new("rbxasset://fonts/families/NotInTheTestEngine.json")
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
	end)
	ItFunction("reports a wrapped label cut off vertically, and not one whose wrapped text fits", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local Repeated = string.rep("word ", 12)
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(100, 20)
		Label.TextSize = 14
		Label.Text = Repeated
		Label.Parent = MountResult
		Label.Size = UDim2.fromOffset(100, 40)
		Label.TextWrapped = true
		Label.TextYAlignment = Enum.TextYAlignment.Top
		ExpectFunction(Label.TextFits).toBe(false)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Label", kind = "text" })
		})
		Label.Size = UDim2.fromOffset(100, 200)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Label.Size = UDim2.fromOffset(100, 40)
		Label.TextWrapped = false
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Label", kind = "text" })
		})
	end)
	ItFunction("measures a wrapped label as the user sees it: styled wrap, padding and an ancestor's scale", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local StyleSheet = Instance.new("StyleSheet")
		StyleSheet.Parent = MountResult.Parent
		local StyleRule = Instance.new("StyleRule")
		StyleRule.Selector = ".wrap"
		StyleRule:SetProperty("TextWrapped", true)
		StyleRule.Parent = StyleSheet
		local StyleLink = Instance.new("StyleLink")
		StyleLink.StyleSheet = StyleSheet
		StyleLink.Parent = MountResult.Parent
		local Repeated = string.rep("word ", 12)
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(100, 20)
		Label.TextSize = 14
		Label.Text = Repeated
		Label.Parent = MountResult
		Label.Size = UDim2.fromOffset(100, 40)
		Label.TextYAlignment = Enum.TextYAlignment.Top
		Label:AddTag("wrap")
		WaitUntilModule(function(): boolean
			-- upvalues: Label (copy)
			return Label:GetStyled("TextWrapped") == true
		end, "the style sheet applied to the label")
		ExpectFunction(Label.TextWrapped).toBe(false)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Label", kind = "text" })
		})
		Label:Destroy()
		local Label1 = Instance.new("TextLabel")
		Label1.Name = "Label"
		Label1.Size = UDim2.fromOffset(100, 20)
		Label1.TextSize = 14
		Label1.Text = "word word word"
		Label1.Parent = MountResult
		Label1.Size = UDim2.fromOffset(100, 50)
		Label1.TextWrapped = true
		Label1.TextYAlignment = Enum.TextYAlignment.Top
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		local Padding = Instance.new("UIPadding")
		Padding.PaddingLeft = UDim.new(0, 30)
		Padding.PaddingRight = UDim.new(0, 30)
		Padding.Parent = Label1
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Label", kind = "text" })
		})
		Label1:Destroy()
		local _UDim2, UDim22 = UDim2.fromOffset(100, 35)
		local Scaler = Instance.new("Frame")
		Scaler.Name = "Scaler"
		Scaler.Size = _UDim2
		Scaler.Position = UDim22 or UDim2.new()
		Scaler.Parent = MountResult
		local Repeated1 = string.rep("word ", 12)
		local Label2 = Instance.new("TextLabel")
		Label2.Name = "Label"
		Label2.Size = UDim2.fromOffset(100, 20)
		Label2.TextSize = 14
		Label2.Text = Repeated1
		Label2.Parent = Scaler
		Label2.Size = UDim2.fromOffset(100, 35)
		Label2.TextWrapped = true
		Label2.TextYAlignment = Enum.TextYAlignment.Top
		local Scale = Instance.new("UIScale")
		Scale.Scale = 2
		Scale.Parent = Scaler
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Scaler/Label", kind = "text" })
		})
	end)
	ItFunction("measures a label that cannot be cloned without throwing", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local Repeated = string.rep("word ", 12)
		local Label = Instance.new("TextLabel")
		Label.Name = "Label"
		Label.Size = UDim2.fromOffset(100, 20)
		Label.TextSize = 14
		Label.Text = Repeated
		Label.Parent = MountResult
		Label.Size = UDim2.fromOffset(100, 40)
		Label.TextWrapped = true
		Label.Archivable = false
		ExpectFunction(function()
			-- upvalues: FindOverflowModule (upval), MountResult (copy)
			FindOverflowModule(MountResult)
		end).never.toThrow()
	end)
	ItFunction("exempts invisible subtrees, options.exempt and a clipping parent's children", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromOffset(500, 20)
		local Hidden = Instance.new("Frame")
		Hidden.Name = "Hidden"
		Hidden.Size = _UDim2
		Hidden.Position = UDim22 or UDim2.new()
		Hidden.Parent = MountResult
		Hidden.Visible = false
		local _UDim2_1, UDim22_1 = UDim2.fromScale(1, 1)
		local Overlay = Instance.new("Frame")
		Overlay.Name = "Overlay"
		Overlay.Size = _UDim2_1
		Overlay.Position = UDim22_1 or UDim2.new()
		Overlay.Parent = MountResult
		local _UDim2_2, UDim22_2 = UDim2.fromOffset(600, 4)
		local Arrow = Instance.new("Frame")
		Arrow.Name = "Arrow"
		Arrow.Size = _UDim2_2
		Arrow.Position = UDim22_2 or UDim2.new()
		Arrow.Parent = Overlay
		local _UDim2_3, UDim22_3 = UDim2.fromScale(1, 1)
		local Clip = Instance.new("Frame")
		Clip.Name = "Clip"
		Clip.Size = _UDim2_3
		Clip.Position = UDim22_3 or UDim2.new()
		Clip.Parent = MountResult
		Clip.ClipsDescendants = true
		local _UDim2_4, UDim22_4 = UDim2.fromOffset(600, 4)
		local Clipped = Instance.new("Frame")
		Clipped.Name = "Clipped"
		Clipped.Size = _UDim2_4
		Clipped.Position = UDim22_4 or UDim2.new()
		Clipped.Parent = Clip
		ExpectFunction(FindOverflowModule(MountResult, { exempt = { Overlay } })).toEqual({})
		Clip.Size = UDim2.fromOffset(500, 10)
		local _UDim2_5, UDim22_5 = UDim2.fromOffset(600, 40)
		local Inner = Instance.new("Frame")
		Inner.Name = "Inner"
		Inner.Size = _UDim2_5
		Inner.Position = UDim22_5 or UDim2.new()
		Inner.Parent = Clipped
		ExpectFunction(FindOverflowModule(MountResult, { exempt = { Overlay } })).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Clip", kind = "overflow" }),
			ExpectFunction.objectContaining({ path = "Root/Clip/Clipped/Inner", kind = "overflow" })
		})
	end)
	ItFunction("measures what the user sees: not a transparent pad, a faded group, a shadow's halo, or a scrim as large as the clipping root", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(0, 50)
		local Row = Instance.new("Frame")
		Row.Name = "Row"
		Row.Size = UDim2.fromOffset(200, 32)
		Row.Position = _UDim2 or UDim2.new()
		Row.Parent = MountResult
		Row.BackgroundTransparency = 1
		local _UDim21 = UDim2.fromOffset(0, -4)
		local Pad = Instance.new("Frame")
		Pad.Name = "Pad"
		Pad.Size = UDim2.fromOffset(200, 40)
		Pad.Position = _UDim21 or UDim2.new()
		Pad.Parent = Row
		Pad.BackgroundTransparency = 1
		local _UDim22, UDim22 = UDim2.fromOffset(40, 40)
		local Button = Instance.new("Frame")
		Button.Name = "Button"
		Button.Size = _UDim22
		Button.Position = UDim22 or UDim2.new()
		Button.Parent = Pad
		local Faded = Instance.new("CanvasGroup")
		Faded.Name = "Faded"
		Faded.Size = UDim2.fromOffset(500, 10)
		Faded.GroupTransparency = 1
		Faded.Parent = MountResult
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Button.Position = UDim2.fromOffset(180, 0)
		Pad.BackgroundTransparency = 0
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Row/Pad/Button", kind = "overflow" })
		})
		Pad.Visible = false
		MountResult.ClipsDescendants = true
		local _UDim2_1, UDim22_1 = UDim2.fromScale(1, 1)
		local Overlay = Instance.new("Frame")
		Overlay.Name = "Overlay"
		Overlay.Size = _UDim2_1
		Overlay.Position = UDim22_1 or UDim2.new()
		Overlay.Parent = MountResult
		local _UDim2_2, UDim22_2 = UDim2.fromScale(1, 1)
		local Scrim = Instance.new("Frame")
		Scrim.Name = "Scrim"
		Scrim.Size = _UDim2_2
		Scrim.Position = UDim22_2 or UDim2.new()
		Scrim.Parent = Overlay
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		local _UDim2_3 = UDim2.fromOffset(100, 100)
		local Card = Instance.new("Frame")
		Card.Name = "Card"
		Card.Size = UDim2.fromOffset(100, 60)
		Card.Position = _UDim2_3 or UDim2.new()
		Card.Parent = MountResult
		local Shadow = Instance.new("ImageLabel")
		Shadow.Name = "Shadow"
		Shadow.Size = UDim2.fromOffset(120, 80)
		Shadow.Position = UDim2.fromOffset(-10, -10)
		Shadow.ZIndex = 1
		Shadow.Parent = Card
		local _UDim2_4, UDim22_3 = UDim2.fromScale(1, 1)
		local Sheet = Instance.new("Frame")
		Sheet.Name = "Sheet"
		Sheet.Size = _UDim2_4
		Sheet.Position = UDim22_3 or UDim2.new()
		Sheet.Parent = Card
		Sheet.ZIndex = 2
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Sheet.Visible = false
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Card/Shadow", kind = "overflow" })
		})
	end)
	ItFunction("exempts a scroller's content along its scrolling axis only", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local Scroller = Instance.new("ScrollingFrame")
		Scroller.Name = "Scroller"
		Scroller.Size = UDim2.fromScale(1, 1)
		Scroller.ScrollingDirection = Enum.ScrollingDirection.Y
		Scroller.CanvasSize = UDim2.fromOffset(0, 1000)
		Scroller.Parent = MountResult
		local _UDim2, UDim22 = UDim2.new(1, 0, 0, 1000)
		local Tall = Instance.new("Frame")
		Tall.Name = "Tall"
		Tall.Size = _UDim2
		Tall.Position = UDim22 or UDim2.new()
		Tall.Parent = Scroller
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Tall.Size = UDim2.fromOffset(600, 1000)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Scroller/Tall", kind = "overflow" })
		})
	end)
	ItFunction("checks against the nearest painted ancestor, skipping an unpainted wrapper", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2, UDim22 = UDim2.fromOffset(100, 100)
		local Parent = Instance.new("Frame")
		Parent.Name = "Parent"
		Parent.Size = _UDim2
		Parent.Position = UDim22 or UDim2.new()
		Parent.Parent = MountResult
		local _UDim2_1 = UDim2.fromOffset(80, 0)
		local Wrapper = Instance.new("Frame")
		Wrapper.Name = "Wrapper"
		Wrapper.Size = UDim2.fromOffset(100, 100)
		Wrapper.Position = _UDim2_1 or UDim2.new()
		Wrapper.Parent = Parent
		Wrapper.BackgroundTransparency = 1
		local _UDim2_2, UDim22_1 = UDim2.fromScale(1, 1)
		local Content = Instance.new("Frame")
		Content.Name = "Content"
		Content.Size = _UDim2_2
		Content.Position = UDim22_1 or UDim2.new()
		Content.Parent = Wrapper
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Parent/Wrapper/Content", kind = "overflow" })
		})
	end)
	ItFunction("treats an object crossing a clipping root's edge as a hit, a scrim and a scrolled carousel as none", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		MountResult.ClipsDescendants = true
		local _UDim2, UDim22 = UDim2.fromScale(1, 1)
		local Scrim = Instance.new("Frame")
		Scrim.Name = "Scrim"
		Scrim.Size = _UDim2
		Scrim.Position = UDim22 or UDim2.new()
		Scrim.Parent = MountResult
		local Carousel = Instance.new("ScrollingFrame")
		Carousel.Name = "Carousel"
		Carousel.Size = UDim2.fromOffset(400, 60)
		Carousel.ScrollingDirection = Enum.ScrollingDirection.X
		Carousel.CanvasSize = UDim2.fromOffset(1200, 0)
		Carousel.Parent = MountResult
		Carousel.CanvasPosition = Vector2.new(100, 0)
		local _UDim2_1 = UDim2.fromOffset(450, 0)
		local Item = Instance.new("Frame")
		Item.Name = "Item"
		Item.Size = UDim2.fromOffset(100, 50)
		Item.Position = _UDim2_1 or UDim2.new()
		Item.Parent = Carousel
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		local _UDim2_2 = UDim2.fromOffset(380, 200)
		local Small = Instance.new("Frame")
		Small.Name = "Small"
		Small.Size = UDim2.fromOffset(50, 50)
		Small.Position = _UDim2_2 or UDim2.new()
		Small.Parent = MountResult
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Small", kind = "overflow" })
		})
	end)
	ItFunction("skips an object wholly off the screen (chrome slid away), not one crossing the screen's edge", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(0, 300)
		local Bar = Instance.new("Frame")
		Bar.Name = "Bar"
		Bar.Size = UDim2.fromOffset(400, 60)
		Bar.Position = _UDim2 or UDim2.new()
		Bar.Parent = MountResult
		local _UDim21, UDim22 = UDim2.fromOffset(100, 60)
		local Tab = Instance.new("Frame")
		Tab.Name = "Tab"
		Tab.Size = _UDim21
		Tab.Position = UDim22 or UDim2.new()
		Tab.Parent = Bar
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		Bar.Position = UDim2.fromOffset(0, 270)
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Bar", kind = "overflow" })
		})
	end)
	ItFunction("checks a hairline that is on the screen", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(0, 100)
		local Line = Instance.new("Frame")
		Line.Name = "Line"
		Line.Size = UDim2.fromOffset(400, 1)
		Line.Position = _UDim2 or UDim2.new()
		Line.Parent = MountResult
		local _UDim21, UDim22 = UDim2.fromOffset(500, 1)
		local Mark = Instance.new("Frame")
		Mark.Name = "Mark"
		Mark.Size = _UDim21
		Mark.Position = UDim22 or UDim2.new()
		Mark.Parent = Line
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Line/Mark", kind = "overflow" })
		})
	end)
	ItFunction("skips the whole subtree of an object wholly off the screen", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(0, 300)
		local Bar = Instance.new("Frame")
		Bar.Name = "Bar"
		Bar.Size = UDim2.fromOffset(400, 60)
		Bar.Position = _UDim2 or UDim2.new()
		Bar.Parent = MountResult
		local _UDim21, UDim22 = UDim2.fromOffset(500, 60)
		local Tab = Instance.new("Frame")
		Tab.Name = "Tab"
		Tab.Size = _UDim21
		Tab.Position = UDim22 or UDim2.new()
		Tab.Parent = Bar
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
	end)
	ItFunction("reports a child wholly outside its container when the root is not the screen", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(0, 250)
		local Container = Instance.new("Frame")
		Container.Name = "Container"
		Container.Size = UDim2.fromOffset(100, 50)
		Container.Position = _UDim2 or UDim2.new()
		Container.Parent = MountResult
		local _UDim21 = UDim2.fromOffset(0, 60)
		local Pushed = Instance.new("Frame")
		Pushed.Name = "Pushed"
		Pushed.Size = UDim2.fromOffset(50, 20)
		Pushed.Position = _UDim21 or UDim2.new()
		Pushed.Parent = Container
		ExpectFunction(FindOverflowModule(Container)).toEqual({
			ExpectFunction.objectContaining({ path = "Container/Pushed", kind = "overflow" })
		})
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
		ExpectFunction(FindOverflowModule(MountResult, { isScreen = false })).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Container/Pushed", kind = "overflow" })
		})
	end)
	ItFunction("exempts an oversized leaf backdrop of a clipping root", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		MountResult.ClipsDescendants = true
		local _UDim2 = UDim2.fromScale(-1, -1)
		local Backdrop = Instance.new("Frame")
		Backdrop.Name = "Backdrop"
		Backdrop.Size = UDim2.fromScale(3, 3)
		Backdrop.Position = _UDim2 or UDim2.new()
		Backdrop.Parent = MountResult
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({})
	end)
	ItFunction("treats a frame with content wider than a clipping root as a hit", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindOverflowModule (upval)
		local MountResult = mount()
		MountResult.ClipsDescendants = true
		local _UDim2, UDim22 = UDim2.new(1, 100, 1, 0)
		local Page = Instance.new("Frame")
		Page.Name = "Page"
		Page.Size = _UDim2
		Page.Position = UDim22 or UDim2.new()
		Page.Parent = MountResult
		local _UDim2_1, UDim22_1 = UDim2.fromOffset(50, 50)
		local Content = Instance.new("Frame")
		Content.Name = "Content"
		Content.Size = _UDim2_1
		Content.Position = UDim22_1 or UDim2.new()
		Content.Parent = Page
		ExpectFunction(FindOverflowModule(MountResult)).toEqual({
			ExpectFunction.objectContaining({ path = "Root/Page", kind = "overflow" })
		})
	end)
end)
DescribeFunction("a Foundation Slider's knob", function()
	-- upvalues: mount (copy), ItFunction (copy), ExpectFunction (copy), FindOverflowModule (copy)
	local function mountSlider(XOffset: number, XOffset1)
		-- upvalues: mount (upval)
		local MountResult = mount()
		local _UDim2 = UDim2.fromOffset(10, 10)
		local Row = Instance.new("Frame")
		Row.Name = "Row"
		Row.Size = UDim2.fromOffset(300, 60)
		Row.Position = _UDim2 or UDim2.new()
		Row.Parent = MountResult
		local _UDim21 = UDim2.fromOffset(XOffset, 0)
		local Slider = Instance.new("Frame")
		Slider.Name = "Slider"
		Slider.Size = UDim2.new(1, XOffset * -2, 0, 40)
		Slider.Position = _UDim21 or UDim2.new()
		Slider.Parent = Row
		Slider.BackgroundTransparency = 1
		local _UDim22 = UDim2.fromOffset(0, 15)
		local Bar = Instance.new("Frame")
		Bar.Name = "Bar"
		Bar.Size = UDim2.new(1, 0, 0, 10)
		Bar.Position = _UDim22 or UDim2.new()
		Bar.Parent = Slider
		local _UDim23, UDim22 = UDim2.fromScale(1, 1)
		local Fill = Instance.new("Frame")
		Fill.Name = "Fill"
		Fill.Size = _UDim23
		Fill.Position = UDim22 or UDim2.new()
		Fill.Parent = Bar
		local _UDim2_1 = UDim2.new(1, XOffset1, 0.5, 0)
		local Knob = Instance.new("Frame")
		Knob.Name = "Knob"
		Knob.Size = UDim2.fromOffset(22, 22)
		Knob.Position = _UDim2_1 or UDim2.new()
		Knob.Parent = Fill
		Knob.AnchorPoint = Vector2.new(0.5, 0.5)
		Knob.BackgroundTransparency = 1
		local _UDim2_2, UDim22_1 = UDim2.fromScale(1, 1)
		local Icon = Instance.new("Frame")
		Icon.Name = "Icon"
		Icon.Size = _UDim2_2
		Icon.Position = UDim22_1 or UDim2.new()
		Icon.Parent = Knob
		
		return MountResult
	end
	
	ItFunction("may sit outside its track by half its own width, inside the row that holds the slider", function()
		-- upvalues: ExpectFunction (upval), FindOverflowModule (upval), mountSlider (copy)
		ExpectFunction(FindOverflowModule((mountSlider(11, 0)))).toEqual({})
	end)
	ItFunction("is a hit when it sits past half its own width outside the track", function()
		-- upvalues: FindOverflowModule (upval), mountSlider (copy), ExpectFunction (upval)
		local OverflowModule = FindOverflowModule((mountSlider(22, 6)))
		ExpectFunction(#OverflowModule > 0).toBe(true)
		ExpectFunction(OverflowModule[1].path).toBe("Root/Row/Slider/Bar/Fill/Knob/Icon")
	end)
	ItFunction("is a hit when it leaves the row that holds the slider", function()
		-- upvalues: FindOverflowModule (upval), mountSlider (copy), ExpectFunction (upval)
		local OverflowModule = FindOverflowModule((mountSlider(0, 0)))
		ExpectFunction(#OverflowModule > 0).toBe(true)
		ExpectFunction(OverflowModule[1].path).toBe("Root/Row/Slider/Bar/Fill/Knob")
		ExpectFunction(OverflowModule[1].parentRect.Width).toBe(300)
	end)
	ItFunction("is not allowed to anything named otherwise", function()
		-- upvalues: mountSlider (copy), ExpectFunction (upval), FindOverflowModule (upval)
		local MountSliderResult = mountSlider(11, 0)
		MountSliderResult:FindFirstChild("Knob", true).Name = "Dot"
		ExpectFunction(#FindOverflowModule(MountSliderResult) > 0).toBe(true)
	end)
end)