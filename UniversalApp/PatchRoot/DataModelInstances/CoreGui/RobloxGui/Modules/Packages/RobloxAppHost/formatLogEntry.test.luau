local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FormatLogEntryModule = require(Parent.RobloxAppHost.formatLogEntry)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
ItFunction("prints the context's keys sorted as key=value pairs after the message", function()
	-- upvalues: ExpectFunction (copy), FormatLogEntryModule (copy)
	ExpectFunction(FormatLogEntryModule({
		level = "Warning",
		tag = "Data",
		message = "fetch failed",
		context = { source = "shell", key = "games", route = "Home" }
	})).toBe("[Data] fetch failed | key=games route=Home source=shell")
end)
ItFunction("prints a line without context as the tag and message alone", function()
	-- upvalues: ExpectFunction (copy), FormatLogEntryModule (copy)
	ExpectFunction(FormatLogEntryModule({ level = "Info", tag = "Data", message = "ready" })).toBe("[Data] ready")
	ExpectFunction(FormatLogEntryModule({
		level = "Info",
		tag = "Data",
		message = "ready",
		context = {}
	})).toBe("[Data] ready")
end)