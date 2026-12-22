local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.AppFocus.createFocusManager, function()
	-- upvalues: List (copy)
	return {
		getFocusManager = function()
			-- upvalues: List (upval)
			return {
				select = function(p1)
					-- upvalues: List (upval)
					table.insert(List, p1)
				end
			}
		end
	}
end)
local ScrollToTopModule = require(script.Parent.scrollToTop)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List1 (copy), List (copy)
	for i = #List1, 1, -1 do
		List1[i]()
	end
	table.clear(List1)
	table.clear(List)
end)

local function setup()
	-- upvalues: UserGameSettings (copy), List1 (copy)
	local ReducedMotion = UserGameSettings.ReducedMotion
	UserGameSettings.ReducedMotion = false
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.CanvasSize = UDim2.fromOffset(0, 2000)
	ScrollFrame.CanvasPosition = Vector2.new(0, 100)
	ScrollFrame.Parent = game:GetService("CoreGui")
	table.insert(List1, function()
		-- upvalues: UserGameSettings (upval), ReducedMotion (copy), ScrollFrame (copy)
		UserGameSettings.ReducedMotion = ReducedMotion
		ScrollFrame:Destroy()
	end)
	
	return ScrollFrame
end

local config = {
	getLastInputMode = function(): string
		return "Focus"
	end
}
DescribeFunction("scrollToTop with Directional input", function()
	-- upvalues: ItFunction (copy), setup (copy), ScrollToTopModule (copy), config (copy), WaitUntilModule (copy), List (copy), ExpectFunction (copy), TweenService (copy)
	ItFunction("selects the scroller once its tween lands at the top", function()
		-- upvalues: setup (upval), ScrollToTopModule (upval), config (upval), WaitUntilModule (upval), List (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ScrollToTopModule(SetupResult, config)
		WaitUntilModule(function(): boolean
			-- upvalues: List (upval)
			return #List > 0
		end, "the tween lands", 100000)
		ExpectFunction(List[1]).toBe(SetupResult)
		ExpectFunction(SetupResult.CanvasPosition).toEqual(Vector2.new(0, 0))
	end)
	ItFunction("leaves the selection alone when another scroll cancels the tween", function()
		-- upvalues: setup (upval), ScrollToTopModule (upval), config (upval), TweenService (upval), WaitUntilModule (upval), ExpectFunction (upval), List (upval)
		local SetupResult = setup()
		ScrollToTopModule(SetupResult, config)
		local Tween = TweenService:Create(SetupResult, TweenInfo.new(0.3), { CanvasPosition = Vector2.new(0, 500) })
		Tween:Play()
		WaitUntilModule(function(): boolean
			-- upvalues: Tween (copy)
			return Tween.PlaybackState == Enum.PlaybackState.Completed
		end, "the second tween lands", 100000)
		ExpectFunction(#List).toBe(0)
	end)
end)