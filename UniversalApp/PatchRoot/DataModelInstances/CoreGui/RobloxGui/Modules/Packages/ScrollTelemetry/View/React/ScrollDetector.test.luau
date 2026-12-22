local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local ScrollDetectorModule = require(script.Parent.ScrollDetector)
local Callback1 = FakeRuntimeHostsModule(AfterEachFunction)
local v1 = nil

local function _(FIntScrollDetectorDelayMillis)
	-- upvalues: DefaultHostFlagsModule (copy), v1 (ref), Callback1 (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FIntScrollDetectorDelayMillis = FIntScrollDetectorDelayMillis
	v1 = Callback1({ flags = DefaultHostFlagsModuleResult })
end

local SteppedConnection = nil
BeforeEachFunction(function()
	-- upvalues: DefaultHostFlagsModule (copy), v1 (ref), Callback1 (copy), SteppedConnection (ref)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FIntScrollDetectorDelayMillis = 80
	v1 = Callback1({ flags = DefaultHostFlagsModuleResult })
	SteppedConnection = game:GetService("RunService").Stepped:Connect(function()
		-- upvalues: v1 (upval)
		v1.advance(0.016666666666666666)
	end)
end)
AfterEachFunction(function()
	-- upvalues: SteppedConnection (ref), ReactTestingLibraryModule (copy)
	SteppedConnection:Disconnect()
	ReactTestingLibraryModule.cleanup()
end)

local function Harness(p1)
	-- upvalues: TypedReactModule (copy), ScrollDetectorModule (copy)
	return TypedReactModule.createElement("ScrollingFrame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(100, 100),
		CanvasSize = UDim2.fromOffset(100, 1000),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ref = p1.scrollingFrameRef
	}, {
		ScrollDetector = TypedReactModule.createElement(ScrollDetectorModule, {
			scrollingFrameRef = p1.scrollingFrameRef,
			sendScrollEvent = p1.sendScrollEvent,
			onScrollStart = p1.onScrollStart,
			onScrollSettled = p1.onScrollSettled
		})
	})
end

local _ = function(p1)
	-- upvalues: RenderFunction (copy), TypedReactModule (copy), Harness (copy)
	local ScrollingFrameRef = { current = nil }
	p1.scrollingFrameRef = ScrollingFrameRef
	
	return RenderFunction(TypedReactModule.createElement(Harness, p1)), ScrollingFrameRef.current, ScrollingFrameRef
end

local _ = function(ScrollFrame, Y)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition += Vector2.new(0, Y)
	end)
end

DescribeFunction("ScrollDetector", function()
	-- upvalues: ItFunction (copy), Jest (copy), RenderFunction (copy), TypedReactModule (copy), Harness (copy), ActFunction (copy), Callback (copy), ExpectFunction (copy), DefaultHostFlagsModule (copy), v1 (ref), Callback1 (copy), StepFramesModule (copy)
	ItFunction("reports a settled scroll once", function()
		-- upvalues: Jest (upval), RenderFunction (upval), TypedReactModule (upval), Harness (upval), ActFunction (upval), Callback (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local FnResult2 = Jest.fn()
		local ScrollingFrameRef = { current = nil }
		local _ = RenderFunction(TypedReactModule.createElement(Harness, {
			sendScrollEvent = FnResult,
			onScrollStart = FnResult1,
			onScrollSettled = FnResult2,
			scrollingFrameRef = ScrollingFrameRef
		}))
		local Current = ScrollingFrameRef.current
		local Y = 10
		ActFunction(function()
			-- upvalues: Current (copy), Y (copy)
			Current.CanvasPosition += Vector2.new(0, Y)
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), FnResult2 (copy)
			ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		end)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		local Call = FnResult.mock.calls[1]
		ExpectFunction(Call[1]).toBe(10)
		ExpectFunction(Call[3]).toBe(0)
		ExpectFunction(FnResult2.mock.calls[1][1]).toBe(10)
	end)
	ItFunction("flushes the pending distance and settles when unmounted mid-scroll", function()
		-- upvalues: DefaultHostFlagsModule (upval), v1 (upval), Callback1 (upval), Jest (upval), RenderFunction (upval), TypedReactModule (upval), Harness (upval), StepFramesModule (upval), ActFunction (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntScrollDetectorDelayMillis = 60000
		v1 = Callback1({ flags = DefaultHostFlagsModuleResult })
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local ScrollingFrameRef = { current = nil }
		local RenderResult = RenderFunction(TypedReactModule.createElement(Harness, {
			sendScrollEvent = FnResult,
			onScrollSettled = FnResult1,
			scrollingFrameRef = ScrollingFrameRef
		}))
		local Current = ScrollingFrameRef.current
		StepFramesModule(5, "five scroll steps, one per frame", {
			step = function()
				-- upvalues: Current (copy), ActFunction (upval)
				local Y = 1
				ActFunction(function()
					-- upvalues: Current (copy), Y (copy)
					Current.CanvasPosition += Vector2.new(0, Y)
				end)
				game:GetService("RunService").Stepped:Wait()
			end
		})
		game:GetService("RunService").Stepped:Wait()
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		RenderResult.unmount()
		local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult1.FIntScrollDetectorDelayMillis = 80
		v1 = Callback1({ flags = DefaultHostFlagsModuleResult1 })
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBeGreaterThan(0)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1.mock.calls[1][1]).toBe(FnResult.mock.calls[1][1])
	end)
	ItFunction("stops sampling when sendScrollEvent throws at settle", function()
		-- upvalues: Jest (upval), RenderFunction (upval), TypedReactModule (upval), Harness (upval), ActFunction (upval), Callback (upval), ExpectFunction (upval)
		local FnResult = Jest.fn(function()
			error("sendScrollEvent failed")
		end)
		local ScrollingFrameRef = { current = nil }
		local RenderResult = RenderFunction(TypedReactModule.createElement(Harness, {
			sendScrollEvent = FnResult,
			scrollingFrameRef = ScrollingFrameRef
		}))
		local Current = ScrollingFrameRef.current
		local Y = 10
		ActFunction(function()
			-- upvalues: Current (copy), Y (copy)
			Current.CanvasPosition += Vector2.new(0, Y)
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), FnResult (copy)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
		RenderResult.unmount()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("calls the sendScrollEvent of the render that attached the listener after a re-render", function()
		-- upvalues: Jest (upval), RenderFunction (upval), TypedReactModule (upval), Harness (upval), ActFunction (upval), Callback (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local ScrollingFrameRef = { current = nil }
		local Current = ScrollingFrameRef.current
		RenderFunction(TypedReactModule.createElement(Harness, {
			sendScrollEvent = FnResult,
			scrollingFrameRef = ScrollingFrameRef
		})).rerender(TypedReactModule.createElement(Harness, {
			scrollingFrameRef = ScrollingFrameRef,
			sendScrollEvent = FnResult1
		}))
		local Y = 10
		ActFunction(function()
			-- upvalues: Current (copy), Y (copy)
			Current.CanvasPosition += Vector2.new(0, Y)
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), FnResult (copy)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		ExpectFunction(FnResult.mock.calls[1][1]).toBe(10)
	end)
end)