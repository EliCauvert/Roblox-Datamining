-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local LeaderboardStoreContextModule = require(Parent.Common.LeaderboardStoreContext)

return function()
	-- upvalues: ReactModule (copy), LeaderboardStoreContextModule (copy)
	return (ReactModule.useContext(LeaderboardStoreContextModule))
end