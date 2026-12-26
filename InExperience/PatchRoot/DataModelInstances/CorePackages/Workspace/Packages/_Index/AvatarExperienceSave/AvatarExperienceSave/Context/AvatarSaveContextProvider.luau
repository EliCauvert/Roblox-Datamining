-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSave").Parent.React)
local AvatarSaveContextModule = require(script.Parent.AvatarSaveContext)
local UseAvatarSaveContextProviderValueModule = require(script.Parent.useAvatarSaveContextProviderValue)

return function(p1)
	-- upvalues: UseAvatarSaveContextProviderValueModule (copy), ReactModule (copy), AvatarSaveContextModule (copy)
	return ReactModule.createElement(AvatarSaveContextModule.Provider, { value = UseAvatarSaveContextProviderValueModule() }, p1.children)
end