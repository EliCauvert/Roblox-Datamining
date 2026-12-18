local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local GuiService = game:GetService("GuiService")
local SocialCommonModule = require(Parent.SocialCommon)
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local ChatEntryPointNames = SocialCommonModule.Enums.ChatEntryPointNames
local EnteredChatFromEntryPointModule = require(Parent.AppChat.EnteredChatFromEntryPoint)
local NotificationTypeList = GuiService:GetNotificationTypeList()
local GetChatEntryConfigStoreFunction = SocialCommonModule.Stores.GetChatEntryConfigStore
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = EnumsModule.ProfileTypes

return {
	[EnumsModule.ProfileActions.Chat] = function(p1)
		-- upvalues: EnumsModule (copy), ButtonVariant (copy), ProfileTypes (copy), EventNamesModule (copy), EnteredChatFromEntryPointModule (copy), ChatEntryPointNames (copy), GetChatEntryConfigStoreFunction (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), GuiService (copy), NotificationTypeList (copy)
		return {
			text = p1.localized[EnumsModule.ProfileActions.Chat],
			variant = ButtonVariant.Standard,
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EnumsModule (upval), EventNamesModule (upval), EnteredChatFromEntryPointModule (upval), ChatEntryPointNames (upval), GetChatEntryConfigStoreFunction (upval), SetCentralOverlayFunction (upval), CentralOverlayType (upval), GuiService (upval), NotificationTypeList (upval)
					if p1.buttonSurface == EnumsModule.ButtonSurface.ContextualMenu then
						p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonChat, { buttonSurface = p1.buttonSurface })
					else
						p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonChat, { buttonSurface = p1.buttonSurface })
					end
					p1.dispatch(EnteredChatFromEntryPointModule(ChatEntryPointNames.ProfilePeekView))
					local ChatEntryConfigStore = GetChatEntryConfigStoreFunction()
					
					if ChatEntryConfigStore.getOpenChatInPeekView(false) then
						p1.dispatch(SetCentralOverlayFunction(CentralOverlayType.ChatConversationPeekView, { userId = p1.profileId }))
						
						return
					end
					if ChatEntryConfigStore.getOpenChatInWindow(false) then
						p1.dispatch(SetCentralOverlayFunction(CentralOverlayType.ChatConversation, { userId = p1.profileId, openedAt = os.clock() }))
						
						return
					else
						GuiService:BroadcastNotification(p1.profileId, NotificationTypeList.LAUNCH_CONVERSATION)
					end
				end
			}
		}
	end
}