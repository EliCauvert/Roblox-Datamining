local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local GetRevealOnlyCanvasYModule = require(script.Parent.getRevealOnlyCanvasY)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("getRevealOnlyCanvasY", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetRevealOnlyCanvasYModule (copy)
	ItFunction("holds a selection inside the window and centres one outside it", function()
		-- upvalues: ExpectFunction (upval), GetRevealOnlyCanvasYModule (upval)
		ExpectFunction(GetRevealOnlyCanvasYModule(150, 50, 1000, 100, 400)).toBeNil()
		ExpectFunction(GetRevealOnlyCanvasYModule(600, 100, 1000, 100, 400)).toBe(1350)
		ExpectFunction(GetRevealOnlyCanvasYModule(0, 100, 1000, 100, 400)).toBe(750)
	end)
end)