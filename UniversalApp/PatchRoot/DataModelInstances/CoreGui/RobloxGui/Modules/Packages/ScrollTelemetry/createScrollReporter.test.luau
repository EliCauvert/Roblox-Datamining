local Parent = script:FindFirstAncestor("ScrollTelemetry").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateScrollReporterModule = require(script.Parent.createScrollReporter)
local FeedScrollTelemetryModule = require(script.Parent.Generated.FeedScrollTelemetry)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
DescribeFunction("createScrollReporter", function()
	-- upvalues: CreateScrollReporterModule (copy), ItFunction (copy), Callback (copy), Jest (copy), ExpectFunction (copy), FeedScrollTelemetryModule (copy)
	local function create(ScrollFrame, FnResult)
		-- upvalues: CreateScrollReporterModule (upval)
		return CreateScrollReporterModule({
			eventContext = "Home",
			getScrollingFrame = function()
				-- upvalues: ScrollFrame (copy)
				return ScrollFrame
			end,
			getCollection = function()
				return { collectionId = 42, collectionPosition = 3 }
			end,
			onInvalidDirection = FnResult
		})
	end
	
	ItFunction("SHOULD send feedScroll with the horizontal scroll fields without an eventIngest", function()
		-- upvalues: Callback (upval), Jest (upval), create (copy), ExpectFunction (upval), FeedScrollTelemetryModule (upval)
		local CallbackResult = Callback({ viewport = Vector2.new(800, 600) })
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.ScrollingDirection = Enum.ScrollingDirection.X
		ScrollFrame.Size = UDim2.fromOffset(200, 100)
		local FnResult = Jest.fn()
		local X: number = ScrollFrame.AbsoluteSize.X
		create(ScrollFrame, FnResult)(50, 1.5, 10)
		ExpectFunction(#CallbackResult.recorded.telemetry).toBe(1)
		ExpectFunction(CallbackResult.recorded.telemetry[1].config.eventName).toBe(FeedScrollTelemetryModule.eventNames.feedScroll)
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.eventContext).toBe("Home")
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields).toEqual({
			distance = 50,
			screenSizeX = 800,
			screenSizeY = 600,
			startPos = 10,
			scrollDuration = 1.5,
			sortPos = 3,
			gameSetTypeId = "42",
			direction = "horizontal",
			scrollAreaSize = X,
			scrollDepth = if X > 0 then 50 / X else nil,
			startDepth = if X > 0 then 10 / X else nil
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ScrollFrame:Destroy()
	end)
	ItFunction("SHOULD call onInvalidDirection for a two-axis scroller", function()
		-- upvalues: Callback (upval), Jest (upval), create (copy), ExpectFunction (upval)
		local CallbackResult = Callback({ viewport = Vector2.new(800, 600) })
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.ScrollingDirection = Enum.ScrollingDirection.XY
		local FnResult = Jest.fn()
		create(ScrollFrame, FnResult)(50, 1, 0)
		ExpectFunction(FnResult).toHaveBeenCalledWith(42, "Direction XY is an unsupported option for feedScroll event")
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({
			"Direction XY is an unsupported option for feedScroll event",
			"Missing interface for unknown direction XY to type check feedScroll event parameters"
		})
		ScrollFrame:Destroy()
	end)
end)