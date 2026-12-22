local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TextWidthModule = require(Parent.LayoutCore.textWidth)
local LayoutSamplerModule = require(script.Parent.layoutSampler)
local WaitForLayoutModule = require(script.Parent.waitForLayout)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _(p1, Name, Parent, List)
	local NewInstance = Instance.new(p1)
	NewInstance.Name = Name
	
	if List ~= nil then
		for i, value in List do
			NewInstance[i] = value
		end
	end
	NewInstance.Parent = Parent
	
	return NewInstance
end

local function run(Callback, List1)
	-- upvalues: List (copy), LayoutSamplerModule (copy)
	local CoreGui, CoreGui2 = game:GetService("CoreGui")
	local Gui = Instance.new("ScreenGui")
	Gui.Name = "Gui"
	
	if CoreGui2 ~= nil then
		for i, value in CoreGui2 do
			Gui[i] = value
		end
	end
	Gui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: Gui (copy)
		Gui:Destroy()
	end)
	local config = {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(400, 600)
	}
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	
	if config ~= nil then
		for i1, value1 in config do
			Root[i1] = value1
		end
	end
	Root.Parent = Gui
	local RunLayoutFramesResult = LayoutSamplerModule.runLayoutFrames(Root, {
		step = function()
			-- upvalues: Callback (copy), Root (copy)
			Callback(Root)
		end
	})
	local t = {}
	local t1 = {}
	
	for _, value2 in List1 do
		local ByPathEntry = RunLayoutFramesResult.frames[1].byPath[value2]
		local ByPathEntry1 = RunLayoutFramesResult.settled.byPath[value2]
		assert(ByPathEntry ~= nil and ByPathEntry1 ~= nil, `{value2} is not in the first and settled frames`)
		local ByPathEntryRect = ByPathEntry1.rect
		t[value2] = ByPathEntry.rect
		t1[value2] = ByPathEntryRect
	end
	return t, t1
end

local function textBounds(Repeated, Width)
	local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
	GetTextBoundsParams.Text = Repeated
	GetTextBoundsParams.Font = Font.fromEnum(Enum.Font.BuilderSans)
	GetTextBoundsParams.Size = 16
	GetTextBoundsParams.Width = Width
	local TextBoundsAsync = game:GetService("TextService"):GetTextBoundsAsync(GetTextBoundsParams)
	GetTextBoundsParams:Destroy()
	
	return TextBoundsAsync
end

