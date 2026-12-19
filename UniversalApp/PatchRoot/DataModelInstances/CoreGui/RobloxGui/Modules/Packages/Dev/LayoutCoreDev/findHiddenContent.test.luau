local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FindHiddenContentModule = require(script.Parent.findHiddenContent)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function mount(Vector)
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.Size = UDim2.fromOffset(Vector.X, Vector.Y)
	Root.Parent = ScreenGui
	
	return Root
end

local function scroller(Parent, YOffset)
	local Options = Instance.new("ScrollingFrame")
	Options.Name = "Options"
	Options.Size = UDim2.new(1, 0, 0, YOffset)
	Options.CanvasSize = UDim2.new()
	Options.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Options.ScrollingDirection = Enum.ScrollingDirection.Y
	Options.Parent = Parent
	Instance.new("UIListLayout").Parent = Options
	
	for i = 1, 5 do
		local Frame = Instance.new("Frame")
		Frame.Name = `Row{i}`
		Frame.Size = UDim2.new(1, 0, 0, 40)
		Frame.Parent = Options
	end
	return Options
end

local function _(p1)
	-- upvalues: FindHiddenContentModule (copy)
	local Kinds = {}
	
	for _, value in FindHiddenContentModule(p1) do
		table.insert(Kinds, value.kind)
	end
	return Kinds
end

DescribeFunction("findHiddenContent", function()
	-- upvalues: ItFunction (copy), mount (copy), scroller (copy), WaitUntilModule (copy), ExpectFunction (copy), FindHiddenContentModule (copy)
	ItFunction("reports a scroller with rows and a window under one row", function()
		-- upvalues: mount (upval), scroller (upval), WaitUntilModule (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local MountResult = mount(Vector2.new(300, 300))
		scroller(MountResult, 0)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy)
			return MountResult.Options.Row1.AbsoluteSize.Y > 0
		end, "rows laid out")
		local Kinds = {}
		
		for _, value in FindHiddenContentModule(MountResult) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({ "window" })
	end)
	ItFunction("reports a painted row cut by a clipping card", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local MountResult = mount(Vector2.new(300, 300))
		local Card = Instance.new("Frame")
		Card.Name = "Card"
		Card.ClipsDescendants = true
		Card.Size = UDim2.fromOffset(200, 17)
		Card.Parent = MountResult
		local Field = Instance.new("Frame")
		Field.Name = "Field"
		Field.Size = UDim2.fromOffset(200, 57)
		Field.Parent = Card
		WaitUntilModule(function(): boolean
			-- upvalues: Field (copy)
			return Field.AbsoluteSize.Y > 0
		end, "card laid out")
		local Kinds = {}
		
		for _, value in FindHiddenContentModule(MountResult) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({ "clipped" })
	end)
	ItFunction("does not report a row wholly past a vertical scroller's window, even a too wide one", function()
		-- upvalues: mount (upval), scroller (upval), WaitUntilModule (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local MountResult = mount(Vector2.new(300, 300))
		local ScrollerResult = scroller(MountResult, 100)
		local Row6 = Instance.new("Frame")
		Row6.Name = "Row6"
		Row6.Size = UDim2.new(2, 0, 0, 40)
		Row6.Parent = ScrollerResult
		WaitUntilModule(function(): boolean
			-- upvalues: Row6 (copy)
			return Row6.AbsolutePosition.Y >= 200
		end, "rows laid out")
		local Kinds = {}
		
		for _, value in FindHiddenContentModule(MountResult) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({})
	end)
	ItFunction("reports a child wholly outside a clipping frame", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local MountResult = mount(Vector2.new(300, 300))
		local Card = Instance.new("Frame")
		Card.Name = "Card"
		Card.ClipsDescendants = true
		Card.Size = UDim2.fromOffset(200, 17)
		Card.Parent = MountResult
		local Field = Instance.new("Frame")
		Field.Name = "Field"
		Field.Position = UDim2.fromOffset(0, 100)
		Field.Size = UDim2.fromOffset(200, 57)
		Field.Parent = Card
		WaitUntilModule(function(): boolean
			-- upvalues: Field (copy)
			return Field.AbsoluteSize.Y > 0
		end, "card laid out")
		local Kinds = {}
		
		for _, value in FindHiddenContentModule(MountResult) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({ "clipped" })
	end)
	ItFunction("is clean when the scroller shows a row and the card holds its row", function()
		-- upvalues: mount (upval), scroller (upval), WaitUntilModule (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local MountResult = mount(Vector2.new(300, 300))
		scroller(MountResult, 100)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy)
			return MountResult.Options.Row1.AbsoluteSize.Y > 0
		end, "rows laid out")
		local Kinds = {}
		
		for _, value in FindHiddenContentModule(MountResult) do
			table.insert(Kinds, value.kind)
		end
		ExpectFunction(Kinds).toEqual({})
	end)
	ItFunction("judges a root off screen only when it paints: a stroke-tagged wrapper does, a transparent one does not", function()
		-- upvalues: mount (upval), ExpectFunction (upval), FindHiddenContentModule (upval)
		local _Rect = Rect.new(Vector2.new(0, 0), Vector2.new(300, 300))
		local MountResult = mount(Vector2.new(300, 600))
		MountResult.BackgroundTransparency = 1
		ExpectFunction(#FindHiddenContentModule(MountResult, { screen = _Rect })).toBe(0)
		MountResult:AddTag("stroke-standard")
		local HiddenContentModule = FindHiddenContentModule(MountResult, { screen = _Rect })
		ExpectFunction(#HiddenContentModule).toBe(1)
		ExpectFunction(HiddenContentModule[1].kind).toBe("offscreen")
	end)
end)