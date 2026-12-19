local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local ShouldShowScrollbarModule = require(script.Parent.shouldShowScrollbar)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local None = Enum.Platform.None
BeforeAllFunction(function()
	-- upvalues: Jest (copy), None (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: None (upval), GetServiceFunction (upval)
		return if p1 == "UserInputService" then {
			GetPlatform = function()
				-- upvalues: None (upval)
				return None
			end
		} else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("shouldShowScrollbar", function()
	-- upvalues: ItFunction (copy), None (ref), ExpectFunction (copy), ShouldShowScrollbarModule (copy)
	ItFunction("is true on desktop clients", function()
		-- upvalues: None (upval), ExpectFunction (upval), ShouldShowScrollbarModule (upval)
		for _, value in {
			Enum.Platform.Windows,
			Enum.Platform.OSX,
			Enum.Platform.UWP
		} do
			None = value
			ExpectFunction(ShouldShowScrollbarModule()).toBe(true)
		end
	end)
	ItFunction("is false elsewhere", function()
		-- upvalues: None (upval), ExpectFunction (upval), ShouldShowScrollbarModule (upval)
		for _, value in { Enum.Platform.IOS, Enum.Platform.None } do
			None = value
			ExpectFunction(ShouldShowScrollbarModule()).toBe(false)
		end
	end)
end)