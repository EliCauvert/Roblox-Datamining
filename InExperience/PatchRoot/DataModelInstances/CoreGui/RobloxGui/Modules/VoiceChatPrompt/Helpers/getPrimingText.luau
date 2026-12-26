-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FeatureSettingsHubPromptRestartOnMicAccessChange = require(game:GetService("CorePackages").Workspace.Packages.RobloxTranslator):FormatByKey("Feature.SettingsHub.Prompt.RestartOnMicAccessChange")

return function(UserInputService)
	-- upvalues: FeatureSettingsHubPromptRestartOnMicAccessChange (copy)
	return if UserInputService:GetPlatform() == Enum.Platform.Android then "<b>" .. FeatureSettingsHubPromptRestartOnMicAccessChange .. "</b>" else nil
end