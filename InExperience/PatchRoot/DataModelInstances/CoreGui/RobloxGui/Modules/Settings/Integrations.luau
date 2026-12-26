-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Settings = script:FindFirstAncestor("Settings")
local Integrations = Settings.Integrations

return {
	Settings = if require(Settings.Flags).FFlagRefactorInExpSettingsInDevelopment then require(Integrations.Settings) else nil,
	Constants = require(Integrations.Constants),
	Utils = require(Integrations.Utils)
}