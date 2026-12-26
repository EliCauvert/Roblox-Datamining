-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSave").Parent.React)
local AvatarSaveContextModule = require(script.Parent.AvatarSaveContext)

return function()
	-- upvalues: ReactModule (copy), AvatarSaveContextModule (copy)
	local UseContextResult = ReactModule.useContext(AvatarSaveContextModule)
	assert(UseContextResult, "useAvatarSaveContext returned nil, usually this means the AvatarSaveContextProvider is not present in the tree")
	
	return UseContextResult
end