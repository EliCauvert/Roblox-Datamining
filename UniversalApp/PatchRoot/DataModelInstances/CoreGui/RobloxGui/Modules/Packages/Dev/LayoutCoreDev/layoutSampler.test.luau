local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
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

local function sampleMount(YOffset)
	-- upvalues: List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.Size = UDim2.fromOffset(500, 300)
	Root.Parent = ScreenGui
	local Box = Instance.new("Frame")
	Box.Name = "Box"
	Box.Size = UDim2.fromOffset(100, 50)
	Box.Position = UDim2.fromOffset(0, YOffset)
	Box.Parent = Root
	WaitForLayoutModule(Root)
	
	return LayoutSamplerModule.sampleLayout(Root)
end

DescribeFunction("diffLayout by path", function()
	-- upvalues: ItFunction (copy), sampleMount (copy), ExpectFunction (copy), LayoutSamplerModule (copy)
	ItFunction("reports an untagged element that sits elsewhere in another mount", function()
		-- upvalues: sampleMount (upval), ExpectFunction (upval), LayoutSamplerModule (upval)
		local SampleMountResult = sampleMount(0)
		local SampleMountResult1 = sampleMount(20)
		ExpectFunction(LayoutSamplerModule.diffLayout(SampleMountResult, SampleMountResult1, "instance")).toEqual({})
		ExpectFunction(LayoutSamplerModule.diffLayout(SampleMountResult, SampleMountResult1, "key")).toEqual({})
		ExpectFunction(LayoutSamplerModule.diffLayout(SampleMountResult, SampleMountResult1, "path")).toEqual({
			ExpectFunction.objectContaining({
				path = "/Box",
				from = ExpectFunction.objectContaining({ y = 0 }),
				to = ExpectFunction.objectContaining({ y = 20 })
			})
		})
	end)
	ItFunction("reports nothing when the mounts draw the same rects", function()
		-- upvalues: ExpectFunction (upval), LayoutSamplerModule (upval), sampleMount (upval)
		ExpectFunction(LayoutSamplerModule.diffLayout(sampleMount(20), sampleMount(20), "path")).toEqual({})
	end)
end)

local function sampleScroller(YOffset, Callback: (any) -> ())
	-- upvalues: List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.BackgroundTransparency = 1
	Root.Size = UDim2.fromOffset(500, 400)
	Root.Parent = ScreenGui
	local Scroller = Instance.new("ScrollingFrame")
	Scroller.Name = "Scroller"
	Scroller.BackgroundTransparency = 1
	Scroller.Size = UDim2.fromOffset(300, 100)
	Scroller.Position = UDim2.fromOffset(0, YOffset)
	Scroller.CanvasSize = UDim2.fromOffset(0, 1000)
	Scroller.Parent = Root
	Callback(Scroller)
	WaitForLayoutModule(Root)
	
	return LayoutSamplerModule.sampleLayout(Root), Scroller
end

local function _(Parent, Name, YOffset, p1)
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.Size = UDim2.fromOffset(50, 20)
	Frame.Position = UDim2.fromOffset(0, YOffset)
	Frame.BackgroundTransparency = if p1 then 0 else 1
	Frame.Parent = Parent
	
	return Frame
end

