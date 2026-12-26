-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FFlagEditProfileImageV2EnabledModule = require(script.Parent.FFlagEditProfileImageV2Enabled)

return game:DefineFastFlag("EditProfileFramesEnabled2", false) and (FFlagEditProfileImageV2EnabledModule and game:GetEngineFeature("FrameAssetInProfileConfigurationEnabled"))