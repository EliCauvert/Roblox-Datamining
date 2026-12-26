-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CrossExperience = require(script.dependencies).CrossExperience
local _ = require(script.Common.Types)

return {
	Analytics = require(script.Analytics),
	Common = require(script.Common),
	Component = require(script.Component),
	CrossExperienceVoiceAnalytics = require(script.CrossExperienceVoiceAnalytics),
	CrossExperienceVoiceManager = require(script.CrossExperienceVoiceManager),
	Hooks = require(script.Hooks),
	installReducer = CrossExperience.installReducer,
	Utils = require(script.Utils),
	IXPManager = require(script.IXPManager)
}