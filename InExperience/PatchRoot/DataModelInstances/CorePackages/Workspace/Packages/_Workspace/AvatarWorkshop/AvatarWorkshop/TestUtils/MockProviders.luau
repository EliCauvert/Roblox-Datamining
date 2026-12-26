-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local ContextProvidersModule = require(AvatarWorkshop.Internal.ContextProviders)

return function(p1)
	-- upvalues: ReactModule (copy), ContextProvidersModule (copy)
	return ReactModule.createElement(ContextProvidersModule, { theme = "Dark" }, p1.children)
end