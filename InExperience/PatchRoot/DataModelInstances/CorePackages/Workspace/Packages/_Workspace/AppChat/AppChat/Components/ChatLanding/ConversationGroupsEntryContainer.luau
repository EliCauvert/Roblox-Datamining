-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UIBloxModule = require(Parent.UIBlox)
local LuaAppNavigationContextModule = require(AppChat.LuaAppNavigationContext)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEventsModule = require(script:FindFirstAncestor("ChatLanding").ChatLandingTelemetryEvents)
local GetAppChatCommunitiesVisualConfigModule = require(AppChat.Utils.getAppChatCommunitiesVisualConfig)
local Images = UIBloxModule.App.ImageSet.Images
local IconName = FoundationModule.Enums.IconName
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local CustomConversationListEntryModule = require(script.Parent.CustomConversationListEntry)
local CustomConversationListRowModule = require(script.Parent.CustomConversationListRow.CustomConversationListRow)
local FFlagAppChatUseFoundationCustomConversationListRowModule = require(AppChat.Flags.FFlagAppChatUseFoundationCustomConversationListRow)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)

function ConversationGroupsEntryContainer(p1)
	-- upvalues: GetAppChatCommunitiesVisualConfigModule (copy), UseLocalizationFunction (copy), ReactModule (copy), LuaAppNavigationContextModule (copy), UseTelemetryModule (copy), ChatLandingTelemetryLayerModule (copy), Images (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), ChatLandingTelemetryEventsModule (copy), FFlagAppChatUseFoundationCustomConversationListRowModule (copy), CustomConversationListRowModule (copy), IconName (copy), CustomConversationListEntryModule (copy)
	local AppChatCommunitiesVisualConfigModule = GetAppChatCommunitiesVisualConfigModule()
	local UseLocalizationResult = UseLocalizationFunction({
		createAndExploreGroupsText = "Feature.SocialTab.Label.CreateAndExploreGroups",
		groupsText = AppChatCommunitiesVisualConfigModule.label
	})
	local UseContextResult = ReactModule.useContext(LuaAppNavigationContextModule)
	local UseTelemetryModuleResult = UseTelemetryModule(ChatLandingTelemetryLayerModule.Context)
	local Image = Images[AppChatCommunitiesVisualConfigModule.icon]
	local Communities = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingConversationListHeader("communities") else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), UseContextResult (copy)
		UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatLandingGroupsBtnClicked, {})
		UseContextResult.navigateToGroups()
	end, { UseTelemetryModuleResult, UseContextResult })
	
	if FFlagAppChatUseFoundationCustomConversationListRowModule then
		return ReactModule.createElement(CustomConversationListRowModule, {
			key = "ConversationGroupsEntry",
			entryHeight = p1.entryHeight,
			entryIcon = IconName.ThreePeople,
			onActivated = UseResult,
			subTitleText = UseLocalizationResult.createAndExploreGroupsText,
			titleText = UseLocalizationResult.groupsText,
			testId = Communities
		})
	else
		return ReactModule.createElement(CustomConversationListEntryModule, {
			key = "ConversationGroupsEntry",
			entryHeight = p1.entryHeight,
			entryIcon = Image,
			onActivated = UseResult,
			subTitleText = UseLocalizationResult.createAndExploreGroupsText,
			titleText = UseLocalizationResult.groupsText,
			testId = Communities
		})
	end
end

return ConversationGroupsEntryContainer