local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local LayoutSamplerModule = require(script.Parent.layoutSampler)
local WatchScrollerMotionModule = require(script.Parent.watchScrollerMotion)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
DescribeFunction("watchScrollerMotion", function()
	-- upvalues: ItFunction (copy), List (copy), WatchScrollerMotionModule (copy), LayoutSamplerModule (copy), ExpectFunction (copy)
	ItFunction("keeps a run going while a Heartbeat spring moves a scroller and ends it at rest", function()
		-- upvalues: List (upval), WatchScrollerMotionModule (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(200, 200)
		Frame.Parent = ScreenGui
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.fromScale(1, 1)
		ScrollFrame.CanvasSize = UDim2.fromOffset(0, 2000)
		ScrollFrame.Parent = Frame
		local HeartbeatConnection = nil
		
		local function startSpring()
			-- upvalues: HeartbeatConnection (ref), ScrollFrame (copy)
			HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function()
				-- upvalues: ScrollFrame (upval), HeartbeatConnection (upval)
				local Value = 400 - ScrollFrame.CanvasPosition.Y
				local NewY = if math.abs(Value) < 1 then 400 else ScrollFrame.CanvasPosition.Y + Value * 0.3
				ScrollFrame.CanvasPosition = Vector2.new(0, NewY)
				
				if NewY == 400 and HeartbeatConnection ~= nil then
					HeartbeatConnection:Disconnect()
				end
			end)
		end
		
		table.insert(List, function()
			-- upvalues: HeartbeatConnection (ref)
			if HeartbeatConnection ~= nil then
				HeartbeatConnection:Disconnect()
			end
		end)
		local WatchScrollerMotionModuleResult = WatchScrollerMotionModule(Frame)
		ExpectFunction(LayoutSamplerModule.runLayoutFrames(Frame, {
			maxFrames = 120,
			step = startSpring,
			tick = function()
				-- upvalues: WatchScrollerMotionModuleResult (copy)
				return (WatchScrollerMotionModuleResult())
			end
		}).isSettledInFrames).toBe(true)
		ExpectFunction(ScrollFrame.CanvasPosition.Y).toBe(400)
	end)
	ItFunction("leaves a scroller that never rests to the sampler's frame cap", function()
		-- upvalues: List (upval), WatchScrollerMotionModule (upval), LayoutSamplerModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(200, 200)
		Frame.Parent = ScreenGui
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.fromScale(1, 1)
		ScrollFrame.CanvasSize = UDim2.fromOffset(0, 2000)
		ScrollFrame.Parent = Frame
		local HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function()
			-- upvalues: ScrollFrame (copy)
			ScrollFrame.CanvasPosition = Vector2.new(0, (ScrollFrame.CanvasPosition.Y + 1) % 1000)
		end)
		table.insert(List, function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end)
		local WatchScrollerMotionModuleResult = WatchScrollerMotionModule(Frame)
		ExpectFunction(LayoutSamplerModule.runLayoutFrames(Frame, {
			maxFrames = 10,
			tick = function()
				-- upvalues: WatchScrollerMotionModuleResult (copy)
				return (WatchScrollerMotionModuleResult())
			end
		}).isSettledInFrames).toBe(false)
	end)
end)