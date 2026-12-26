-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ExpChatPresetChatAutocompleteExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatAutocompleteExperimentation
local FFlagExpChatPresetChatSendEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatSendEnabled

return game:DefineFastFlag("ExpChatPresetChatAutocompleteEnabled3", false) and (ExpChatPresetChatAutocompleteExperimentation.isEnabled() and FFlagExpChatPresetChatSendEnabled)