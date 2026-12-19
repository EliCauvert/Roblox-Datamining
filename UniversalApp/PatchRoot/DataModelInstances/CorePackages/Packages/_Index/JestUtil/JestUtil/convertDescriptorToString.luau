local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local String = LuauPolyfillModule.String

return {
	default = function(p1)
		-- upvalues: String (copy), Error1 (copy)
		local ValueType = typeof(p1)
		
		if ValueType == "function" then
			local TrimResult = String.trim(debug.info(p1, "n"))
			
			if TrimResult ~= nil and TrimResult ~= "" then
				return TrimResult
			end
		elseif ValueType == "number" or p1 == nil then
			return ("%s"):format((tostring(p1)))
		elseif ValueType == "string" then
			return p1
		end
		error(Error1.new(("Invalid first argument, %s. It must be a named function, number, or string."):format(if typeof(p1) == "function" then "[Function anonymous]" else tostring(p1))))
	end
}