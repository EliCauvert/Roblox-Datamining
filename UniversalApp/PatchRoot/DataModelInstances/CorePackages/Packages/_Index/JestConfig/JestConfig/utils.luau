local Parent = script.Parent.Parent
local String = require(Parent.LuauPolyfill).String
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)

return {
	BULLET = ChalkLuaModule.bold("● "),
	DOCUMENTATION_NOTE = ("  %s\n  https://roblox.github.io/jest-roblox/configuration\n"):format(ChalkLuaModule.bold("Configuration Documentation:")),
	isJSONString = function(p1)
		-- upvalues: String (copy)
		return p1 ~= nil and (typeof(p1) == "string" and (String.startsWith(p1, "{") and String.endsWith(p1, "}")))
	end
}