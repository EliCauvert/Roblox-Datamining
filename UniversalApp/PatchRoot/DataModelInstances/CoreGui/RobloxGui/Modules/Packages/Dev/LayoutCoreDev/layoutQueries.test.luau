local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local LayoutQueriesModule = require(script.Parent.layoutQueries)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function mount(YOffset)
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(200, 100)
	Frame.Parent = ScreenGui
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.fromScale(1, 1)
	ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
	ScrollFrame.CanvasSize = UDim2.fromOffset(0, YOffset)
	ScrollFrame.Parent = Frame
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(200, 300)
	Frame1.Parent = ScrollFrame
	task.wait()
	
	return Frame, ScrollFrame
end

DescribeFunction("layoutQueries", function()
	-- upvalues: ItFunction (copy), mount (copy), LayoutQueriesModule (copy), ExpectFunction (copy)
	ItFunction("reaches the end of a canvas that covers its content", function()
		-- upvalues: mount (upval), LayoutQueriesModule (upval), ExpectFunction (upval)
		local ScrollBody = LayoutQueriesModule.findScrollBody((mount(300)))
		ExpectFunction(ScrollBody).never.toBeNil()
		LayoutQueriesModule.scrollToEnd(ScrollBody)
		task.wait()
		local ScrollReachResult = LayoutQueriesModule.scrollReach(ScrollBody)
		ExpectFunction(ScrollReachResult.isCanvasCoveringContent).toBe(true)
		ExpectFunction(ScrollReachResult.isEndInWindow).toBe(true)
	end)
	ItFunction("reports a canvas shorter than its content", function()
		-- upvalues: mount (upval), LayoutQueriesModule (upval), ExpectFunction (upval)
		local ScrollBody = LayoutQueriesModule.findScrollBody((mount(100)))
		LayoutQueriesModule.scrollToEnd(ScrollBody)
		task.wait()
		local ScrollReachResult = LayoutQueriesModule.scrollReach(ScrollBody)
		ExpectFunction(ScrollReachResult.isCanvasCoveringContent).toBe(false)
		ExpectFunction(ScrollReachResult.isEndInWindow).toBe(false)
	end)
	ItFunction("finds an object by the end of its testId", function()
		-- upvalues: mount (upval), ExpectFunction (upval), LayoutQueriesModule (upval)
		local MountResult = mount(300)
		local Frame = Instance.new("Frame")
		Frame.Parent = MountResult
		game:GetService("CollectionService"):AddTag(Frame, "data-testid=Dialog--close-affordance")
		ExpectFunction(LayoutQueriesModule.testIdEndingWith(MountResult, "--close-affordance")).toBe(Frame)
		ExpectFunction(LayoutQueriesModule.testIdEndingWith(MountResult, "--missing")).toBeNil()
	end)
end)
DescribeFunction("findNamed", function()
	-- upvalues: ItFunction (copy), List (copy), ExpectFunction (copy), LayoutQueriesModule (copy)
	ItFunction("finds a descendant of any depth by name, and nil when there is none", function()
		-- upvalues: List (upval), ExpectFunction (upval), LayoutQueriesModule (upval)
		local Frame = Instance.new("Frame")
		table.insert(List, function()
			-- upvalues: Frame (copy)
			Frame:Destroy()
		end)
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local Layer = Instance.new("Frame")
		Layer.Name = "Layer"
		Layer.Parent = Frame1
		ExpectFunction(LayoutQueriesModule.findNamed(Frame, "Layer")).toBe(Layer)
		ExpectFunction(LayoutQueriesModule.findNamed(Frame, "Missing")).toBeNil()
	end)
end)