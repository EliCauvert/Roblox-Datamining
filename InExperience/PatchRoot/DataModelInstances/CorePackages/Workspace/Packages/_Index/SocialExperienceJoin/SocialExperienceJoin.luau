-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	["jest.config"] = script["jest.config"],
	installReducer = require(script.Rodux.installReducer),
	RoduxKey = require(script.Common.Constants).RODUX_KEY,
	PurchaseExperienceModal = require(script.Components.PurchaseExperienceModal),
	UnableToJoinExperienceModal = require(script.Components.UnableToJoinExperienceModal),
	useJoinUserInExperience = require(script.Hooks.useJoinUserInExperience)
}