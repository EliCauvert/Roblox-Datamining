local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local RoactRoduxModule = require(Parent.RoactRodux)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)
local EnumScreensModule = require(AppChat.EnumScreens)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local NavProps = require(AppChat.Constants).NavProps
local SquadInviteFriendsModule = require(Parent.Squads.SquadInviteFriends)
local SquadInviteFriendsContainerModule = require(Parent.Squads.SquadInviteFriendsContainer)
local SquadInviteFriendsScreen = ReactModule.PureComponent:extend("SquadInviteFriendsScreen")

local function navigationOptions(_)
	return {}
end

SquadInviteFriendsScreen.navigationOptions = navigationOptions

function SquadInviteFriendsScreen.init(p1)
	-- upvalues: NavProps (copy), GetTopBarStoreModule (copy), EnumScreensModule (copy), FFlagEnablePartyQuickStartButton (copy)
	p1.wideMode = p1.props.navigation.getScreenProps(NavProps.WIDE_MODE, false)
	GetTopBarStoreModule(false).setScreenTopBar(EnumScreensModule.SquadInviteFriends, {
		backButtonEnabled = true,
		systemButtonText = "Feature.Squads.Action.Add",
		headerText = if FFlagEnablePartyQuickStartButton then { raw = "Feature.Squads.Action.Add", shouldLocalize = true } else nil
	})
	
	function p1.onSelectedFriendsChanged(SystemButtonEnabled, SystemButtonActivated)
		-- upvalues: p1 (copy), GetTopBarStoreModule (upval), EnumScreensModule (upval)
		if p1.wideMode then
			GetTopBarStoreModule(false).setScreenTopBar(EnumScreensModule.SquadInviteFriends, {
				systemButtonEnabled = SystemButtonEnabled,
				systemButtonActivated = SystemButtonActivated
			})
			
			return
		end
	end
end

function SquadInviteFriendsScreen.render(p1)
	-- upvalues: ReactModule (copy), FFlagEnablePartyQuickStartButton (copy), SquadInviteFriendsContainerModule (copy), SquadInviteFriendsModule (copy)
	return ReactModule.createElement(if FFlagEnablePartyQuickStartButton then SquadInviteFriendsContainerModule else SquadInviteFriendsModule, {
		participants = p1.props.participants,
		onSelectedFriendsChanged = if p1.wideMode then p1.onSelectedFriendsChanged else nil,
		shouldHideFooterButton = p1.wideMode
	})
end

function SquadInviteFriendsScreen.didMount(p1)
	if p1.wideMode then
		p1.onSelectedFriendsChanged(false, nil)
	end
end
local SquadInviteFriendsScreen2 = nil

if FFlagAppChatUseSignalsForConversationsModule then
	local CryoModule = require(Parent.Cryo)
	local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
	local MemoResult = ReactModule.memo(function(p1)
		-- upvalues: UseGetConversationFromIdModule (copy), ReactModule (copy), SquadInviteFriendsScreen (copy), CryoModule (copy)
		local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule((p1.navigation.getParam("conversationId")))
		
		return ReactModule.createElement(SquadInviteFriendsScreen, CryoModule.Dictionary.union(p1, {
			participants = if UseGetConversationFromIdModuleResult then UseGetConversationFromIdModuleResult.participants else nil
		}))
	end)
	local SquadInviteFriendsScreen1 = ReactModule.PureComponent:extend("SquadInviteFriendsScreen")
	
	function SquadInviteFriendsScreen1.render(p1)
		-- upvalues: ReactModule (copy), MemoResult (copy)
		return ReactModule.createElement(MemoResult, p1.props)
	end
	
	SquadInviteFriendsScreen2 = SquadInviteFriendsScreen1
else
	SquadInviteFriendsScreen2 = RoactRoduxModule.connect(function(p1, p2)
		local Conversation = p1.ChatAppReducer.Conversations[p2.navigation.getParam("conversationId")]
		
		return {
			participants = Conversation and Conversation.participants or nil
		}
	end)(SquadInviteFriendsScreen)
end
SquadInviteFriendsScreen2.navigationOptions = navigationOptions

return SquadInviteFriendsScreen2