-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent
local ReactModule = require(Parent.Parent.Parent.React)
local NotificationCardContextModule = require(Parent.NotificationCardContext)

return function()
	-- upvalues: ReactModule (copy), NotificationCardContextModule (copy)
	return (ReactModule.useContext(NotificationCardContextModule))
end