-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)
local IndexOfModule = require(script.Parent.indexOf)

return function(p1, p2, p3): boolean
	-- upvalues: IndexOfModule (copy)
	return IndexOfModule(p1, p2, p3) ~= -1
end