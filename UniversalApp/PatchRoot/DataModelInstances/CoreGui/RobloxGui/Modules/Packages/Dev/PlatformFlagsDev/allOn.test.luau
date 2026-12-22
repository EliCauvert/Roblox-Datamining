local Parent = script:FindFirstAncestor("PlatformFlagsDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("allOn", function()
	-- upvalues: ItFunction (copy), AllOnModule (copy), ExpectFunction (copy)
	ItFunction("turns every boolean on and leaves the rest", function()
		-- upvalues: AllOnModule (upval), ExpectFunction (upval)
		local config = { FFlagA = false, FFlagB = true, FIntC = 7 }
		ExpectFunction((AllOnModule(config))).toEqual({ FFlagA = true, FFlagB = true, FIntC = 7 })
		ExpectFunction(config.FFlagA).toBe(false)
	end)
end)