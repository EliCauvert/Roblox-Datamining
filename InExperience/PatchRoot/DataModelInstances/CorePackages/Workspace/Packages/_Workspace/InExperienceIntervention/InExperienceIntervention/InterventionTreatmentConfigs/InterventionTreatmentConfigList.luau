-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local ChatToastNudgeConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatToastNudgeConfig)
local ChatTimeoutConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatTimeoutConfig)
local ChatDialogNudgeConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.ChatDialogNudgeConfig)
local PartyChatDialogNudgeConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogNudgeConfig)
local PartyChatDialogTimeoutConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.PartyChatDialogTimeoutConfig)
local VoiceInterventionConfigModule = require(InExperienceIntervention.InterventionTreatmentConfigs.VoiceInterventionConfig)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagProactiveVoiceRestrictionsUFR = SharedFlagsModule.FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = SharedFlagsModule.FFlagReactiveVoiceRestrictionsUFR
local List = {
	ChatToastNudgeConfigModule,
	ChatDialogNudgeConfigModule,
	ChatTimeoutConfigModule
}
table.insert(List, PartyChatDialogNudgeConfigModule)
table.insert(List, PartyChatDialogTimeoutConfigModule)

if FFlagProactiveVoiceRestrictionsUFR and FFlagReactiveVoiceRestrictionsUFR then
	table.insert(List, VoiceInterventionConfigModule)
end
return List