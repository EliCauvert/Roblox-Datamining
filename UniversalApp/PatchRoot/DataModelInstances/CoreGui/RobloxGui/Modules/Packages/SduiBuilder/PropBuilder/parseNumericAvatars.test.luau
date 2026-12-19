local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ParseNumericAvatarsModule = require(script.Parent.parseNumericAvatars)
DescribeFunction("parseNumericAvatars", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ParseNumericAvatarsModule (copy)
	ItFunction("SHOULD have no avatars for no list", function()
		-- upvalues: ExpectFunction (upval), ParseNumericAvatarsModule (upval)
		ExpectFunction(ParseNumericAvatarsModule(nil)).toBeNil()
	end)
	ItFunction("SHOULD turn a number, a numeric string and a table into numeric ids, keeping the presence", function()
		-- upvalues: ParseNumericAvatarsModule (upval), ExpectFunction (upval)
		ExpectFunction((ParseNumericAvatarsModule({ 1, "2", { userId = "3", userPresence = "InExperience" } }))).toEqual({
			{ userId = 1 },
			{ userId = 2 },
			{ userId = 3, userPresence = "InExperience" }
		})
	end)
	ItFunction("SHOULD drop an entry whose id is not a number", function()
		-- upvalues: ParseNumericAvatarsModule (upval), ExpectFunction (upval)
		ExpectFunction((ParseNumericAvatarsModule({ 1, "not-an-id", { userId = "x" }, 2 }))).toEqual({ { userId = 1 }, { userId = 2 } })
	end)
end)