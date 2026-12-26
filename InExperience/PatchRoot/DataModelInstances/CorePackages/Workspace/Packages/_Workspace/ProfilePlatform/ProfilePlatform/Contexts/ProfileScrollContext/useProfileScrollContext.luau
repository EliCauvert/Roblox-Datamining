-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local ProfileScrollContextModule = require(script.Parent.ProfileScrollContext)

return function()
	-- upvalues: ReactModule (copy), ProfileScrollContextModule (copy)
	return ReactModule.useContext(ProfileScrollContextModule)
end