DescribeFunction("diffLayout compares only what is on screen", function()
	-- upvalues: ItFunction (copy), sampleScroller (copy), LayoutSamplerModule (copy), ExpectFunction (copy)
	ItFunction("ignores a cell scrolled out of the scroller's window that moved, and still reports one inside it", function()
		-- upvalues: sampleScroller (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
		local function _(YOffset1, YOffset)
			-- upvalues: sampleScroller (upval)
			return (sampleScroller(0, function(Parent)
				-- upvalues: YOffset1 (copy), YOffset (copy)
				local Far = Instance.new("Frame")
				Far.Name = "Far"
				Far.Size = UDim2.fromOffset(50, 20)
				Far.Position = UDim2.fromOffset(0, YOffset1)
				Far.BackgroundTransparency = 0
				Far.Parent = Parent
				local Near = Instance.new("Frame")
				Near.Name = "Near"
				Near.Size = UDim2.fromOffset(50, 20)
				Near.Position = UDim2.fromOffset(0, YOffset)
				Near.BackgroundTransparency = 0
				Near.Parent = Parent
			end))
		end
		
		local DiffLayoutFunction = LayoutSamplerModule.diffLayout
		local YOffset = 500
		local YOffset1 = 10
		local SampleScrollerResult = sampleScroller(0, function(Parent)
			-- upvalues: YOffset (copy), YOffset1 (copy)
			local Far = Instance.new("Frame")
			Far.Name = "Far"
			Far.Size = UDim2.fromOffset(50, 20)
			Far.Position = UDim2.fromOffset(0, YOffset)
			Far.BackgroundTransparency = 0
			Far.Parent = Parent
			local Near = Instance.new("Frame")
			Near.Name = "Near"
			Near.Size = UDim2.fromOffset(50, 20)
			Near.Position = UDim2.fromOffset(0, YOffset1)
			Near.BackgroundTransparency = 0
			Near.Parent = Parent
		end)
		local YOffset2 = 600
		local YOffset3 = 30
		local Path = DiffLayoutFunction(SampleScrollerResult, sampleScroller(0, function(Parent)
			-- upvalues: YOffset2 (copy), YOffset3 (copy)
			local Far = Instance.new("Frame")
			Far.Name = "Far"
			Far.Size = UDim2.fromOffset(50, 20)
			Far.Position = UDim2.fromOffset(0, YOffset2)
			Far.BackgroundTransparency = 0
			Far.Parent = Parent
			local Near = Instance.new("Frame")
			Near.Name = "Near"
			Near.Size = UDim2.fromOffset(50, 20)
			Near.Position = UDim2.fromOffset(0, YOffset3)
			Near.BackgroundTransparency = 0
			Near.Parent = Parent
		end), "path")
		ExpectFunction(#Path).toBe(1)
		ExpectFunction(Path[1].path).toBe("/Scroller/Near")
	end)
end)
DescribeFunction("sampleLayout counts a ScrollingFrame as clipping even with ClipsDescendants false", function()
	-- upvalues: ItFunction (copy), sampleScroller (copy), ExpectFunction (copy)
	ItFunction("keeps an element half past the window's edge on screen and drops one wholly past it", function()
		-- upvalues: sampleScroller (upval), ExpectFunction (upval)
		local SampleScrollerResult = sampleScroller(0, function(Parent)
			Parent.ClipsDescendants = false
			local Half = Instance.new("Frame")
			Half.Name = "Half"
			Half.Size = UDim2.fromOffset(50, 20)
			Half.Position = UDim2.fromOffset(0, 10)
			Half.BackgroundTransparency = 0
			Half.Parent = Parent
			Half.Position = UDim2.fromOffset(280, 10)
			local Past = Instance.new("Frame")
			Past.Name = "Past"
			Past.Size = UDim2.fromOffset(50, 20)
			Past.Position = UDim2.fromOffset(0, 40)
			Past.BackgroundTransparency = 0
			Past.Parent = Parent
			Past.Position = UDim2.fromOffset(320, 40)
		end)
		ExpectFunction(SampleScrollerResult.byPath["/Scroller/Half"].isOnScreen).toBe(true)
		ExpectFunction(SampleScrollerResult.byPath["/Scroller/Past"].isOnScreen).toBe(false)
	end)
end)
DescribeFunction("diffLayout compares only what was drawn", function()
	-- upvalues: ItFunction (copy), sampleScroller (copy), ExpectFunction (copy), LayoutSamplerModule (copy)
	ItFunction("does not report a container that drew nothing when it moves", function()
		-- upvalues: sampleScroller (upval), ExpectFunction (upval), LayoutSamplerModule (upval)
		ExpectFunction(LayoutSamplerModule.diffLayout(sampleScroller(104, function(Parent)
			local Hidden = Instance.new("Frame")
			Hidden.Name = "Hidden"
			Hidden.Size = UDim2.fromOffset(50, 20)
			Hidden.Position = UDim2.fromOffset(0, 0)
			Hidden.BackgroundTransparency = 1
			Hidden.Parent = Parent
		end), sampleScroller(183, function(Parent)
			local Hidden = Instance.new("Frame")
			Hidden.Name = "Hidden"
			Hidden.Size = UDim2.fromOffset(50, 20)
			Hidden.Position = UDim2.fromOffset(0, 0)
			Hidden.BackgroundTransparency = 1
			Hidden.Parent = Parent
		end), "path")).toEqual({})
	end)
	ItFunction("does not count a placeholder that was replaced as drawn content of the container", function()
		-- upvalues: sampleScroller (upval), ExpectFunction (upval), LayoutSamplerModule (upval)
		ExpectFunction(LayoutSamplerModule.diffLayout(sampleScroller(104, function(Parent)
			local Loading = Instance.new("Frame")
			Loading.Name = "Loading"
			Loading.Size = UDim2.fromOffset(50, 20)
			Loading.Position = UDim2.fromOffset(0, 0)
			Loading.BackgroundTransparency = 0
			Loading.Parent = Parent
		end), sampleScroller(183, function(Parent)
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			Row.Size = UDim2.fromOffset(50, 20)
			Row.Position = UDim2.fromOffset(0, 0)
			Row.BackgroundTransparency = 0
			Row.Parent = Parent
		end), "path")).toEqual({})
	end)
	ItFunction("reports the container and the row when a drawn row was in it", function()
		-- upvalues: sampleScroller (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
		local function _(p1)
			-- upvalues: sampleScroller (upval)
			return (sampleScroller(p1, function(Parent)
				local Row = Instance.new("Frame")
				Row.Name = "Row"
				Row.Size = UDim2.fromOffset(50, 20)
				Row.Position = UDim2.fromOffset(0, 0)
				Row.BackgroundTransparency = 0
				Row.Parent = Parent
			end))
		end
		
		local List = {}
		
		for _, value in LayoutSamplerModule.diffLayout(sampleScroller(104, function(Parent)
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			Row.Size = UDim2.fromOffset(50, 20)
			Row.Position = UDim2.fromOffset(0, 0)
			Row.BackgroundTransparency = 0
			Row.Parent = Parent
		end), sampleScroller(183, function(Parent)
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			Row.Size = UDim2.fromOffset(50, 20)
			Row.Position = UDim2.fromOffset(0, 0)
			Row.BackgroundTransparency = 0
			Row.Parent = Parent
		end), "path") do
			table.insert(List, value.path)
		end
		ExpectFunction(List).toEqual({ "/Scroller", "/Scroller/Row" })
	end)
end)

local function styleBackground(Parent, p1, BackgroundTransparencyStyled)
	local StyleSheet = Instance.new("StyleSheet")
	StyleSheet.Parent = Parent.Parent
	local StyleRule = Instance.new("StyleRule")
	StyleRule.Selector = `.{p1}`
	StyleRule:SetProperty("BackgroundTransparency", BackgroundTransparencyStyled)
	StyleRule.Parent = StyleSheet
	local StyleLink = Instance.new("StyleLink")
	StyleLink.StyleSheet = StyleSheet
	StyleLink.Parent = Parent.Parent
end

DescribeFunction("diffLayout reads what the style sheet leaves drawn", function()
	-- upvalues: sampleScroller (copy), styleBackground (copy), WaitUntilModule (copy), LayoutSamplerModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function scene(p1, BackgroundTransparencyStyled)
		-- upvalues: sampleScroller (upval), styleBackground (upval), WaitUntilModule (upval), LayoutSamplerModule (upval)
		local v1 = nil
		local Object = nil
		sampleScroller(p1, function(Parent)
			-- upvalues: v1 (ref), Object (ref), styleBackground (upval), BackgroundTransparencyStyled (copy)
			v1 = Parent
			local Row = Instance.new("Frame")
			Row.Name = "Row"
			Row.Size = UDim2.fromOffset(50, 20)
			Row.Position = UDim2.fromOffset(0, 0)
			Row.BackgroundTransparency = 0
			Row.Parent = Parent
			Object = Row
			Object:AddTag("sheeted")
			styleBackground(Parent.Parent, "sheeted", BackgroundTransparencyStyled)
		end)
		WaitUntilModule(function(): boolean
			-- upvalues: Object (ref), BackgroundTransparencyStyled (copy)
			return Object:GetStyled("BackgroundTransparency") == BackgroundTransparencyStyled
		end, "the style sheet applied to the row")
		
		return LayoutSamplerModule.sampleLayout(v1.Parent)
	end
	
	ItFunction("does not report a container whose only content the sheet makes transparent", function()
		-- upvalues: ExpectFunction (upval), LayoutSamplerModule (upval), scene (copy)
		ExpectFunction(LayoutSamplerModule.diffLayout(scene(104, 1), scene(183, 1), "path")).toEqual({})
	end)
	ItFunction("still reports the container and the row when the sheet leaves the row drawn", function()
		-- upvalues: LayoutSamplerModule (upval), scene (copy), ExpectFunction (upval)
		local List = {}
		
		for _, value in LayoutSamplerModule.diffLayout(scene(104, 0), scene(183, 0), "path") do
			table.insert(List, value.path)
		end
		ExpectFunction(List).toEqual({ "/Scroller", "/Scroller/Row" })
	end)
end)
DescribeFunction("diffLayout by key", function()
	-- upvalues: sampleScroller (copy), ItFunction (copy), ExpectFunction (copy), LayoutSamplerModule (copy)
	local function _(p1, YOffset)
		-- upvalues: sampleScroller (upval)
		return (sampleScroller(0, function(Parent)
			-- upvalues: p1 (copy), YOffset (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, p1 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end))
	end
	
	ItFunction("keys an element under its nearest keyed ancestor", function()
		-- upvalues: sampleScroller (upval), ExpectFunction (upval)
		local v1 = 1
		local YOffset = 0
		ExpectFunction(sampleScroller(0, function(Parent)
			-- upvalues: v1 (copy), YOffset (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, v1 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end).byKey["group[2] > pill[1] > icon[1]"].testId).toBe("icon")
	end)
	ItFunction("compares an icon with the same pill's icon when pills mount ahead, and reports one that moved in its pill", function()
		-- upvalues: ExpectFunction (upval), LayoutSamplerModule (upval), sampleScroller (upval)
		local DiffLayoutFunction = LayoutSamplerModule.diffLayout
		local v2 = 0
		local YOffset1 = 0
		local SampleScrollerResult = sampleScroller(0, function(Parent)
			-- upvalues: v2 (copy), YOffset1 (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, v2 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset1)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end)
		local v3 = 3
		local YOffset2 = 0
		ExpectFunction(DiffLayoutFunction(SampleScrollerResult, sampleScroller(0, function(Parent)
			-- upvalues: v3 (copy), YOffset2 (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, v3 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset2)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end), "key")).toEqual({})
		local DiffLayoutFunction1 = LayoutSamplerModule.diffLayout
		local v4 = 0
		local YOffset3 = 0
		local SampleScrollerResult1 = sampleScroller(0, function(Parent)
			-- upvalues: v4 (copy), YOffset3 (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, v4 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset3)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end)
		local v5 = 3
		local YOffset = 5
		local Key = DiffLayoutFunction1(SampleScrollerResult1, sampleScroller(0, function(Parent)
			-- upvalues: v5 (copy), YOffset (copy)
			local function _(Parent, Name, YOffset, YOffset1)
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 1
				Frame.Parent = Parent
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, YOffset1)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			
			local First = Instance.new("Frame")
			First.Name = "First"
			First.Size = UDim2.fromOffset(50, 20)
			First.Position = UDim2.fromOffset(0, 0)
			First.BackgroundTransparency = 1
			First.Parent = Parent
			First:AddTag("data-testid=group")
			
			for i = 1, v5 do
				local Frame = Instance.new("Frame")
				Frame.Name = `Pill{i}`
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, 0)
				Frame.BackgroundTransparency = 1
				Frame.Parent = First
				Frame:AddTag("data-testid=pill")
				local Icon = Instance.new("Frame")
				Icon.Name = "Icon"
				Icon.Size = UDim2.fromOffset(50, 20)
				Icon.Position = UDim2.fromOffset(0, 0)
				Icon.BackgroundTransparency = 0
				Icon.Parent = Frame
				Icon:AddTag("data-testid=icon")
			end
			local Second = Instance.new("Frame")
			Second.Name = "Second"
			Second.Size = UDim2.fromOffset(50, 20)
			Second.Position = UDim2.fromOffset(0, 40)
			Second.BackgroundTransparency = 1
			Second.Parent = Parent
			Second:AddTag("data-testid=group")
			local Pill = Instance.new("Frame")
			Pill.Name = "Pill"
			Pill.Size = UDim2.fromOffset(50, 20)
			Pill.Position = UDim2.fromOffset(0, 0)
			Pill.BackgroundTransparency = 1
			Pill.Parent = Second
			Pill:AddTag("data-testid=pill")
			local Icon = Instance.new("Frame")
			Icon.Name = "Icon"
			Icon.Size = UDim2.fromOffset(50, 20)
			Icon.Position = UDim2.fromOffset(0, YOffset)
			Icon.BackgroundTransparency = 0
			Icon.Parent = Pill
			Icon:AddTag("data-testid=icon")
		end), "key")
		ExpectFunction(#Key).toBe(1)
		ExpectFunction(Key[1].name).toBe("group[2] > pill[1] > icon[1]")
	end)
end)
DescribeFunction("diffLayout by path ignores mount order", function()
	-- upvalues: sampleScroller (copy), ItFunction (copy), ExpectFunction (copy), LayoutSamplerModule (copy)
	local function _(p2, p3)
		-- upvalues: sampleScroller (upval)
		return (sampleScroller(0, function(Parent)
			-- upvalues: p2 (copy), p3 (copy)
			for _, Name in p2 do
				local YOffset = if Name == "Beta" then p3 else 0
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 0
				Frame.Parent = Parent
			end
		end))
	end
	
	ItFunction("compares clean when siblings were appended in another order, and reports a sibling that moved", function()
		-- upvalues: sampleScroller (upval), ExpectFunction (upval), LayoutSamplerModule (upval)
		local list = { "Alpha", "Beta" }
		local v5 = 30
		local SampleScrollerResult = sampleScroller(0, function(Parent)
			-- upvalues: list (copy), v5 (copy)
			for _, Name in list do
				local YOffset = if Name == "Beta" then v5 else 0
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 0
				Frame.Parent = Parent
			end
		end)
		local list1 = { "Beta", "Alpha" }
		local v6 = 30
		ExpectFunction(LayoutSamplerModule.diffLayout(SampleScrollerResult, sampleScroller(0, function(Parent)
			-- upvalues: list1 (copy), v6 (copy)
			for _, Name in list1 do
				local YOffset = if Name == "Beta" then v6 else 0
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 0
				Frame.Parent = Parent
			end
		end), "path")).toEqual({})
		local Names = { "Beta", "Alpha" }
		local v7 = 40
		local Path = LayoutSamplerModule.diffLayout(SampleScrollerResult, sampleScroller(0, function(Parent)
			-- upvalues: Names (copy), v7 (copy)
			for _, Name in Names do
				local YOffset = if Name == "Beta" then v7 else 0
				local Frame = Instance.new("Frame")
				Frame.Name = Name
				Frame.Size = UDim2.fromOffset(50, 20)
				Frame.Position = UDim2.fromOffset(0, YOffset)
				Frame.BackgroundTransparency = 0
				Frame.Parent = Parent
			end
		end), "path")
		ExpectFunction(#Path).toBe(1)
		ExpectFunction(Path[1].path).toBe("/Scroller/Beta")
	end)
end)
DescribeFunction("diffLayout by order", function()
	-- upvalues: List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function sampleTiles(List1, YOffset)
		-- upvalues: List (upval), WaitForLayoutModule (upval), LayoutSamplerModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Root = Instance.new("Frame")
		Root.Name = "Root"
		Root.Size = UDim2.fromOffset(500, 300)
		Root.Parent = ScreenGui
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Root
		
		for i, Name in List1 do
			local Frame = Instance.new("Frame")
			Frame.Name = Name
			Frame.Size = UDim2.fromOffset(100, 50)
			Frame.LayoutOrder = if i == 3 then 5 else i * 2 - 1
			Frame.Parent = Root
		end
		local Filler = Instance.new("Frame")
		Filler.Name = "Filler"
		Filler.Size = UDim2.fromOffset(100, YOffset)
		Filler.LayoutOrder = 4
		Filler.BackgroundTransparency = 1
		Filler.Parent = Root
		WaitForLayoutModule(Root)
		
		return LayoutSamplerModule.sampleLayout(Root)
	end
	
	ItFunction("passes when slot keys are renamed and every tile keeps its position", function()
		-- upvalues: sampleTiles (copy), ExpectFunction (upval), LayoutSamplerModule (upval)
		ExpectFunction(LayoutSamplerModule.diffLayout(sampleTiles({ "item1", "item2", "item3" }, 0), sampleTiles({ "item4", "item5", "item6" }, 0), "order")).toEqual({})
	end)
	ItFunction("still fails when one tile sits 1 px lower, renamed or not", function()
		-- upvalues: sampleTiles (copy), LayoutSamplerModule (upval), ExpectFunction (upval)
		local SampleTilesResult = sampleTiles({ "item1", "item2", "item3" }, 0)
		
		for _, value in {
			{ "item1", "item2", "item3" },
			{ "item4", "item5", "item6" }
		} do
			local Copy = table.clone((LayoutSamplerModule.diffLayout(SampleTilesResult, sampleTiles(value, 1), "order")))
			
			for i = #Copy, 1, -1 do
				if Copy[i].name ~= "/@5" then
					table.remove(Copy, i)
				end
			end
			ExpectFunction(#Copy).toBe(1)
			ExpectFunction(Copy[1].from.y + 1).toBe(Copy[1].to.y)
		end
	end)
end)
DescribeFunction("diffLayoutPaired checks every element by exactly one pairing", function()
	-- upvalues: List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function sampleNamedTiles(List1)
		-- upvalues: List (upval), WaitForLayoutModule (upval), LayoutSamplerModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Root = Instance.new("Frame")
		Root.Name = "Root"
		Root.Size = UDim2.fromOffset(500, 300)
		Root.Parent = ScreenGui
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Root
		
		for i, Name in List1 do
			local Frame = Instance.new("Frame")
			Frame.Name = Name
			Frame.Size = UDim2.fromOffset(100, 50)
			Frame.LayoutOrder = i * 2 - 1
			Frame.Parent = Root
		end
		WaitForLayoutModule(Root)
		
		return LayoutSamplerModule.sampleLayout(Root)
	end
	
	ItFunction("reports nothing when renamed tiles keep their order slots", function()
		-- upvalues: LayoutSamplerModule (upval), sampleNamedTiles (copy), ExpectFunction (upval)
		local DiffLayoutPairedResult = LayoutSamplerModule.diffLayoutPaired(sampleNamedTiles({ "item1", "item2", "item3" }), sampleNamedTiles({ "item4", "item5", "item6" }))
		ExpectFunction(DiffLayoutPairedResult.changes).toEqual({})
		ExpectFunction(DiffLayoutPairedResult.unpaired).toEqual({})
	end)
	ItFunction("reports a tile with neither an order slot nor a surviving instance as unpaired", function()
		-- upvalues: LayoutSamplerModule (upval), sampleNamedTiles (copy), ExpectFunction (upval)
		local DiffLayoutPairedResult = LayoutSamplerModule.diffLayoutPaired(sampleNamedTiles({ "item1", "item2", "item3" }), sampleNamedTiles({ "item4", "item5" }))
		ExpectFunction(DiffLayoutPairedResult.changes).toEqual({})
		ExpectFunction(#DiffLayoutPairedResult.unpaired).toBe(1)
		ExpectFunction(string.find(DiffLayoutPairedResult.unpaired[1], "item3", 1, true) ~= nil).toBe(true)
	end)
end)
DescribeFunction("onLayoutFrames reads at the layout, not at the Heartbeat", function()
	-- upvalues: ItFunction (copy), List (copy), WaitForLayoutModule (copy), LayoutSamplerModule (copy), WaitUntilModule (copy), ExpectFunction (copy)
	ItFunction("gives a footer its settled Y in the first frame, where a Heartbeat read of the same frame gives a stale one", function()
		-- upvalues: List (upval), WaitForLayoutModule (upval), LayoutSamplerModule (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local StyleSheet = Instance.new("StyleSheet")
		StyleSheet.Parent = ScreenGui
		local StyleRule = Instance.new("StyleRule")
		StyleRule.Selector = ".sized"
		StyleRule.Parent = StyleSheet
		StyleRule:SetProperty("Size", UDim2.fromOffset(100, 40))
		local StyleLink = Instance.new("StyleLink")
		StyleLink.StyleSheet = StyleSheet
		StyleLink.Parent = ScreenGui
		WaitForLayoutModule(ScreenGui)
		local Frame = Instance.new("Frame")
		Frame.BackgroundTransparency = 1
		Frame.Size = UDim2.fromOffset(300, 300)
		Frame.Parent = ScreenGui
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Frame
		local Top = Instance.new("Frame")
		Top.Name = "Top"
		Top.BackgroundTransparency = 1
		Top.LayoutOrder = 1
		Top.Parent = Frame
		Top:AddTag("sized")
		local Footer = Instance.new("Frame")
		Footer.Name = "Footer"
		Footer.BackgroundTransparency = 1
		Footer.Size = UDim2.fromOffset(100, 10)
		Footer.LayoutOrder = 2
		Footer.Parent = Frame
		local List1 = {}
		table.insert(List, (LayoutSamplerModule.onLayoutFrames(function()
			-- upvalues: List1 (copy), Footer (copy), Frame (copy)
			table.insert(List1, Footer.AbsolutePosition.Y - Frame.AbsolutePosition.Y)
		end)))
		game:GetService("RunService").Heartbeat:Wait()
		local YDelta = Footer.AbsolutePosition.Y - Frame.AbsolutePosition.Y
		WaitUntilModule(function(): boolean
			-- upvalues: List1 (copy)
			return #List1 >= 4
		end, "four layout frames")
		ExpectFunction(List1[1]).toBe(40)
		ExpectFunction(List1[#List1]).toBe(40)
		ExpectFunction(YDelta).never.toBe(40)
	end)
end)
DescribeFunction("sampleLayout's fixpoint", function()
	-- upvalues: List (copy), WaitForLayoutModule (copy), ItFunction (copy), LayoutSamplerModule (copy), ExpectFunction (copy)
	local function mountAutoSized()
		-- upvalues: List (upval), WaitForLayoutModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Root = Instance.new("Frame")
		Root.Name = "Root"
		Root.Size = UDim2.fromOffset(500, 300)
		Root.Parent = ScreenGui
		Instance.new("UIListLayout").Parent = Root
		local Row = Instance.new("Frame")
		Row.Name = "Row"
		Row.AutomaticSize = Enum.AutomaticSize.Y
		Row.Size = UDim2.fromOffset(100, 0)
		Row.Parent = Root
		local Inner = Instance.new("Frame")
		Inner.Name = "Inner"
		Inner.Size = UDim2.fromOffset(50, 20)
		Inner.Parent = Row
		WaitForLayoutModule(Root)
		
		return Root, Inner
	end
	
	ItFunction("reads the same entries and rects as a later read once the layout has settled", function()
		-- upvalues: mountAutoSized (copy), LayoutSamplerModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		local MountAutoSizedResult, MountAutoSizedResult2 = mountAutoSized()
		MountAutoSizedResult2.Size = UDim2.fromOffset(50, 80)
		local SampleLayoutResult = LayoutSamplerModule.sampleLayout(MountAutoSizedResult)
		WaitForLayoutModule(MountAutoSizedResult)
		local SampleLayoutResult1 = LayoutSamplerModule.sampleLayout(MountAutoSizedResult)
		ExpectFunction(SampleLayoutResult.count).toBe(SampleLayoutResult1.count)
		
		for i, value in SampleLayoutResult1.byPath do
			local ByPathEntry = SampleLayoutResult.byPath[i]
			ExpectFunction(ByPathEntry).toBeDefined()
			ExpectFunction(ByPathEntry.rect).toEqual(value.rect)
			ExpectFunction(ByPathEntry.isOnScreen).toBe(value.isOnScreen)
			ExpectFunction(ByPathEntry.isSelfDrawing).toBe(value.isSelfDrawing)
		end
		ExpectFunction(#SampleLayoutResult1.unstable).toBe(0)
	end)
	ItFunction("reports no unstable path for a tree whose rects do not move between reads", function()
		-- upvalues: mountAutoSized (copy), ExpectFunction (upval), LayoutSamplerModule (upval)
		ExpectFunction(#LayoutSamplerModule.sampleLayout((mountAutoSized())).unstable).toBe(0)
	end)
end)