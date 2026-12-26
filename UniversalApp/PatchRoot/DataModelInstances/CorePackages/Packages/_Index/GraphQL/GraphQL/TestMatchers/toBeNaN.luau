-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Number = require(script.Parent.Parent.Parent.LuauPolyfill).Number

return function(p1)
	-- upvalues: Number (copy)
	local IsNaN = Number.isNaN(p1)
	
	return if IsNaN then { pass = IsNaN } else {
		pass = false,
		message = ("expected: NaN (number), got: \"%s\" (%s) instead"):format(tostring(p1), (typeof(p1)))
	}
end