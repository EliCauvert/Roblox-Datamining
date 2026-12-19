local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local Boolean = require(Parent1.LuauPolyfill).Boolean
local _ = require(Parent.Types)
local ChalkLuaModule = require(Parent1.ChalkLua)
local config = {
	[ChalkLuaModule.red.close] = "</>",
	[ChalkLuaModule.green.close] = "</>",
	[ChalkLuaModule.cyan.close] = "</>",
	[ChalkLuaModule.gray.close] = "</>",
	[ChalkLuaModule.white.close] = "</>",
	[ChalkLuaModule.yellow.close] = "</>",
	[ChalkLuaModule.bgRed.close] = "</>",
	[ChalkLuaModule.bgGreen.close] = "</>",
	[ChalkLuaModule.bgYellow.close] = "</>",
	[ChalkLuaModule.inverse.close] = "</>",
	[ChalkLuaModule.dim.close] = "</>",
	[ChalkLuaModule.bold.close] = "</>",
	[ChalkLuaModule.reset.open] = "</>",
	[ChalkLuaModule.reset.close] = "</>",
	[ChalkLuaModule.red.open] = "<red>",
	[ChalkLuaModule.green.open] = "<green>",
	[ChalkLuaModule.cyan.open] = "<cyan>",
	[ChalkLuaModule.gray.open] = "<gray>",
	[ChalkLuaModule.white.open] = "<white>",
	[ChalkLuaModule.yellow.open] = "<yellow>",
	[ChalkLuaModule.bgRed.open] = "<bgRed>",
	[ChalkLuaModule.bgGreen.open] = "<bgGreen>",
	[ChalkLuaModule.bgYellow.open] = "<bgYellow>",
	[ChalkLuaModule.inverse.open] = "<inverse>",
	[ChalkLuaModule.dim.open] = "<dim>",
	[ChalkLuaModule.bold.open] = "<bold>"
}

return {
	ansiRegex = "\27%[%d+;?5?;?%d*m",
	test = function(p1)
		-- upvalues: Boolean (copy)
		return typeof(p1) == "string" and Boolean.toJSBoolean(p1:match("\27%[%d+;?5?;?%d*m"))
	end,
	serialize = function(Text: string, p1, p2, p3, p4, Callback)
		-- upvalues: config (copy)
		return Callback(Text:gsub("\27%[%d+;?5?;?%d*m", function(p5)
			-- upvalues: config (upval)
			return if config[p5] then config[p5] else ""
		end), p1, p2, p3, p4)
	end,
	toHumanReadableAnsi = function(Text: string): string
		-- upvalues: config (copy)
		return Text:gsub("\27%[%d+;?5?;?%d*m", function(p1)
			-- upvalues: config (upval)
			return if config[p1] then config[p1] else ""
		end)
	end
}