-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("ReactUtils").Parent.GoodSignal)
local UseEventConnectionModule = require(script.Parent.useEventConnection)

return function(p1)
	-- upvalues: UseEventConnectionModule (copy)
	UseEventConnectionModule(p1.event, p1.callback, { p1.event, p1.callback })
end