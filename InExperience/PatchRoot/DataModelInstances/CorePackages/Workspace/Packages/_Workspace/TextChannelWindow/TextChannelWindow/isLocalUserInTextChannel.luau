-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FindLocalTextSourceModule = require(script.Parent.findLocalTextSource)

return function(p1, p2): boolean
	-- upvalues: FindLocalTextSourceModule (copy)
	return FindLocalTextSourceModule(p1, p2) ~= nil
end