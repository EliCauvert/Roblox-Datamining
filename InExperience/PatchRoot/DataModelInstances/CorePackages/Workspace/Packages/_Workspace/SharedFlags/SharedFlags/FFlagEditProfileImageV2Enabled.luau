-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FFlagEditProfileImageR15UpgradePromptModule = require(script.Parent.FFlagEditProfileImageR15UpgradePrompt)
local FFlagEditProfileImageV2ConsoleEnabledModule = require(script.Parent.FFlagEditProfileImageV2ConsoleEnabled)
local ThumbnailCustomizationsInProfileConfigurationEnabledEngineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled") and game:GetEngineFeature("ThumbnailCustomizationsInProfileConfigurationEnabled")

return (game:DefineFastFlag("EditProfileImageV2Enabled7", false) or FFlagEditProfileImageV2ConsoleEnabledModule) and (ThumbnailCustomizationsInProfileConfigurationEnabledEngineFeature and FFlagEditProfileImageR15UpgradePromptModule)