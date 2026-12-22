local _ = require(script.Parent.Parent.LuauPolyfill)
local list = {
	"red", "green", "yellow", "blue", "magenta", "cyan", "white"
}

return {
	getDisplayNameColor = function(p1)
		-- upvalues: list (copy)
		return if p1 == nil then "white" else list[math.random(#list)]
	end
}