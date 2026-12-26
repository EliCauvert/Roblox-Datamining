-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FrameAssetInProfileConfigurationEnabledEngineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled") and game:GetEngineFeature("FrameAssetInProfileConfigurationEnabled")

return game:DefineFastFlag("AXProfileConfigurationMultiFieldApply", false) and FrameAssetInProfileConfigurationEnabledEngineFeature