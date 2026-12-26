-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local GetBaseTileMediaCornersModule = require(script.Parent.getBaseTileMediaCorners)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensModule (copy), ReactModule (copy), GetBaseTileMediaCornersModule (copy)
	return ReactModule.createElement("UICorner", GetBaseTileMediaCornersModule(UseTokensModule(), p1.isContained))
end)