-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagAXOutfitDetailsV4Module = require(script.Parent.FFlagAXOutfitDetailsV4)
local AXBackgroundsOutfitPersistence = game:DefineFastFlag("AXBackgroundsOutfitPersistence", false)
local Success = pcall(function()
	return Enum.AvatarAssetType.AvatarBackground
end)

return require(script.Parent.FFlagAXBackgroundsRoot) and (FFlagAXOutfitDetailsV4Module and (AXBackgroundsOutfitPersistence and Success))