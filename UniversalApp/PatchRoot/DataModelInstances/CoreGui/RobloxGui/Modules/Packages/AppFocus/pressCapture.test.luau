local JestGlobalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local PressCaptureModule = require(script.Parent.pressCapture)

local function createSignal()
	local Tbl = {}
	local Count = 0
	
	return {
		live = function(): number
			-- upvalues: Tbl (copy)
			local Count = 0
			
			for _ in Tbl do
				Count += 1
			end
			return Count
		end,
		fire = function(p1)
			-- upvalues: Tbl (copy)
			for _, value in table.clone(Tbl) do
				value(p1)
			end
		end,
		Connect = function(_, p2)
			-- upvalues: Count (ref), Tbl (copy)
			Count += 1
			local Count1: number = Count
			Tbl[Count1] = p2
			
			return {
				Disconnect = function()
					-- upvalues: Tbl (upval), Count1 (copy)
					Tbl[Count1] = nil
				end
			}
		end
	}
end

local function createFakeGui()
	-- upvalues: createSignal (copy)
	return {
		IsA = function(_, p1): boolean
			return p1 == "GuiObject"
		end,
		AbsolutePosition = Vector2.new(0, 0),
		AbsoluteSize = Vector2.new(100, 40),
		InputBegan = createSignal(),
		InputEnded = createSignal()
	}
end

local function _()
	return { UserInputType = Enum.UserInputType.MouseButton1 }
end

local _ = function(UserInputType, X, Y)
	return {
		UserInputType = UserInputType,
		Position = Vector3.new(X, Y, 0)
	}
end

local GetServiceFunction = game.GetService
local Signal = createSignal()
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Signal (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Signal (upval), GetServiceFunction (upval)
		return if p1 == "UserInputService" then { InputEnded = Signal } else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("pressCapture.watch", function()
	-- upvalues: ItFunction (copy), createFakeGui (copy), Jest (copy), PressCaptureModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold one connection at attach, a release listener only while pressed, and none after stop", function()
		-- upvalues: createFakeGui (upval), Jest (upval), PressCaptureModule (upval), ExpectFunction (upval)
		local FakeGui = createFakeGui()
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local WatchResult: () -> () = PressCaptureModule.watch(FakeGui, { onPressed = FnResult, onReleased = FnResult1 })
		ExpectFunction(FakeGui.InputBegan.live() + FakeGui.InputEnded.live()).toBe(1)
		FakeGui.InputBegan.fire({ UserInputType = Enum.UserInputType.MouseButton1 })
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FakeGui.InputEnded.live()).toBe(1)
		FakeGui.InputEnded.fire({ UserInputType = Enum.UserInputType.MouseButton1 })
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FakeGui.InputEnded.live()).toBe(0)
		FakeGui.InputBegan.fire({ UserInputType = Enum.UserInputType.MouseButton1 })
		WatchResult()
		ExpectFunction(FakeGui.InputBegan.live() + FakeGui.InputEnded.live()).toBe(0)
	end)
end)
DescribeFunction("pressCapture.awaitRelease", function()
	-- upvalues: ItFunction (copy), Jest (copy), PressCaptureModule (copy), ExpectFunction (copy), Signal (copy)
	local config = {
		position = Vector2.new(0, 0),
		size = Vector2.new(100, 40)
	}
	ItFunction("SHOULD run once and disconnect on a press release inside the bounds, disconnect without running outside, and keep waiting through a non-press input", function()
		-- upvalues: Jest (upval), PressCaptureModule (upval), config (copy), ExpectFunction (upval), Signal (upval)
		local FnResult = Jest.fn()
		PressCaptureModule.awaitRelease(config, FnResult)
		ExpectFunction(Signal.live()).toBe(1)
		Signal.fire({
			Position = vector.create(50, 20, 0),
			UserInputType = Enum.UserInputType.Keyboard
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(Signal.live()).toBe(1)
		Signal.fire({
			Position = vector.create(50, 20, 0),
			UserInputType = Enum.UserInputType.Touch
		})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(Signal.live()).toBe(0)
		local FnResult1 = Jest.fn()
		PressCaptureModule.awaitRelease(config, FnResult1)
		Signal.fire({
			Position = vector.create(150, 20, 0),
			UserInputType = Enum.UserInputType.MouseButton1
		})
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		ExpectFunction(Signal.live()).toBe(0)
		local FnResult2 = Jest.fn()
		local AwaitReleaseResult: () -> () = PressCaptureModule.awaitRelease(config, FnResult2)
		AwaitReleaseResult()
		AwaitReleaseResult()
		ExpectFunction(Signal.live()).toBe(0)
		Signal.fire({
			Position = vector.create(50, 20, 0),
			UserInputType = Enum.UserInputType.MouseButton1
		})
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
	end)
end)