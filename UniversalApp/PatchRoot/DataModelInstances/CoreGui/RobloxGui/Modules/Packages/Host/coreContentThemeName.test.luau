local Parent = script:FindFirstAncestor("Host").Parent
local CoreContentThemeNameModule = require(script.Parent.coreContentThemeName)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("coreContentThemeName", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), CoreContentThemeNameModule (copy)
	ItFunction("names the Kids theme for the Kids app mode, and nothing for another mode or none", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), CoreContentThemeNameModule (upval)
		Callback({ policies = { CoreContentAppMode = "Kids" } })
		ExpectFunction(CoreContentThemeNameModule(false)).toBe("Kids")
		Callback({ policies = { CoreContentAppMode = "Select" } })
		ExpectFunction(CoreContentThemeNameModule(false)).toBeNil()
		Callback({ policies = { CoreContentAppMode = "Roblox" } })
		ExpectFunction(CoreContentThemeNameModule(false)).toBeNil()
		Callback({})
		ExpectFunction(CoreContentThemeNameModule(false)).toBeNil()
	end)
end)