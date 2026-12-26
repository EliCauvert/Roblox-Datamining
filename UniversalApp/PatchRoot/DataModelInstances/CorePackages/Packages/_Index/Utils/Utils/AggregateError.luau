-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Error = LuauPolyfillModule.Error
local Meta = nil
Meta = setmetatable({}, { __index = Error })
Meta.__index = Meta

function Meta.new(Errors, p1)
	-- upvalues: Error (copy), Meta (ref)
	local Meta1 = setmetatable(Error.new(if p1 == nil then "" else p1), Meta)
	Meta1.errors = Errors
	Meta1.name = "AggregateError"
	Error.captureStackTrace(Meta1, Meta.new)
	
	return Meta1
end

return {
	AggregateError = setmetatable(Meta, {
		__call = function(_, Errors, p1)
			-- upvalues: Meta (ref)
			return Meta.new(Errors, p1)
		end
	}),
	isAggregateError = function(p1)
		-- upvalues: Array (copy), Object (copy)
		return Array.indexOf(Object.keys(p1), "errors") ~= -1 and Array.isArray(p1.errors)
	end
}