-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InvariantModule = require(script.Parent.Parent.utils.invariant)

return function(p1, p2)
	-- upvalues: InvariantModule (copy)
	InvariantModule(type(p1.title) ~= "function", "title cannot be defined as a function in navigation options for screen '%s'", p2.routeName)
end