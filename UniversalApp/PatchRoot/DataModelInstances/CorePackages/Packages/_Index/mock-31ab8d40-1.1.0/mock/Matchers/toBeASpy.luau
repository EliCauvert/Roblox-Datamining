-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SpyModule = require(script.Parent.Parent.Spy)

return function(p1)
	-- upvalues: SpyModule (copy)
	local IsResult = SpyModule.is(p1)
	
	return {
		pass = IsResult,
		message = if IsResult then "Expected object to be anything but a Spy." else string.format("Expected object to be a Spy. Got %q instead.", (tostring(p1)))
	}
end