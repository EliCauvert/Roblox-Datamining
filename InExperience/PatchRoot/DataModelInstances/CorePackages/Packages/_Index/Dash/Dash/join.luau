-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local AssignModule = require(Parent.assign)

return function(...)
	-- upvalues: AssignModule (copy)
	return AssignModule({}, ...)
end