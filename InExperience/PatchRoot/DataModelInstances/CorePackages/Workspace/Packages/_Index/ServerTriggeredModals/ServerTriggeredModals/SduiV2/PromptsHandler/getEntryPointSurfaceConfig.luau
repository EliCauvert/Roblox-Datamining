-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local PromptsEntryPointModule = require(script.Parent.Parent.PromptsEntryPoint)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlagsModule.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlagsModule.FFlagEdpOpenPromptsHandlerEnabled
local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
local FFlagChatPushUpsellPromptsEnabled = SharedFlagsModule.FFlagChatPushUpsellPromptsEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlagsModule.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagEventRsvpPushUpsellEnabled = SharedFlagsModule.FFlagEventRsvpPushUpsellEnabled
local Map = {
	[PromptsEntryPointModule.HomepageLaunch] = if game:DefineFastFlag("LuaAppPromptsHomepageConfigName", false) or FFlagLuaAppEnableSduiHomePage then {
		surfaceKey = "Prompts",
		appPage = AppPage.Home,
		configKey = "Prompts" .. PromptsEntryPointModule.HomepageLaunch
	} else {
		appPage = AppPage.Home,
		surfaceKey = AppPage.Home,
		configKey = AppPage.Home
	},
	[PromptsEntryPointModule.SelfUserProfileOpen] = {
		configKey = "ProfileCompletion",
		appPage = AppPage.ProfilePlatform,
		surfaceKey = AppPage.ProfilePlatform
	},
	[PromptsEntryPointModule.ChartsLaunch] = {
		surfaceKey = "ChartsPrompts",
		appPage = AppPage.Games,
		configKey = "Prompts" .. PromptsEntryPointModule.ChartsLaunch
	},
	[PromptsEntryPointModule.ExperienceDetailsPageSessionEnd] = if FFlagEdpGameLeavePromptsHandlerEnabled then {
		surfaceKey = "ExperienceDetailsPrompts",
		appPage = AppPage.ExperienceDetail,
		configKey = "Prompts" .. PromptsEntryPointModule.ExperienceDetailsPageSessionEnd
	} else nil,
	[PromptsEntryPointModule.ExperienceDetailsPageOpen] = if FFlagEdpOpenPromptsHandlerEnabled then {
		surfaceKey = "ExperienceDetailsOpenPrompts",
		appPage = AppPage.ExperienceDetail,
		configKey = "Prompts" .. PromptsEntryPointModule.ExperienceDetailsPageOpen
	} else nil,
	[PromptsEntryPointModule.ChatLandingOpen] = if FFlagChatPushUpsellPromptsEnabled then {
		surfaceKey = "ChatLandingPrompts",
		appPage = AppPage.Chat,
		configKey = "Prompts" .. PromptsEntryPointModule.ChatLandingOpen
	} else nil,
	[PromptsEntryPointModule.NotificationStreamOpen] = if FFlagNotificationStreamPromptsHandlerEnabled then {
		surfaceKey = "NotificationStreamPrompts",
		appPage = AppPage.Notifications,
		configKey = "Prompts" .. PromptsEntryPointModule.NotificationStreamOpen
	} else nil,
	[PromptsEntryPointModule.AppEventRsvpGoing] = if FFlagEventRsvpPushUpsellEnabled then {
		surfaceKey = "EventRsvpGoingPrompts",
		appPage = AppPage.ExperienceDetail,
		configKey = "Prompts" .. PromptsEntryPointModule.AppEventRsvpGoing
	} else nil
}

return function(p1, p2)
	-- upvalues: Map (copy), FFlagEdpGameLeavePromptsHandlerEnabled (copy), FFlagEdpOpenPromptsHandlerEnabled (copy)
	local Entry = Map[p1]
	assert(Entry ~= nil, `PromptsHandler: missing surface config for entry point "{p0}"`)
	
	return if (FFlagEdpGameLeavePromptsHandlerEnabled or FFlagEdpOpenPromptsHandlerEnabled) and p2 ~= nil then {
		appPage = Entry.appPage,
		surfaceKey = Entry.surfaceKey,
		configKey = `{Entry.configKey}-{p2}`
	} else Entry
end