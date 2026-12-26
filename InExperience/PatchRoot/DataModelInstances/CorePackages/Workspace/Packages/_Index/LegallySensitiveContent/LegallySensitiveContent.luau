-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserSettingsServiceModule = require(script.Services.userSettingsService)

return {
	["jest.config"] = script["jest.config"],
	ConsentName = require(script.Enums.ConsentName),
	UserSetting = require(script.Enums.UserSetting),
	useLegallySensitiveContentAndActions = require(script.useTranslatedLegallySensitiveContentAndActions),
	updateUserSettings = UserSettingsServiceModule.updateUserSettings,
	updateUserSettingV2 = UserSettingsServiceModule.updateUserSettingV2
}