DescribeFunction("engine layout claims (first layout pass)", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), DescribeFunction (copy), textBounds (copy), TextWidthModule (copy), List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy)
	ItFunction("E1: an AutomaticSize parent sizes scale-sized children to its final size", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult, RunResult2 = run(function(Parent)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 300, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}
			local Parent1 = Instance.new("Frame")
			Parent1.Name = "Parent"
			
			if config ~= nil then
				for i, value in config do
					Parent1[i] = value
				end
			end
			Parent1.Parent = Parent
			local config1 = {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.new(1, 0, 1, 16)
			}
			local Background = Instance.new("Frame")
			Background.Name = "Background"
			
			if config1 ~= nil then
				for i1, value1 in config1 do
					Background[i1] = value1
				end
			end
			Background.Parent = Parent1
			local config2 = { Size = UDim2.new(1, 0, 0, 80) }
			local Content = Instance.new("Frame")
			Content.Name = "Content"
			
			if config2 ~= nil then
				for i2, value2 in config2 do
					Content[i2] = value2
				end
			end
			Content.Parent = Parent1
		end, { "/Parent", "/Parent/Background", "/Parent/Content" })
		ExpectFunction(RunResult["/Parent"].height).toBe(80)
		ExpectFunction(RunResult["/Parent/Background"].width).toBe(300)
		ExpectFunction(RunResult["/Parent/Background"].height).toBe(96)
		ExpectFunction(RunResult["/Parent/Background"].y).toBe(-16)
		ExpectFunction(RunResult).toEqual(RunResult2)
	end)
	ItFunction("E2: Stretch line alignment gives each item its line's tallest height", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult, RunResult2 = run(function(Parent)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			
			if config ~= nil then
				for i, value in config do
					Row[i] = value
				end
			end
			Row.Parent = Parent
			local config1 = {
				FillDirection = Enum.FillDirection.Horizontal,
				ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout = Instance.new("UIListLayout")
			Layout.Name = "Layout"
			
			if config1 ~= nil then
				for i1, value1 in config1 do
					Layout[i1] = value1
				end
			end
			Layout.Parent = Row
			
			for LayoutOrder, value2 in { 40, 100, 70 } do
				local config2 = {
					LayoutOrder = LayoutOrder,
					Size = UDim2.new(0, 100, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Frame = Instance.new("Frame")
				Frame.Name = `Item{LayoutOrder}`
				
				if config2 ~= nil then
					for i2, value3 in config2 do
						Frame[i2] = value3
					end
				end
				Frame.Parent = Row
				local config3 = { Size = UDim2.fromOffset(100, value2) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config3 ~= nil then
					for i3, value4 in config3 do
						Content[i3] = value4
					end
				end
				Content.Parent = Frame
			end
		end, { "/Row", "/Row/Item1", "/Row/Item2", "/Row/Item3" })
		ExpectFunction(RunResult["/Row"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item1"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item2"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item3"].height).toBe(100)
		ExpectFunction(RunResult).toEqual(RunResult2)
	end)
	DescribeFunction("E3: a ScrollingFrame with AutomaticSize Y under a UISizeConstraint MaxSize clamps and scrolls", function()
		-- upvalues: run (upval), ItFunction (upval), ExpectFunction (upval)
		local function _(YOffset)
			-- upvalues: run (upval)
			return run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Scroller = Instance.new("ScrollingFrame")
				Scroller.Name = "Scroller"
				
				if config ~= nil then
					for i, value in config do
						Scroller[i] = value
					end
				end
				Scroller.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 200) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Scroller
				local config2 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Content[i2] = value2
					end
				end
				Content.Parent = Scroller
			end, { "/Scroller", "/Scroller/Content" })
		end
		
		ItFunction("does not clamp taller content at the cap (claim fails; see E3b)", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 500
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Scroller = Instance.new("ScrollingFrame")
				Scroller.Name = "Scroller"
				
				if config ~= nil then
					for i, value in config do
						Scroller[i] = value
					end
				end
				Scroller.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 200) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Scroller
				local config2 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Content[i2] = value2
					end
				end
				Content.Parent = Scroller
			end, { "/Scroller", "/Scroller/Content" })
			ExpectFunction(RunResult["/Scroller"].height).toBe(500)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("fits shorter content under the cap", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 120
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Scroller = Instance.new("ScrollingFrame")
				Scroller.Name = "Scroller"
				
				if config ~= nil then
					for i, value in config do
						Scroller[i] = value
					end
				end
				Scroller.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 200) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Scroller
				local config2 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Content[i2] = value2
					end
				end
				Content.Parent = Scroller
			end, { "/Scroller", "/Scroller/Content" })
			ExpectFunction(RunResult["/Scroller"].height).toBe(120)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
	end)
	DescribeFunction("E3b: a Shrink item in a fixed-cap column fits short content and clamps tall content, scrolling its list", function()
		-- upvalues: run (upval), ItFunction (upval), ExpectFunction (upval)
		local function _(YOffset)
			-- upvalues: run (upval)
			return run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 300)
				}
				local Cap = Instance.new("Frame")
				Cap.Name = "Cap"
				
				if config ~= nil then
					for i, value in config do
						Cap[i] = value
					end
				end
				Cap.Parent = Parent
				local config1 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Cap
				local config2 = {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Sheet[i2] = value2
					end
				end
				Sheet.Parent = Cap
				local config3 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Flex[i3] = value3
					end
				end
				Flex.Parent = Sheet
				local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout1 = Instance.new("UIListLayout")
				Layout1.Name = "Layout"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Layout1[i4] = value4
					end
				end
				Layout1.Parent = Sheet
				local config5 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config5 ~= nil then
					for i6, value6 in config5 do
						Header[i6] = value6
					end
				end
				Header.Parent = Sheet
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i7, value7 in config6 do
						Options[i7] = value7
					end
				end
				Options.Parent = Sheet
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex1 = Instance.new("UIFlexItem")
				Flex1.Name = "Flex"
				
				if config7 ~= nil then
					for i8, value8 in config7 do
						Flex1[i8] = value8
					end
				end
				Flex1.Parent = Options
				local config8 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config8 ~= nil then
					for i5, value5 in config8 do
						Content[i5] = value5
					end
				end
				Content.Parent = Options
				local config11 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config11 ~= nil then
					for i9, value9 in config11 do
						Bar[i9] = value9
					end
				end
				Bar.Parent = Sheet
			end, {
				"/Cap/Sheet",
				"/Cap/Sheet/Options",
				"/Cap/Sheet/Options/Content",
				"/Cap/Sheet/Bar"
			})
		end
		
		ItFunction("clamps tall content at the cap and scrolls the options", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 800
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 300)
				}
				local Cap = Instance.new("Frame")
				Cap.Name = "Cap"
				
				if config ~= nil then
					for i, value in config do
						Cap[i] = value
					end
				end
				Cap.Parent = Parent
				local config1 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Cap
				local config2 = {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Sheet[i2] = value2
					end
				end
				Sheet.Parent = Cap
				local config3 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Flex[i3] = value3
					end
				end
				Flex.Parent = Sheet
				local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout1 = Instance.new("UIListLayout")
				Layout1.Name = "Layout"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Layout1[i4] = value4
					end
				end
				Layout1.Parent = Sheet
				local config5 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config5 ~= nil then
					for i6, value6 in config5 do
						Header[i6] = value6
					end
				end
				Header.Parent = Sheet
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i7, value7 in config6 do
						Options[i7] = value7
					end
				end
				Options.Parent = Sheet
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex1 = Instance.new("UIFlexItem")
				Flex1.Name = "Flex"
				
				if config7 ~= nil then
					for i8, value8 in config7 do
						Flex1[i8] = value8
					end
				end
				Flex1.Parent = Options
				local config8 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config8 ~= nil then
					for i5, value5 in config8 do
						Content[i5] = value5
					end
				end
				Content.Parent = Options
				local config11 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config11 ~= nil then
					for i9, value9 in config11 do
						Bar[i9] = value9
					end
				end
				Bar.Parent = Sheet
			end, {
				"/Cap/Sheet",
				"/Cap/Sheet/Options",
				"/Cap/Sheet/Options/Content",
				"/Cap/Sheet/Bar"
			})
			ExpectFunction(RunResult["/Cap/Sheet"].height).toBe(300)
			ExpectFunction(RunResult["/Cap/Sheet/Options"].height).toBe(210)
			ExpectFunction(RunResult["/Cap/Sheet/Options/Content"].height).toBe(800)
			ExpectFunction(RunResult["/Cap/Sheet/Bar"].y).toBe(260)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("fits short content under the cap", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 100
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(300, 300)
				}
				local Cap = Instance.new("Frame")
				Cap.Name = "Cap"
				
				if config ~= nil then
					for i, value in config do
						Cap[i] = value
					end
				end
				Cap.Parent = Parent
				local config1 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Cap
				local config2 = {
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Sheet[i2] = value2
					end
				end
				Sheet.Parent = Cap
				local config3 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Flex[i3] = value3
					end
				end
				Flex.Parent = Sheet
				local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout1 = Instance.new("UIListLayout")
				Layout1.Name = "Layout"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Layout1[i4] = value4
					end
				end
				Layout1.Parent = Sheet
				local config5 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config5 ~= nil then
					for i6, value6 in config5 do
						Header[i6] = value6
					end
				end
				Header.Parent = Sheet
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i7, value7 in config6 do
						Options[i7] = value7
					end
				end
				Options.Parent = Sheet
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex1 = Instance.new("UIFlexItem")
				Flex1.Name = "Flex"
				
				if config7 ~= nil then
					for i8, value8 in config7 do
						Flex1[i8] = value8
					end
				end
				Flex1.Parent = Options
				local config8 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config8 ~= nil then
					for i5, value5 in config8 do
						Content[i5] = value5
					end
				end
				Content.Parent = Options
				local config11 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config11 ~= nil then
					for i9, value9 in config11 do
						Bar[i9] = value9
					end
				end
				Bar.Parent = Sheet
			end, {
				"/Cap/Sheet",
				"/Cap/Sheet/Options",
				"/Cap/Sheet/Options/Content",
				"/Cap/Sheet/Bar"
			})
			ExpectFunction(RunResult["/Cap/Sheet"].height).toBe(190)
			ExpectFunction(RunResult["/Cap/Sheet/Options"].height).toBe(100)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
	end)
	DescribeFunction("E4: a wrapped AutomaticSize XY label under MaxSize.X wraps at the max", function()
		-- upvalues: textBounds (upval), run (upval), ItFunction (upval), ExpectFunction (upval)
		local function label(Text)
			-- upvalues: textBounds (upval), run (upval)
			textBounds(Text, 120)
			
			return run(function(Parent)
				-- upvalues: Text (copy)
				local config = {
					BackgroundTransparency = 1,
					TextWrapped = true,
					TextSize = 16,
					Size = UDim2.new(),
					AutomaticSize = Enum.AutomaticSize.XY,
					Font = Enum.Font.BuilderSans,
					Text = Text
				}
				local Label = Instance.new("TextLabel")
				Label.Name = "Label"
				
				if config ~= nil then
					for i, value in config do
						Label[i] = value
					end
				end
				Label.Parent = Parent
				local config1 = { MaxSize = Vector2.new(120, 1e999) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Label
			end, { "/Label" })
		end
		
		ItFunction("wraps long text at the max, takes the widest line and grows taller", function()
			-- upvalues: label (copy), ExpectFunction (upval), textBounds (upval)
			local Repeated = string.rep("a long tooltip line ", 8)
			local LabelResult, LabelResult2 = label(Repeated)
			ExpectFunction(LabelResult["/Label"].width).toBeLessThanOrEqual(120)
			ExpectFunction(LabelResult["/Label"].height).toBeGreaterThan(40)
			ExpectFunction(LabelResult).toEqual(LabelResult2)
			ExpectFunction((math.abs(LabelResult["/Label"].width - textBounds(Repeated, 120).X))).toBeLessThanOrEqual(1)
		end)
		ItFunction("keeps short text on one line under the max", function()
			-- upvalues: label (copy), ExpectFunction (upval)
			local Hi, Hi2 = label("Hi")
			ExpectFunction(Hi["/Label"].width).toBeLessThan(120)
			ExpectFunction(Hi["/Label"].height).toBeLessThan(30)
			ExpectFunction(Hi).toEqual(Hi2)
		end)
	end)
	DescribeFunction("E4b: two labels in an AutomaticSize XY column under MaxSize.X share the widest line's width", function()
		-- upvalues: textBounds (upval), run (upval), ExpectFunction (upval), ItFunction (upval)
		local function column(p2, p3)
			-- upvalues: textBounds (upval), run (upval)
			textBounds(p3, 120)
			textBounds(p2, 120)
			
			return run(function(Parent)
				-- upvalues: p2 (copy), p3 (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.new(),
					AutomaticSize = Enum.AutomaticSize.XY
				}
				local Box = Instance.new("Frame")
				Box.Name = "Box"
				
				if config ~= nil then
					for i, value in config do
						Box[i] = value
					end
				end
				Box.Parent = Parent
				local config1 = { MaxSize = Vector2.new(120, 1e999) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Box
				local config2 = {
					SortOrder = Enum.SortOrder.LayoutOrder,
					ItemLineAlignment = Enum.ItemLineAlignment.Stretch
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Layout[i2] = value2
					end
				end
				Layout.Parent = Box
				
				for LayoutOrder, value3 in { { "Title", p2 }, { "Body", p3 } } do
					local config3 = {
						BackgroundTransparency = 1,
						TextWrapped = true,
						TextSize = 16,
						LayoutOrder = LayoutOrder,
						Size = UDim2.new(),
						AutomaticSize = Enum.AutomaticSize.XY,
						TextXAlignment = Enum.TextXAlignment.Left,
						Font = Enum.Font.BuilderSans,
						Text = value3[2]
					}
					local Label = Instance.new("TextLabel")
					Label.Name = value3[1]
					
					if config3 ~= nil then
						for i3, value4 in config3 do
							Label[i3] = value4
						end
					end
					Label.Parent = Box
					local config4 = { MaxSize = Vector2.new(120, 1e999) }
					local Cap1 = Instance.new("UISizeConstraint")
					Cap1.Name = "Cap"
					
					if config4 ~= nil then
						for i4, value5 in config4 do
							Cap1[i4] = value5
						end
					end
					Cap1.Parent = Label
				end
			end, { "/Box", "/Box/Title", "/Box/Body" })
		end
		
		local function _shared(Repeated, Repeated1, Repeated2)
			-- upvalues: column (copy), ExpectFunction (upval), textBounds (upval)
			local ColumnResult, ColumnResult2 = column(Repeated, Repeated1)
			ExpectFunction(ColumnResult["/Box/Title"].width).toBe(ColumnResult["/Box"].width)
			ExpectFunction(ColumnResult["/Box/Body"].width).toBe(ColumnResult["/Box"].width)
			ExpectFunction(ColumnResult["/Box"].width).toBeLessThanOrEqual(120)
			ExpectFunction((math.abs(ColumnResult["/Box"].width - textBounds(Repeated2, 120).X))).toBeLessThanOrEqual(1)
			ExpectFunction(ColumnResult).toEqual(ColumnResult2)
			
			return ColumnResult
		end
		
		ItFunction("takes the wrapped body's width for a short title", function()
			-- upvalues: _shared (copy), ExpectFunction (upval)
			local Repeated = string.rep("a long tooltip line ", 8)
			ExpectFunction(_shared("Hi", Repeated, Repeated)["/Box/Body"].height).toBeGreaterThan(40)
		end)
		ItFunction("takes the title's width for a short body, under the max", function()
			-- upvalues: _shared (copy), ExpectFunction (upval)
			ExpectFunction(_shared("A fairly short title", "A", "A fairly short title")["/Box"].width).toBeLessThan(120)
		end)
		ItFunction("takes the wrapped title's width for a short body", function()
			-- upvalues: _shared (copy), ExpectFunction (upval)
			local Repeated = string.rep("a long title ", 8)
			ExpectFunction(_shared(Repeated, "A body", Repeated)["/Box/Title"].height).toBeGreaterThan(40)
		end)
	end)
	DescribeFunction("E4c: a wrapped AutomaticSize XY label near the right edge wraps into the room left, not at its max", function()
		-- upvalues: textBounds (upval), run (upval), ItFunction (upval), ExpectFunction (upval), TextWidthModule (upval)
		local function labelAt(XOffset)
			-- upvalues: textBounds (upval), run (upval)
			local Repeated = string.rep("a long tooltip line ", 8)
			textBounds(Repeated, 300)
			
			return run(function(Parent)
				-- upvalues: XOffset (copy), Repeated (copy)
				local config = {
					BackgroundTransparency = 1,
					TextWrapped = true,
					TextSize = 16,
					Position = UDim2.fromOffset(XOffset, 0),
					Size = UDim2.new(),
					AutomaticSize = Enum.AutomaticSize.XY,
					Font = Enum.Font.BuilderSans,
					Text = Repeated
				}
				local Label = Instance.new("TextLabel")
				Label.Name = "Label"
				
				if config ~= nil then
					for i, value in config do
						Label[i] = value
					end
				end
				Label.Parent = Parent
				local config1 = { MaxSize = Vector2.new(300, 1e999) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Label
			end, { "/Label" })["/Label"]
		end
		
		ItFunction("is narrower beside the edge than with room", function()
			-- upvalues: labelAt (copy), ExpectFunction (upval)
			local LabelAtResult = labelAt(0)
			local LabelAtResult1 = labelAt(340)
			ExpectFunction(LabelAtResult.width).toBeGreaterThan(200)
			ExpectFunction(LabelAtResult1.width).toBeLessThanOrEqual(60)
		end)
		ItFunction("matches LayoutCore.textWidth, the wrapped width with room", function()
			-- upvalues: TextWidthModule (upval), ExpectFunction (upval), labelAt (copy)
			local TextWidthModuleResult = TextWidthModule(string.rep("a long tooltip line ", 8), {
				FontSize = 16,
				Font = Font.fromEnum(Enum.Font.BuilderSans)
			}, 300)
			assert(TextWidthModuleResult ~= nil, "BuilderSans has a legacy font")
			ExpectFunction((math.abs(labelAt(0).width - math.ceil(TextWidthModuleResult)))).toBeLessThanOrEqual(1)
		end)
	end)
	ItFunction("E2b: a stretched item's auto-size child with a scale-1 height fills the item (uniform item height)", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult, RunResult2 = run(function(Parent)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			
			if config ~= nil then
				for i, value in config do
					Row[i] = value
				end
			end
			Row.Parent = Parent
			local config1 = {
				FillDirection = Enum.FillDirection.Horizontal,
				ItemLineAlignment = Enum.ItemLineAlignment.Stretch,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout = Instance.new("UIListLayout")
			Layout.Name = "Layout"
			
			if config1 ~= nil then
				for i1, value1 in config1 do
					Layout[i1] = value1
				end
			end
			Layout.Parent = Row
			
			for LayoutOrder, value2 in { 40, 100, 70 } do
				local config2 = {
					LayoutOrder = LayoutOrder,
					Size = UDim2.new(0, 100, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Frame = Instance.new("Frame")
				Frame.Name = `Item{LayoutOrder}`
				
				if config2 ~= nil then
					for i2, value3 in config2 do
						Frame[i2] = value3
					end
				end
				Frame.Parent = Row
				local config3 = {
					Size = UDim2.new(1, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Node = Instance.new("Frame")
				Node.Name = "Node"
				
				if config3 ~= nil then
					for i3, value4 in config3 do
						Node[i3] = value4
					end
				end
				Node.Parent = Frame
				local config4 = { Size = UDim2.fromOffset(100, value2) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config4 ~= nil then
					for i4, value5 in config4 do
						Content[i4] = value5
					end
				end
				Content.Parent = Node
			end
		end, {
			"/Row",
			"/Row/Item1",
			"/Row/Item1/Node",
			"/Row/Item2/Node",
			"/Row/Item3/Node"
		})
		ExpectFunction(RunResult["/Row"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item1"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item1/Node"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item2/Node"].height).toBe(100)
		ExpectFunction(RunResult["/Row/Item3/Node"].height).toBe(100)
		ExpectFunction(RunResult).toEqual(RunResult2)
	end)
	ItFunction("E5: a TextTruncate label with a Shrink UIFlexItem in a horizontal list truncates", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult, RunResult2 = run(function(Parent)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(200, 30)
			}
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			
			if config ~= nil then
				for i, value in config do
					Row[i] = value
				end
			end
			Row.Parent = Parent
			local config1 = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout = Instance.new("UIListLayout")
			Layout.Name = "Layout"
			
			if config1 ~= nil then
				for i1, value1 in config1 do
					Layout[i1] = value1
				end
			end
			Layout.Parent = Row
			local config2 = {
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				TextSize = 16,
				Size = UDim2.fromOffset(0, 30),
				AutomaticSize = Enum.AutomaticSize.X,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.BuilderSans,
				Text = string.rep("A very long collection title ", 6)
			}
			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			
			if config2 ~= nil then
				for i2, value2 in config2 do
					Title[i2] = value2
				end
			end
			Title.Parent = Row
			local config3 = { FlexMode = Enum.UIFlexMode.Shrink }
			local Flex = Instance.new("UIFlexItem")
			Flex.Name = "Flex"
			
			if config3 ~= nil then
				for i3, value3 in config3 do
					Flex[i3] = value3
				end
			end
			Flex.Parent = Title
			local config4 = { LayoutOrder = 2, Size = UDim2.fromOffset(40, 30) }
			local SeeAll = Instance.new("Frame")
			SeeAll.Name = "SeeAll"
			
			if config4 ~= nil then
				for i4, value4 in config4 do
					SeeAll[i4] = value4
				end
			end
			SeeAll.Parent = Row
		end, { "/Row/Title", "/Row/SeeAll" })
		ExpectFunction(RunResult["/Row/Title"].width).toBe(160)
		ExpectFunction(RunResult["/Row/SeeAll"].x).toBe(160)
		ExpectFunction(RunResult).toEqual(RunResult2)
	end)
	ItFunction("E12: a Shrink frame in a horizontal list shrinks to the room, and the Shrink label in its own list truncates", function()
		-- upvalues: run (upval), ExpectFunction (upval)
		local RunResult, RunResult2 = run(function(Parent)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(200, 30)
			}
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			
			if config ~= nil then
				for i, value in config do
					Row[i] = value
				end
			end
			Row.Parent = Parent
			local config1 = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout = Instance.new("UIListLayout")
			Layout.Name = "Layout"
			
			if config1 ~= nil then
				for i1, value1 in config1 do
					Layout[i1] = value1
				end
			end
			Layout.Parent = Row
			local config2 = {
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				Size = UDim2.fromOffset(288, 30)
			}
			local Badge = Instance.new("Frame")
			Badge.Name = "Badge"
			
			if config2 ~= nil then
				for i2, value2 in config2 do
					Badge[i2] = value2
				end
			end
			Badge.Parent = Row
			local config3 = { FlexMode = Enum.UIFlexMode.Shrink }
			local Flex = Instance.new("UIFlexItem")
			Flex.Name = "Flex"
			
			if config3 ~= nil then
				for i3, value3 in config3 do
					Flex[i3] = value3
				end
			end
			Flex.Parent = Badge
			local config4 = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 8)
			}
			local Layout1 = Instance.new("UIListLayout")
			Layout1.Name = "Layout"
			
			if config4 ~= nil then
				for i4, value4 in config4 do
					Layout1[i4] = value4
				end
			end
			Layout1.Parent = Badge
			local config5 = { LayoutOrder = 1, Size = UDim2.fromOffset(30, 30) }
			local Thumb = Instance.new("Frame")
			Thumb.Name = "Thumb"
			
			if config5 ~= nil then
				for i5, value5 in config5 do
					Thumb[i5] = value5
				end
			end
			Thumb.Parent = Badge
			local config6 = {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				TextSize = 16,
				Size = UDim2.fromOffset(0, 30),
				AutomaticSize = Enum.AutomaticSize.X,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.BuilderSans,
				Text = string.rep("A very long display name ", 6)
			}
			local Name = Instance.new("TextLabel")
			Name.Name = "Name"
			
			if config6 ~= nil then
				for i6, value6 in config6 do
					Name[i6] = value6
				end
			end
			Name.Parent = Badge
			local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
			local Flex1 = Instance.new("UIFlexItem")
			Flex1.Name = "Flex"
			
			if config7 ~= nil then
				for i7, value7 in config7 do
					Flex1[i7] = value7
				end
			end
			Flex1.Parent = Name
			local config8 = { LayoutOrder = 2, Size = UDim2.fromOffset(40, 30) }
			local Other = Instance.new("Frame")
			Other.Name = "Other"
			
			if config8 ~= nil then
				for i8, value8 in config8 do
					Other[i8] = value8
				end
			end
			Other.Parent = Row
		end, { "/Row/Badge", "/Row/Badge/Name", "/Row/Other" })
		ExpectFunction(RunResult["/Row/Badge"].width).toBe(160)
		ExpectFunction(RunResult["/Row/Badge/Name"].width).toBe(122)
		ExpectFunction(RunResult["/Row/Other"].x).toBe(160)
		ExpectFunction(RunResult).toEqual(RunResult2)
	end)
	DescribeFunction("E6: an AutomaticSize Y parent under MaxSize with a Shrink item fits short content and clamps tall content", function()
		-- upvalues: run (upval), ItFunction (upval), ExpectFunction (upval)
		local function _(YOffset, p4)
			-- upvalues: run (upval)
			return run(function(Parent)
				-- upvalues: p4 (copy), YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config ~= nil then
					for i, value in config do
						Sheet[i] = value
					end
				end
				Sheet.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Sheet
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Layout[i2] = value2
					end
				end
				Layout.Parent = Sheet
				local config3 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Header[i3] = value3
					end
				end
				Header.Parent = Sheet
				local config4 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Options = Instance.new(if p4 then "ScrollingFrame" else "Frame")
				Options.Name = "Options"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Options[i4] = value4
					end
				end
				Options.Parent = Sheet
				
				if p4 then
					Options.AutomaticCanvasSize = Enum.AutomaticSize.Y
					Options.CanvasSize = UDim2.new()
				end
				local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Flex[i5] = value5
					end
				end
				Flex.Parent = Options
				local config6 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Content[i6] = value6
					end
				end
				Content.Parent = Options
				local config7 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config7 ~= nil then
					for i7, value7 in config7 do
						Bar[i7] = value7
					end
				end
				Bar.Parent = Sheet
			end, { "/Sheet", "/Sheet/Options", "/Sheet/Bar" })
		end
		
		ItFunction("a ScrollingFrame item: tall content clamps the parent at the cap and scrolls", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local v1 = true
			local YOffset = 800
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: v1 (copy), YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config ~= nil then
					for i, value in config do
						Sheet[i] = value
					end
				end
				Sheet.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Sheet
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Layout[i2] = value2
					end
				end
				Layout.Parent = Sheet
				local config3 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Header[i3] = value3
					end
				end
				Header.Parent = Sheet
				local config4 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Options = Instance.new(if v1 then "ScrollingFrame" else "Frame")
				Options.Name = "Options"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Options[i4] = value4
					end
				end
				Options.Parent = Sheet
				
				if v1 then
					Options.AutomaticCanvasSize = Enum.AutomaticSize.Y
					Options.CanvasSize = UDim2.new()
				end
				local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Flex[i5] = value5
					end
				end
				Flex.Parent = Options
				local config6 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Content[i6] = value6
					end
				end
				Content.Parent = Options
				local config7 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config7 ~= nil then
					for i7, value7 in config7 do
						Bar[i7] = value7
					end
				end
				Bar.Parent = Sheet
			end, { "/Sheet", "/Sheet/Options", "/Sheet/Bar" })
			ExpectFunction(RunResult["/Sheet"].height).toBe(300)
			ExpectFunction(RunResult["/Sheet/Options"].height).toBe(210)
			ExpectFunction(RunResult["/Sheet/Bar"].y).toBe(260)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("a ScrollingFrame item: short content fits", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local v2 = true
			local YOffset = 100
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: v2 (copy), YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config ~= nil then
					for i, value in config do
						Sheet[i] = value
					end
				end
				Sheet.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Sheet
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Layout[i2] = value2
					end
				end
				Layout.Parent = Sheet
				local config3 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Header[i3] = value3
					end
				end
				Header.Parent = Sheet
				local config4 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Options = Instance.new(if v2 then "ScrollingFrame" else "Frame")
				Options.Name = "Options"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Options[i4] = value4
					end
				end
				Options.Parent = Sheet
				
				if v2 then
					Options.AutomaticCanvasSize = Enum.AutomaticSize.Y
					Options.CanvasSize = UDim2.new()
				end
				local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Flex[i5] = value5
					end
				end
				Flex.Parent = Options
				local config6 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Content[i6] = value6
					end
				end
				Content.Parent = Options
				local config7 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config7 ~= nil then
					for i7, value7 in config7 do
						Bar[i7] = value7
					end
				end
				Bar.Parent = Sheet
			end, { "/Sheet", "/Sheet/Options", "/Sheet/Bar" })
			ExpectFunction(RunResult["/Sheet"].height).toBe(190)
			ExpectFunction(RunResult["/Sheet/Options"].height).toBe(100)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("a Frame item clamps the parent too (its content overflows)", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local v3 = false
			local YOffset = 800
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: v3 (copy), YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Sheet = Instance.new("Frame")
				Sheet.Name = "Sheet"
				
				if config ~= nil then
					for i, value in config do
						Sheet[i] = value
					end
				end
				Sheet.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Sheet
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Layout[i2] = value2
					end
				end
				Layout.Parent = Sheet
				local config3 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Header[i3] = value3
					end
				end
				Header.Parent = Sheet
				local config4 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Options = Instance.new(if v3 then "ScrollingFrame" else "Frame")
				Options.Name = "Options"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Options[i4] = value4
					end
				end
				Options.Parent = Sheet
				
				if v3 then
					Options.AutomaticCanvasSize = Enum.AutomaticSize.Y
					Options.CanvasSize = UDim2.new()
				end
				local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Flex[i5] = value5
					end
				end
				Flex.Parent = Options
				local config6 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Content[i6] = value6
					end
				end
				Content.Parent = Options
				local config7 = { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 40) }
				local Bar = Instance.new("Frame")
				Bar.Name = "Bar"
				
				if config7 ~= nil then
					for i7, value7 in config7 do
						Bar[i7] = value7
					end
				end
				Bar.Parent = Sheet
			end, { "/Sheet", "/Sheet/Options", "/Sheet/Bar" })
			ExpectFunction(RunResult["/Sheet"].height).toBe(300)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
	end)
	DescribeFunction("E6b: the cap reaches a Shrink scroller through nested AutomaticSize Y columns", function()
		-- upvalues: run (upval), ItFunction (upval), ExpectFunction (upval)
		local function _(YOffset)
			-- upvalues: run (upval)
			return run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Card = Instance.new("Frame")
				Card.Name = "Card"
				
				if config ~= nil then
					for i, value in config do
						Card[i] = value
					end
				end
				Card.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Card
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i3, value2 in config2 do
						Layout[i3] = value2
					end
				end
				Layout.Parent = Card
				local Parent1 = Card
				
				for i2 = 1, 3 do
					local config3 = {
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y
					}
					local Frame = Instance.new("Frame")
					Frame.Name = `Mid{i2}`
					
					if config3 ~= nil then
						for i4, value3 in config3 do
							Frame[i4] = value3
						end
					end
					Frame.Parent = Parent1
					local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
					local Layout1 = Instance.new("UIListLayout")
					Layout1.Name = "Layout"
					
					if config4 ~= nil then
						for i5, value4 in config4 do
							Layout1[i5] = value4
						end
					end
					Layout1.Parent = Frame
					local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
					local Flex = Instance.new("UIFlexItem")
					Flex.Name = "Flex"
					
					if config5 ~= nil then
						for i6, value5 in config5 do
							Flex[i6] = value5
						end
					end
					Flex.Parent = Frame
					Parent1 = Frame
				end
				local config11 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config11 ~= nil then
					for i7, value6 in config11 do
						Header[i7] = value6
					end
				end
				Header.Parent = Parent1
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i8, value7 in config6 do
						Options[i8] = value7
					end
				end
				Options.Parent = Parent1
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config7 ~= nil then
					for i9, value8 in config7 do
						Flex[i9] = value8
					end
				end
				Flex.Parent = Options
				local config21 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config21 ~= nil then
					for i10, value9 in config21 do
						Content[i10] = value9
					end
				end
				Content.Parent = Options
			end, { "/Card", "/Card/Mid1/Mid2/Mid3/Options" })
		end
		
		ItFunction("tall content clamps the card at the cap and scrolls", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 800
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Card = Instance.new("Frame")
				Card.Name = "Card"
				
				if config ~= nil then
					for i, value in config do
						Card[i] = value
					end
				end
				Card.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Card
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i3, value2 in config2 do
						Layout[i3] = value2
					end
				end
				Layout.Parent = Card
				local Parent1 = Card
				
				for i2 = 1, 3 do
					local config3 = {
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y
					}
					local Frame = Instance.new("Frame")
					Frame.Name = `Mid{i2}`
					
					if config3 ~= nil then
						for i4, value3 in config3 do
							Frame[i4] = value3
						end
					end
					Frame.Parent = Parent1
					local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
					local Layout1 = Instance.new("UIListLayout")
					Layout1.Name = "Layout"
					
					if config4 ~= nil then
						for i5, value4 in config4 do
							Layout1[i5] = value4
						end
					end
					Layout1.Parent = Frame
					local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
					local Flex = Instance.new("UIFlexItem")
					Flex.Name = "Flex"
					
					if config5 ~= nil then
						for i6, value5 in config5 do
							Flex[i6] = value5
						end
					end
					Flex.Parent = Frame
					Parent1 = Frame
				end
				local config11 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config11 ~= nil then
					for i7, value6 in config11 do
						Header[i7] = value6
					end
				end
				Header.Parent = Parent1
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i8, value7 in config6 do
						Options[i8] = value7
					end
				end
				Options.Parent = Parent1
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config7 ~= nil then
					for i9, value8 in config7 do
						Flex[i9] = value8
					end
				end
				Flex.Parent = Options
				local config21 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config21 ~= nil then
					for i10, value9 in config21 do
						Content[i10] = value9
					end
				end
				Content.Parent = Options
			end, { "/Card", "/Card/Mid1/Mid2/Mid3/Options" })
			ExpectFunction(RunResult["/Card"].height).toBe(300)
			ExpectFunction(RunResult["/Card/Mid1/Mid2/Mid3/Options"].height).toBe(250)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("short content fits", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local YOffset = 100
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: YOffset (copy)
				local config = {
					Size = UDim2.new(0, 300, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}
				local Card = Instance.new("Frame")
				Card.Name = "Card"
				
				if config ~= nil then
					for i, value in config do
						Card[i] = value
					end
				end
				Card.Parent = Parent
				local config1 = { MaxSize = Vector2.new(1000, 300) }
				local Cap = Instance.new("UISizeConstraint")
				Cap.Name = "Cap"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Cap[i1] = value1
					end
				end
				Cap.Parent = Card
				local config2 = { SortOrder = Enum.SortOrder.LayoutOrder }
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config2 ~= nil then
					for i3, value2 in config2 do
						Layout[i3] = value2
					end
				end
				Layout.Parent = Card
				local Parent1 = Card
				
				for i2 = 1, 3 do
					local config3 = {
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y
					}
					local Frame = Instance.new("Frame")
					Frame.Name = `Mid{i2}`
					
					if config3 ~= nil then
						for i4, value3 in config3 do
							Frame[i4] = value3
						end
					end
					Frame.Parent = Parent1
					local config4 = { SortOrder = Enum.SortOrder.LayoutOrder }
					local Layout1 = Instance.new("UIListLayout")
					Layout1.Name = "Layout"
					
					if config4 ~= nil then
						for i5, value4 in config4 do
							Layout1[i5] = value4
						end
					end
					Layout1.Parent = Frame
					local config5 = { FlexMode = Enum.UIFlexMode.Shrink }
					local Flex = Instance.new("UIFlexItem")
					Flex.Name = "Flex"
					
					if config5 ~= nil then
						for i6, value5 in config5 do
							Flex[i6] = value5
						end
					end
					Flex.Parent = Frame
					Parent1 = Frame
				end
				local config11 = { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 50) }
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config11 ~= nil then
					for i7, value6 in config11 do
						Header[i7] = value6
					end
				end
				Header.Parent = Parent1
				local config6 = {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}
				local Options = Instance.new("ScrollingFrame")
				Options.Name = "Options"
				
				if config6 ~= nil then
					for i8, value7 in config6 do
						Options[i8] = value7
					end
				end
				Options.Parent = Parent1
				local config7 = { FlexMode = Enum.UIFlexMode.Shrink }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config7 ~= nil then
					for i9, value8 in config7 do
						Flex[i9] = value8
					end
				end
				Flex.Parent = Options
				local config21 = { Size = UDim2.new(1, 0, 0, YOffset) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config21 ~= nil then
					for i10, value9 in config21 do
						Content[i10] = value9
					end
				end
				Content.Parent = Options
			end, { "/Card", "/Card/Mid1/Mid2/Mid3/Options" })
			ExpectFunction(RunResult["/Card"].height).toBe(150)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
	end)
	DescribeFunction("E7: a Fill item with a MinSize in a horizontal list takes the remaining width", function()
		-- upvalues: run (upval), ItFunction (upval), ExpectFunction (upval)
		local function _(XOffset, X)
			-- upvalues: run (upval)
			return run(function(Parent)
				-- upvalues: XOffset (copy), X (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				
				if config ~= nil then
					for i, value in config do
						Row[i] = value
					end
				end
				Row.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Row
				local config2 = { LayoutOrder = 1, Size = UDim2.fromOffset(50, 30) }
				local Fixed = Instance.new("Frame")
				Fixed.Name = "Fixed"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Fixed[i2] = value2
					end
				end
				Fixed.Parent = Row
				local config3 = {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X
				}
				local Auto = Instance.new("Frame")
				Auto.Name = "Auto"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Auto[i3] = value3
					end
				end
				Auto.Parent = Row
				local config4 = { Size = UDim2.fromOffset(70, 30) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Content[i4] = value4
					end
				end
				Content.Parent = Auto
				local config5 = { LayoutOrder = 3, Size = UDim2.fromOffset(0, 30) }
				local Fill = Instance.new("Frame")
				Fill.Name = "Fill"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Fill[i5] = value5
					end
				end
				Fill.Parent = Row
				local config6 = { FlexMode = Enum.UIFlexMode.Fill }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Flex[i6] = value6
					end
				end
				Flex.Parent = Fill
				
				if X ~= nil then
					local config7 = { MinSize = Vector2.new(X, 0) }
					local Min = Instance.new("UISizeConstraint")
					Min.Name = "Min"
					
					if config7 ~= nil then
						for i7, value7 in config7 do
							Min[i7] = value7
						end
					end
					Min.Parent = Fill
				end
			end, { "/Row/Fixed", "/Row/Auto", "/Row/Fill" })
		end
		
		ItFunction("gives Fill exactly the remaining width and does not shrink the auto item", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local XOffset = 400
			local X = 60
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: XOffset (copy), X (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				
				if config ~= nil then
					for i, value in config do
						Row[i] = value
					end
				end
				Row.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Row
				local config2 = { LayoutOrder = 1, Size = UDim2.fromOffset(50, 30) }
				local Fixed = Instance.new("Frame")
				Fixed.Name = "Fixed"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Fixed[i2] = value2
					end
				end
				Fixed.Parent = Row
				local config3 = {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X
				}
				local Auto = Instance.new("Frame")
				Auto.Name = "Auto"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Auto[i3] = value3
					end
				end
				Auto.Parent = Row
				local config4 = { Size = UDim2.fromOffset(70, 30) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Content[i4] = value4
					end
				end
				Content.Parent = Auto
				local config5 = { LayoutOrder = 3, Size = UDim2.fromOffset(0, 30) }
				local Fill = Instance.new("Frame")
				Fill.Name = "Fill"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Fill[i5] = value5
					end
				end
				Fill.Parent = Row
				local config6 = { FlexMode = Enum.UIFlexMode.Fill }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Flex[i6] = value6
					end
				end
				Flex.Parent = Fill
				
				if X ~= nil then
					local config7 = { MinSize = Vector2.new(X, 0) }
					local Min = Instance.new("UISizeConstraint")
					Min.Name = "Min"
					
					if config7 ~= nil then
						for i7, value7 in config7 do
							Min[i7] = value7
						end
					end
					Min.Parent = Fill
				end
			end, { "/Row/Fixed", "/Row/Auto", "/Row/Fill" })
			ExpectFunction(RunResult["/Row/Fixed"].width).toBe(50)
			ExpectFunction(RunResult["/Row/Auto"].width).toBe(70)
			ExpectFunction(RunResult["/Row/Auto"].x).toBe(58)
			ExpectFunction(RunResult["/Row/Fill"].x).toBe(136)
			ExpectFunction(RunResult["/Row/Fill"].width).toBe(264)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("holds the MinSize and overflows the row when too narrow", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local XOffset = 150
			local X = 60
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: XOffset (copy), X (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				
				if config ~= nil then
					for i, value in config do
						Row[i] = value
					end
				end
				Row.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Row
				local config2 = { LayoutOrder = 1, Size = UDim2.fromOffset(50, 30) }
				local Fixed = Instance.new("Frame")
				Fixed.Name = "Fixed"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Fixed[i2] = value2
					end
				end
				Fixed.Parent = Row
				local config3 = {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X
				}
				local Auto = Instance.new("Frame")
				Auto.Name = "Auto"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Auto[i3] = value3
					end
				end
				Auto.Parent = Row
				local config4 = { Size = UDim2.fromOffset(70, 30) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Content[i4] = value4
					end
				end
				Content.Parent = Auto
				local config5 = { LayoutOrder = 3, Size = UDim2.fromOffset(0, 30) }
				local Fill = Instance.new("Frame")
				Fill.Name = "Fill"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Fill[i5] = value5
					end
				end
				Fill.Parent = Row
				local config6 = { FlexMode = Enum.UIFlexMode.Fill }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Flex[i6] = value6
					end
				end
				Flex.Parent = Fill
				
				if X ~= nil then
					local config7 = { MinSize = Vector2.new(X, 0) }
					local Min = Instance.new("UISizeConstraint")
					Min.Name = "Min"
					
					if config7 ~= nil then
						for i7, value7 in config7 do
							Min[i7] = value7
						end
					end
					Min.Parent = Fill
				end
			end, { "/Row/Fixed", "/Row/Auto", "/Row/Fill" })
			ExpectFunction(RunResult["/Row/Auto"].width).toBe(70)
			ExpectFunction(RunResult["/Row/Fill"].width).toBe(60)
			ExpectFunction(RunResult["/Row/Fill"].x + RunResult["/Row/Fill"].width).toBeGreaterThan(150)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
		ItFunction("without a MinSize shrinks Fill to the leftover width", function()
			-- upvalues: run (upval), ExpectFunction (upval)
			local XOffset = 150
			local X = nil
			local RunResult, RunResult2 = run(function(Parent)
				-- upvalues: XOffset (copy), X (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				
				if config ~= nil then
					for i, value in config do
						Row[i] = value
					end
				end
				Row.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Row
				local config2 = { LayoutOrder = 1, Size = UDim2.fromOffset(50, 30) }
				local Fixed = Instance.new("Frame")
				Fixed.Name = "Fixed"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Fixed[i2] = value2
					end
				end
				Fixed.Parent = Row
				local config3 = {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X
				}
				local Auto = Instance.new("Frame")
				Auto.Name = "Auto"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Auto[i3] = value3
					end
				end
				Auto.Parent = Row
				local config4 = { Size = UDim2.fromOffset(70, 30) }
				local Content = Instance.new("Frame")
				Content.Name = "Content"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Content[i4] = value4
					end
				end
				Content.Parent = Auto
				local config5 = { LayoutOrder = 3, Size = UDim2.fromOffset(0, 30) }
				local Fill = Instance.new("Frame")
				Fill.Name = "Fill"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Fill[i5] = value5
					end
				end
				Fill.Parent = Row
				local config6 = { FlexMode = Enum.UIFlexMode.Fill }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Flex[i6] = value6
					end
				end
				Flex.Parent = Fill
				
				if X ~= nil then
					local config7 = { MinSize = Vector2.new(X, 0) }
					local Min = Instance.new("UISizeConstraint")
					Min.Name = "Min"
					
					if config7 ~= nil then
						for i7, value7 in config7 do
							Min[i7] = value7
						end
					end
					Min.Parent = Fill
				end
			end, { "/Row/Fixed", "/Row/Auto", "/Row/Fill" })
			ExpectFunction(RunResult["/Row/Auto"].width).toBe(70)
			ExpectFunction(RunResult["/Row/Fill"].width).toBe(14)
			ExpectFunction(RunResult).toEqual(RunResult2)
		end)
	end)
	DescribeFunction("E8: a header row (leading, auto title, Fill search with MinSize, trailing icons)", function()
		-- upvalues: textBounds (upval), run (upval), ItFunction (upval), ExpectFunction (upval)
		local function header(XOffset)
			-- upvalues: textBounds (upval), run (upval)
			textBounds("Notifications and friends", 1000)
			
			return run(function(Parent)
				-- upvalues: XOffset (copy)
				local config = {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Header = Instance.new("Frame")
				Header.Name = "Header"
				
				if config ~= nil then
					for i, value in config do
						Header[i] = value
					end
				end
				Header.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8)
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Header
				local config2 = { LayoutOrder = 1, Size = UDim2.fromOffset(40, 30) }
				local Leading = Instance.new("Frame")
				Leading.Name = "Leading"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Leading[i2] = value2
					end
				end
				Leading.Parent = Header
				local config3 = {
					BackgroundTransparency = 1,
					LayoutOrder = 2,
					TextSize = 16,
					Text = "Notifications and friends",
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X,
					TextTruncate = Enum.TextTruncate.None,
					Font = Enum.Font.BuilderSans
				}
				local Title = Instance.new("TextLabel")
				Title.Name = "Title"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Title[i3] = value3
					end
				end
				Title.Parent = Header
				local config4 = { LayoutOrder = 3, Size = UDim2.fromOffset(0, 30) }
				local Search = Instance.new("Frame")
				Search.Name = "Search"
				
				if config4 ~= nil then
					for i4, value4 in config4 do
						Search[i4] = value4
					end
				end
				Search.Parent = Header
				local config5 = { FlexMode = Enum.UIFlexMode.Fill }
				local Flex = Instance.new("UIFlexItem")
				Flex.Name = "Flex"
				
				if config5 ~= nil then
					for i5, value5 in config5 do
						Flex[i5] = value5
					end
				end
				Flex.Parent = Search
				local config6 = { MinSize = Vector2.new(120, 0) }
				local Min = Instance.new("UISizeConstraint")
				Min.Name = "Min"
				
				if config6 ~= nil then
					for i6, value6 in config6 do
						Min[i6] = value6
					end
				end
				Min.Parent = Search
				local config7 = { LayoutOrder = 4, Size = UDim2.fromOffset(30, 30) }
				local Icon1 = Instance.new("Frame")
				Icon1.Name = "Icon1"
				
				if config7 ~= nil then
					for i7, value7 in config7 do
						Icon1[i7] = value7
					end
				end
				Icon1.Parent = Header
				local config8 = { LayoutOrder = 5, Size = UDim2.fromOffset(30, 30) }
				local Icon2 = Instance.new("Frame")
				Icon2.Name = "Icon2"
				
				if config8 ~= nil then
					for i8, value8 in config8 do
						Icon2[i8] = value8
					end
				end
				Icon2.Parent = Header
			end, {
				"/Header/Leading",
				"/Header/Title",
				"/Header/Search",
				"/Header/Icon1",
				"/Header/Icon2"
			})
		end
		
		ItFunction("wide: the title keeps its natural width, search fills the rest, icons end the row", function()
			-- upvalues: header (copy), textBounds (upval), ExpectFunction (upval)
			local HeaderResult, HeaderResult2 = header(700)
			ExpectFunction((math.abs(HeaderResult["/Header/Title"].width - textBounds("Notifications and friends", 1000).X))).toBeLessThanOrEqual(1)
			ExpectFunction(HeaderResult["/Header/Search"].width).toBe(660 - HeaderResult["/Header/Title"].width - 60 - 32)
			ExpectFunction(HeaderResult["/Header/Icon2"].x + 30).toBe(700)
			ExpectFunction(HeaderResult).toEqual(HeaderResult2)
		end)
		ItFunction("narrow: the title keeps its natural width, search holds its MinSize and the icons overflow", function()
			-- upvalues: header (copy), textBounds (upval), ExpectFunction (upval)
			local HeaderResult, HeaderResult2 = header(300)
			ExpectFunction((math.abs(HeaderResult["/Header/Title"].width - textBounds("Notifications and friends", 1000).X))).toBeLessThanOrEqual(1)
			ExpectFunction(HeaderResult["/Header/Search"].width).toBe(120)
			ExpectFunction(HeaderResult["/Header/Icon2"].x + 30).toBeGreaterThan(300)
			ExpectFunction(HeaderResult).toEqual(HeaderResult2)
		end)
	end)
	DescribeFunction("E9: a tag rule's Size is in the tagged frame's first layout", function()
		-- upvalues: List (upval), WaitForLayoutModule (upval), LayoutSamplerModule (upval), ItFunction (upval), ExpectFunction (upval)
		local _UDim2 = UDim2.fromOffset(120, 40)
		
		local function styledRun(p5)
			-- upvalues: List (upval), _UDim2 (copy), WaitForLayoutModule (upval), LayoutSamplerModule (upval)
			local CoreGui, CoreGui2 = game:GetService("CoreGui")
			local Gui = Instance.new("ScreenGui")
			Gui.Name = "Gui"
			
			if CoreGui2 ~= nil then
				for i, value in CoreGui2 do
					Gui[i] = value
				end
			end
			Gui.Parent = CoreGui
			table.insert(List, function()
				-- upvalues: Gui (copy)
				Gui:Destroy()
			end)
			
			local function link()
				-- upvalues: Gui (copy), _UDim2 (upval)
				local Sheet = Instance.new("StyleSheet")
				Sheet.Name = "Sheet"
				Sheet.Parent = Gui
				local config = { Selector = ".sized" }
				local Rule = Instance.new("StyleRule")
				Rule.Name = "Rule"
				
				if config ~= nil then
					for i, value in config do
						Rule[i] = value
					end
				end
				Rule.Parent = Sheet
				Rule:SetProperty("Size", _UDim2)
				local config1 = { StyleSheet = Sheet }
				local Link = Instance.new("StyleLink")
				Link.Name = "Link"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Link[i1] = value1
					end
				end
				Link.Parent = Gui
			end
			
			if p5 then
				link()
				WaitForLayoutModule(Gui)
			end
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(400, 600)
			}
			local Root = Instance.new("Frame")
			Root.Name = "Root"
			
			if config ~= nil then
				for i1, value1 in config do
					Root[i1] = value1
				end
			end
			Root.Parent = Gui
			local v4 = 0
			local List1 = {}
			
			for _, frame in LayoutSamplerModule.runLayoutFrames(Root, {
				step = function()
					-- upvalues: p5 (copy), link (copy), Root (copy)
					if not p5 then
						link()
					end
					local config = { BackgroundTransparency = 1 }
					local Box = Instance.new("Frame")
					Box.Name = "Box"
					
					if config ~= nil then
						for i, value in config do
							Box[i] = value
						end
					end
					Box.Parent = Root
					Box:AddTag("sized")
				end,
				tick = function(): boolean
					-- upvalues: v4 (ref)
					v4 += 1
					
					return v4 < 4
				end
			}).frames do
				table.insert(List1, frame.byPath["/Box"].rect.width)
			end
			return List1
		end
		
		ItFunction("under a sheet linked earlier", function()
			-- upvalues: styledRun (copy), ExpectFunction (upval)
			local StyledRunResult = styledRun(true)
			ExpectFunction(#StyledRunResult).toBeGreaterThan(2)
			ExpectFunction(StyledRunResult).toEqual(table.create(#StyledRunResult, 120))
		end)
		ItFunction("under a sheet linked in the same step", function()
			-- upvalues: styledRun (copy), ExpectFunction (upval)
			local StyledRunResult = styledRun(false)
			ExpectFunction(#StyledRunResult).toBeGreaterThan(2)
			ExpectFunction(StyledRunResult).toEqual(table.create(#StyledRunResult, 120))
		end)
		ItFunction("reads pre-style from the test's thread one Heartbeat after the mount, under a sheet linked earlier", function()
			-- upvalues: List (upval), _UDim2 (copy), WaitForLayoutModule (upval), ExpectFunction (upval)
			local CoreGui, CoreGui2 = game:GetService("CoreGui")
			local Gui = Instance.new("ScreenGui")
			Gui.Name = "Gui"
			
			if CoreGui2 ~= nil then
				for i, value in CoreGui2 do
					Gui[i] = value
				end
			end
			Gui.Parent = CoreGui
			table.insert(List, function()
				-- upvalues: Gui (copy)
				Gui:Destroy()
			end)
			local Sheet = Instance.new("StyleSheet")
			Sheet.Name = "Sheet"
			Sheet.Parent = Gui
			local config = { Selector = ".sized" }
			local Rule = Instance.new("StyleRule")
			Rule.Name = "Rule"
			
			if config ~= nil then
				for i1, value1 in config do
					Rule[i1] = value1
				end
			end
			Rule.Parent = Sheet
			Rule:SetProperty("Size", _UDim2)
			local config1 = { StyleSheet = Sheet }
			local Link = Instance.new("StyleLink")
			Link.Name = "Link"
			
			if config1 ~= nil then
				for i2, value2 in config1 do
					Link[i2] = value2
				end
			end
			Link.Parent = Gui
			WaitForLayoutModule(Gui)
			local config2 = { BackgroundTransparency = 1 }
			local Box = Instance.new("Frame")
			Box.Name = "Box"
			
			if config2 ~= nil then
				for i3, value3 in config2 do
					Box[i3] = value3
				end
			end
			Box.Parent = Gui
			Box:AddTag("sized")
			game:GetService("RunService").Heartbeat:Wait()
			ExpectFunction(Box.AbsoluteSize.X).toBe(0)
		end)
	end)
	DescribeFunction("E10: a negative UIPadding does not shrink an AutomaticSize frame", function()
		-- upvalues: ItFunction (upval), List (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
		ItFunction("keeps the content's width from the first layout", function()
			-- upvalues: List (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
			local CoreGui, CoreGui2 = game:GetService("CoreGui")
			local Gui = Instance.new("ScreenGui")
			Gui.Name = "Gui"
			
			if CoreGui2 ~= nil then
				for i, value in CoreGui2 do
					Gui[i] = value
				end
			end
			Gui.Parent = CoreGui
			table.insert(List, function()
				-- upvalues: Gui (copy)
				Gui:Destroy()
			end)
			local config = {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(400, 100)
			}
			local Root = Instance.new("Frame")
			Root.Name = "Root"
			
			if config ~= nil then
				for i1, value1 in config do
					Root[i1] = value1
				end
			end
			Root.Parent = Gui
			local v5 = 0
			local List1 = {}
			
			for _, frame in LayoutSamplerModule.runLayoutFrames(Root, {
				step = function()
					-- upvalues: Root (copy)
					local config = {
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Size = UDim2.fromOffset(0, 0)
					}
					local Run = Instance.new("Frame")
					Run.Name = "Run"
					
					if config ~= nil then
						for i, value in config do
							Run[i] = value
						end
					end
					Run.Parent = Root
					local config1 = { PaddingRight = UDim.new(0, -8) }
					local Padding = Instance.new("UIPadding")
					Padding.Name = "Padding"
					
					if config1 ~= nil then
						for i1, value1 in config1 do
							Padding[i1] = value1
						end
					end
					Padding.Parent = Run
					local config2 = {
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(40, 40)
					}
					local Button = Instance.new("Frame")
					Button.Name = "Button"
					
					if config2 ~= nil then
						for i2, value2 in config2 do
							Button[i2] = value2
						end
					end
					Button.Parent = Run
				end,
				tick = function(): boolean
					-- upvalues: v5 (ref)
					v5 += 1
					
					return v5 < 4
				end
			}).frames do
				table.insert(List1, frame.byPath["/Run"].rect.width)
			end
			ExpectFunction(#List1).toBeGreaterThan(2)
			ExpectFunction(List1).toEqual(table.create(#List1, 40))
		end)
	end)
	DescribeFunction("probe: engine-only inline/icon switch", function()
		-- upvalues: textBounds (upval), run (upval), ItFunction (upval), ExpectFunction (upval)
		local function probe(p6, XOffset)
			-- upvalues: textBounds (upval), run (upval)
			textBounds("Title", 1000)
			
			return run(function(Parent)
				-- upvalues: XOffset (copy), p6 (copy)
				local config = {
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Size = UDim2.fromOffset(XOffset, 30)
				}
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				
				if config ~= nil then
					for i, value in config do
						Row[i] = value
					end
				end
				Row.Parent = Parent
				local config1 = {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 8),
					Wraps = p6 == "wrap" or p6 == "wrapFill"
				}
				local Layout = Instance.new("UIListLayout")
				Layout.Name = "Layout"
				
				if config1 ~= nil then
					for i1, value1 in config1 do
						Layout[i1] = value1
					end
				end
				Layout.Parent = Row
				local config2 = {
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					TextSize = 16,
					Text = "Title",
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X,
					Font = Enum.Font.BuilderSans
				}
				local Title = Instance.new("TextLabel")
				Title.Name = "Title"
				
				if config2 ~= nil then
					for i2, value2 in config2 do
						Title[i2] = value2
					end
				end
				Title.Parent = Row
				local IsFill: boolean = p6 == "fill" or p6 == "wrapFill"
				local config3 = {
					LayoutOrder = 2,
					ZIndex = 2,
					Size = UDim2.fromOffset(if IsFill then 0 else 120, 30)
				}
				local Inline = Instance.new("Frame")
				Inline.Name = "Inline"
				
				if config3 ~= nil then
					for i3, value3 in config3 do
						Inline[i3] = value3
					end
				end
				Inline.Parent = Row
				
				if IsFill then
					local config4 = { FlexMode = Enum.UIFlexMode.Fill }
					local Flex = Instance.new("UIFlexItem")
					Flex.Name = "Flex"
					
					if config4 ~= nil then
						for i4, value4 in config4 do
							Flex[i4] = value4
						end
					end
					Flex.Parent = Inline
					local config5 = { MinSize = Vector2.new(120, 0) }
					local Min = Instance.new("UISizeConstraint")
					Min.Name = "Min"
					
					if config5 ~= nil then
						for i5, value5 in config5 do
							Min[i5] = value5
						end
					end
					Min.Parent = Inline
				elseif p6 == "shrink" then
					local config6 = { FlexMode = Enum.UIFlexMode.Shrink }
					local Flex = Instance.new("UIFlexItem")
					Flex.Name = "Flex"
					
					if config6 ~= nil then
						for i6, value6 in config6 do
							Flex[i6] = value6
						end
					end
					Flex.Parent = Inline
				end
				if p6 == "wrapFill" then
					local config7 = {
						Position = UDim2.fromOffset(XOffset - 30, 0),
						Size = UDim2.fromOffset(30, 30)
					}
					local Icon = Instance.new("Frame")
					Icon.Name = "Icon"
					
					if config7 ~= nil then
						for i7, value7 in config7 do
							Icon[i7] = value7
						end
					end
					Icon.Parent = Parent
					
					return
				else
					local config8 = { LayoutOrder = 3, Size = UDim2.fromOffset(30, 30) }
					local Icon1 = Instance.new("Frame")
					Icon1.Name = "Icon"
					
					if config8 ~= nil then
						for i8, value8 in config8 do
							Icon1[i8] = value8
						end
					end
					Icon1.Parent = Row
				end
			end, {
				"/Row/Title",
				"/Row/Inline",
				if p6 == "wrapFill" then "/Icon" else "/Row/Icon"
			})
		end
		
		ItFunction("(a) Fill with MinSize in a clipped row: the icon sits after the inline form, so it is visible when wide", function()
			-- upvalues: probe (copy), ExpectFunction (upval)
			local Fill, Fill2 = probe("fill", 400)
			ExpectFunction(Fill["/Row/Inline"].width).toBe(400 - Fill["/Row/Title"].width - 16 - 30)
			ExpectFunction(Fill["/Row/Icon"].x).toBe(370)
			ExpectFunction(Fill).toEqual(Fill2)
			local Fill1, Fill2_1 = probe("fill", 120)
			ExpectFunction(Fill1["/Row/Inline"].width).toBe(120)
			ExpectFunction(Fill1["/Row/Icon"].x).toBeGreaterThan(120)
			ExpectFunction(Fill1).toEqual(Fill2_1)
		end)
		ItFunction("(b) Shrink inline form: it shrinks to 48 at 120 and the icon stays visible next to it at every width", function()
			-- upvalues: probe (copy), ExpectFunction (upval)
			local Shrink = probe("shrink", 400)
			ExpectFunction(Shrink["/Row/Inline"].width).toBe(120)
			ExpectFunction(Shrink["/Row/Icon"].x).toBe(Shrink["/Row/Title"].width + 8 + 120 + 8)
			local Shrink1, Shrink2 = probe("shrink", 120)
			ExpectFunction(Shrink1["/Row/Inline"].width).toBe(120 - Shrink1["/Row/Title"].width - 16 - 30)
			ExpectFunction(Shrink1["/Row/Icon"].x).toBe(90)
			ExpectFunction(Shrink1).toEqual(Shrink2)
		end)
		ItFunction("(c) plain Wraps: the icon follows the inline form to the next line, so both are hidden when narrow", function()
			-- upvalues: probe (copy), ExpectFunction (upval)
			local Wrap, Wrap2 = probe("wrap", 120)
			ExpectFunction(Wrap["/Row/Inline"].y).toBe(38)
			ExpectFunction(Wrap["/Row/Icon"].y).toBeGreaterThan(30)
			ExpectFunction(Wrap).toEqual(Wrap2)
		end)
		ItFunction("(c2) Wraps + Fill MinSize + icon behind the row's right edge: inline when wide, icon when narrow", function()
			-- upvalues: probe (copy), ExpectFunction (upval)
			local WrapFill, WrapFill2 = probe("wrapFill", 400)
			ExpectFunction(WrapFill["/Row/Inline"].y).toBe(0)
			ExpectFunction(WrapFill["/Row/Inline"].x + WrapFill["/Row/Inline"].width).toBe(400)
			ExpectFunction(WrapFill).toEqual(WrapFill2)
			local NewWidth = WrapFill["/Row/Title"].width + 8 + 120
			local WrapFill1, WrapFill2_1 = probe("wrapFill", NewWidth)
			ExpectFunction(WrapFill1["/Row/Inline"].y).toBe(0)
			ExpectFunction(WrapFill1["/Row/Inline"].width).toBe(120)
			ExpectFunction(WrapFill1).toEqual(WrapFill2_1)
			local WrapFill3, WrapFill2_2 = probe("wrapFill", NewWidth - 1)
			ExpectFunction(WrapFill3["/Row/Inline"].y).toBe(38)
			ExpectFunction(WrapFill3["/Icon"].y).toBe(0)
			ExpectFunction(WrapFill3).toEqual(WrapFill2_2)
			local WrapFill4, WrapFill2_3 = probe("wrapFill", 120)
			ExpectFunction(WrapFill4["/Row/Inline"].y).toBe(38)
			ExpectFunction(WrapFill4["/Icon"].x).toBe(90)
			ExpectFunction(WrapFill4).toEqual(WrapFill2_3)
		end)
	end)
end)
DescribeFunction("engine layout claims (after layout)", function()
	-- upvalues: List (copy), WaitUntilModule (copy), ItFunction (copy), ExpectFunction (copy), WaitForLayoutModule (copy)
	local function menu()
		-- upvalues: List (upval), WaitUntilModule (upval)
		local CoreGui, CoreGui2 = game:GetService("CoreGui")
		local Gui = Instance.new("ScreenGui")
		Gui.Name = "Gui"
		
		if CoreGui2 ~= nil then
			for i, value in CoreGui2 do
				Gui[i] = value
			end
		end
		Gui.Parent = CoreGui
		table.insert(List, function()
			-- upvalues: Gui (copy)
			Gui:Destroy()
		end)
		local config = {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(504, 109),
			Size = UDim2.fromOffset(400, 350)
		}
		local Holder = Instance.new("Frame")
		Holder.Name = "Holder"
		
		if config ~= nil then
			for i1, value1 in config do
				Holder[i1] = value1
			end
		end
		Holder.Parent = Gui
		local config1 = {
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y
		}
		local Scroller = Instance.new("ScrollingFrame")
		Scroller.Name = "Scroller"
		
		if config1 ~= nil then
			for i2, value2 in config1 do
				Scroller[i2] = value2
			end
		end
		Scroller.Parent = Holder
		local config2 = {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}
		local Column = Instance.new("Frame")
		Column.Name = "Column"
		
		if config2 ~= nil then
			for i3, value3 in config2 do
				Column[i3] = value3
			end
		end
		Column.Parent = Scroller
		local config3 = {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		local Layout = Instance.new("UIListLayout")
		Layout.Name = "Layout"
		
		if config3 ~= nil then
			for i4, value4 in config3 do
				Layout[i4] = value4
			end
		end
		Layout.Parent = Column
		local config4 = {
			PaddingTop = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8)
		}
		local Padding = Instance.new("UIPadding")
		Padding.Name = "Padding"
		
		if config4 ~= nil then
			for i6, value5 in config4 do
				Padding[i6] = value5
			end
		end
		Padding.Parent = Column
		local t = {}
		
		for i5 = 1, 20 do
			local config5 = {
				BackgroundTransparency = 1,
				LayoutOrder = i5,
				Size = UDim2.new(1, 0, 0, 40),
				AutomaticSize = Enum.AutomaticSize.X
			}
			local ImageButton = Instance.new("ImageButton")
			ImageButton.Name = `Row{i5}`
			
			if config5 ~= nil then
				for i7, value6 in config5 do
					ImageButton[i7] = value6
				end
			end
			ImageButton.Parent = Column
			local config6 = {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout1 = Instance.new("UIListLayout")
			Layout1.Name = "Layout"
			
			if config6 ~= nil then
				for i8, value7 in config6 do
					Layout1[i8] = value7
				end
			end
			Layout1.Parent = ImageButton
			local config7 = {
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10)
			}
			local Padding1 = Instance.new("UIPadding")
			Padding1.Name = "Padding"
			
			if config7 ~= nil then
				for i9, value8 in config7 do
					Padding1[i9] = value8
				end
			end
			Padding1.Parent = ImageButton
			local config8 = {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				AutomaticSize = Enum.AutomaticSize.XY
			}
			local Wrapper = Instance.new("Frame")
			Wrapper.Name = "Wrapper"
			
			if config8 ~= nil then
				for i10, value9 in config8 do
					Wrapper[i10] = value9
				end
			end
			Wrapper.Parent = ImageButton
			local config9 = { FlexMode = Enum.UIFlexMode.Fill }
			local FlexItem = Instance.new("UIFlexItem")
			FlexItem.Name = "FlexItem"
			
			if config9 ~= nil then
				for i11, value10 in config9 do
					FlexItem[i11] = value10
				end
			end
			FlexItem.Parent = Wrapper
			local config10 = {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
			local Layout2 = Instance.new("UIListLayout")
			Layout2.Name = "Layout"
			
			if config10 ~= nil then
				for i12, value11 in config10 do
					Layout2[i12] = value11
				end
			end
			Layout2.Parent = Wrapper
			local config11 = {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				TextSize = 16,
				AutomaticSize = Enum.AutomaticSize.XY,
				Text = `Sort number {i5}`,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd
			}
			local Title = Instance.new("TextLabel")
			Title.Name = "Title"
			
			if config11 ~= nil then
				for i13, value12 in config11 do
					Title[i13] = value12
				end
			end
			Title.Parent = Wrapper
			local config12 = { FlexMode = Enum.UIFlexMode.Fill }
			local FlexItem1 = Instance.new("UIFlexItem")
			FlexItem1.Name = "FlexItem"
			
			if config12 ~= nil then
				for i14, value13 in config12 do
					FlexItem1[i14] = value13
				end
			end
			FlexItem1.Parent = Title
			
			if i5 == 9 then
				t = { row = ImageButton, wrapper = Wrapper, title = Title }
			end
		end
		WaitUntilModule(function(): boolean
			-- upvalues: t (ref)
			return t.title.AbsoluteSize.X > 0
		end, "the menu laid out")
		task.wait()
		
		return Holder, Scroller, t
	end
	
	ItFunction("E11: a straddling row keeps a stale position past the window after a move, and reads right once inside", function()
		-- upvalues: menu (copy), ExpectFunction (upval)
		local MenuResult, MenuResult2, MenuResult3 = menu()
		MenuResult.Position = UDim2.fromOffset(104, 109)
		task.wait()
		task.wait()
		local NewX = MenuResult3.row.AbsolutePosition.X + 10
		ExpectFunction(NewX).toBe(122)
		ExpectFunction(MenuResult2.AbsolutePosition.Y + MenuResult2.AbsoluteSize.Y).toBeLessThanOrEqual(MenuResult3.title.AbsolutePosition.Y)
		ExpectFunction(MenuResult3.title.AbsolutePosition.X).never.toBe(NewX)
		MenuResult2.CanvasPosition = Vector2.new(0, 200)
		ExpectFunction({
			MenuResult3.wrapper.AbsolutePosition.X,
			MenuResult3.title.AbsolutePosition.X
		}).toEqual({ NewX, NewX })
		task.wait()
		ExpectFunction({
			MenuResult3.wrapper.AbsolutePosition.X,
			MenuResult3.title.AbsolutePosition.X
		}).toEqual({ NewX, NewX })
	end)
	
	local function card(YOffset)
		-- upvalues: List (upval), WaitUntilModule (upval)
		local CoreGui, CoreGui2 = game:GetService("CoreGui")
		local Gui = Instance.new("ScreenGui")
		Gui.Name = "Gui"
		
		if CoreGui2 ~= nil then
			for i, value in CoreGui2 do
				Gui[i] = value
			end
		end
		Gui.Parent = CoreGui
		table.insert(List, function()
			-- upvalues: Gui (copy)
			Gui:Destroy()
		end)
		local config = {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(400, YOffset)
		}
		local Panel = Instance.new("Frame")
		Panel.Name = "Panel"
		
		if config ~= nil then
			for i1, value1 in config do
				Panel[i1] = value1
			end
		end
		Panel.Parent = Gui
		local config1 = {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, 53),
			Size = UDim2.new(1, 0, 1, -53)
		}
		local Holder = Instance.new("Frame")
		Holder.Name = "Holder"
		
		if config1 ~= nil then
			for i2, value2 in config1 do
				Holder[i2] = value2
			end
		end
		Holder.Parent = Panel
		WaitUntilModule(function(): boolean
			-- upvalues: Holder (copy)
			return Holder.AbsoluteSize.X > 0
		end, "the card laid out")
		task.wait()
		
		return Panel, Holder
	end
	
	ItFunction("E14: a tag-sized scroller parented into a laid-out card reads 0 x 0 until its style pass", function()
		-- upvalues: card (copy), WaitForLayoutModule (upval), ExpectFunction (upval)
		local CardResult, CardResult2 = card(300)
		local Sheet = Instance.new("StyleSheet")
		Sheet.Name = "Sheet"
		Sheet.Parent = CardResult.Parent
		local config = { Selector = ".fill" }
		local Rule = Instance.new("StyleRule")
		Rule.Name = "Rule"
		
		if config ~= nil then
			for i, value in config do
				Rule[i] = value
			end
		end
		Rule.Parent = Sheet
		Rule:SetProperty("Size", UDim2.fromScale(1, 1))
		local Parent = CardResult.Parent
		local config1 = { StyleSheet = Sheet }
		local Link = Instance.new("StyleLink")
		Link.Name = "Link"
		
		if config1 ~= nil then
			for i1, value1 in config1 do
				Link[i1] = value1
			end
		end
		Link.Parent = Parent
		WaitForLayoutModule(CardResult)
		local t = {}
		local Scroller = Instance.new("ScrollingFrame")
		Scroller.Name = "Scroller"
		
		if t ~= nil then
			for i2, value2 in t do
				Scroller[i2] = value2
			end
		end
		Scroller.Parent = nil
		Scroller:AddTag("fill")
		Scroller.Parent = CardResult2
		ExpectFunction(Scroller.AbsoluteSize).toEqual(Vector2.new(0, 0))
		WaitForLayoutModule(CardResult)
		ExpectFunction(Scroller.AbsoluteSize).toEqual(Vector2.new(400, 247))
		CardResult.Size = UDim2.fromOffset(400, 48)
		task.wait()
		ExpectFunction(CardResult2.AbsoluteSize).toEqual(Vector2.new(400, -5))
	end)
end)