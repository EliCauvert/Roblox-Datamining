local Error = require(script.Parent.Parent.Parent.LuauPolyfill).Error
local TypeErrorModule = {}
TypeErrorModule.__index = TypeErrorModule

function TypeErrorModule.new(p1)
	-- upvalues: Error (copy)
	return (setmetatable({
		name = "TypeError",
		message = p1 or "",
		stack = debug.traceback(nil, 2)
	}, Error))
end

return TypeErrorModule