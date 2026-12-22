local Parent = script.Parent.Parent
local AnsiRegex = require(Parent.PrettyFormat).plugins.ConvertAnsi.ansiRegex
local ChalkLuaModule = require(Parent.ChalkLua)

return {
	serialize = function(Text: string): string
		-- upvalues: ChalkLuaModule (copy), AnsiRegex (copy)
		local config = {
			[ChalkLuaModule.inverse.open] = "<i>",
			[ChalkLuaModule.inverse.close] = "</i>",
			[ChalkLuaModule.bold.open] = "<b>",
			[ChalkLuaModule.dim.open] = "<d>",
			[ChalkLuaModule.green.open] = "<g>",
			[ChalkLuaModule.red.open] = "<r>",
			[ChalkLuaModule.yellow.open] = "<y>",
			[ChalkLuaModule.bgYellow.open] = "<Y>",
			[ChalkLuaModule.bold.close] = "</>",
			[ChalkLuaModule.dim.close] = "</>",
			[ChalkLuaModule.green.close] = "</>",
			[ChalkLuaModule.red.close] = "</>",
			[ChalkLuaModule.yellow.close] = "</>",
			[ChalkLuaModule.bgYellow.close] = "</>"
		}
		
		return Text:gsub(AnsiRegex, function(p1)
			-- upvalues: config (copy)
			return if config[p1] then config[p1] else p1
		end)
	end,
	test = function(p1): boolean
		return typeof(p1) == "string"
	end
}