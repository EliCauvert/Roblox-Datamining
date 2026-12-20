local Parent = script.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local RegExpModule = require(Parent.RegExp)

return {
	default = function(p1): boolean
		-- upvalues: Boolean (copy), RegExpModule (copy)
		return if p1 == nil or not Boolean.toJSBoolean(p1) or pcall(function()
			-- upvalues: RegExpModule (upval), p1 (copy)
			RegExpModule(p1, "i")
		end) then true else false
	end
}