local Parent = script:FindFirstAncestor("FriendsLanding").Parent
local GuiService = game:GetService("GuiService")
local CentralOverlayModule = require(Parent.CentralOverlay)
local SocialCommonModule = require(Parent.SocialCommon)
local UserListModule = require(Parent.UserList)
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local CtaSurfaces = UserListModule.Enums.CtaSurfaces
local ChatEntryPointNames = SocialCommonModule.Enums.ChatEntryPointNames
local GetChatEntryConfigStoreFunction = SocialCommonModule.Stores.GetChatEntryConfigStore
local NotificationTypeList = GuiService:GetNotificationTypeList()

return {
	supportedActions = { "Chat", "JoinExperience" },
	chatEntryPoint = ChatEntryPointNames.FriendsLandingPage,
	openChat = function(UserId, Callback: (any) -> ())
		-- upvalues: GetChatEntryConfigStoreFunction (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), GuiService (copy), NotificationTypeList (copy)
		local ChatEntryConfigStore = GetChatEntryConfigStoreFunction()
		
		if ChatEntryConfigStore.getOpenChatInPeekView(false) then
			Callback(SetCentralOverlayFunction(CentralOverlayType.ChatConversationPeekView, { userId = UserId }))
			
			return
		end
		if ChatEntryConfigStore.getOpenChatInWindow(false) then
			Callback(SetCentralOverlayFunction(CentralOverlayType.ChatConversation, { userId = UserId, openedAt = os.clock() }))
			
			return
		else
			GuiService:BroadcastNotification(UserId, NotificationTypeList.LAUNCH_CONVERSATION)
		end
	end,
	analytics = { surface = CtaSurfaces.FriendsLandingPage }
}