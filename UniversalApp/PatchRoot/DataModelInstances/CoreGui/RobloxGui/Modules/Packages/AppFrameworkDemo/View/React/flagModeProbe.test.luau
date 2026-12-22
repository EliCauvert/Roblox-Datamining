local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("the flag mode", function()
	-- upvalues: ItFunction (copy), Parent (copy)
	ItFunction("is named from the flags this run uses", function()
		-- upvalues: Parent (upval)
		local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
		print(`flag mode: {if PlatformFlagsAllOnProbe and PlatformFlagsAllOnProbe2 == true then "allOn" else "default"}`)
	end)
end)