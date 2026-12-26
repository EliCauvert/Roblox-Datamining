-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXOutfitPageRevampModule = require(script.Parent.FFlagAXOutfitPageRevamp)
local AvatarEditorServiceV4CreateOutfitTypeEngineFeature = game:GetEngineFeature("AvatarEditorServiceV4CreateOutfitType")

return game:DefineFastFlag("AXEnableMakeupOutfitCreation", false) and (FFlagAXOutfitPageRevampModule and AvatarEditorServiceV4CreateOutfitTypeEngineFeature)