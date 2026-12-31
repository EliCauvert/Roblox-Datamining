local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FoundationModule = require(Parent.Foundation)
local EscapeRichFormattingFunction = require(Parent.InlineRichText).escapeRichFormatting
local UseIsRobloxSubscriberFunction = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local UseFoundationPresenceModule = require(AppChat.Hooks.useFoundationPresence)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseGetConversationFromIdModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Hooks.useGetConversationFromId) else nil
local UserPresence = FoundationModule.Enums.UserPresence
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()

local function groupPresenceAggregateEquals(p1, p2): boolean
	return p1.hasInExperienceUser == p2.hasInExperienceUser and p1.hasOnlineUser == p2.hasOnlineUser
end

local function _(p1)
	if type(p1) == "table" then
		local Id = p1.id or p1.userId
		
		return if Id == nil then nil else tostring(Id)
	else
		return if p1 == nil then nil else tostring(p1)
	end
end

local _ = function(p1)
	return if p1 == nil or p1 == "" then nil else tostring(p1)
end

local function ConversationFacePileInner(p1)
	-- upvalues: UseLocalUserIdFunction (copy), FFlagAppChatUseSignalsForConversationsModule (copy), UseGetConversationFromIdModule (copy), ReactModule (copy), UseSelectorFunction (copy), SignalsModule (copy), GetResult (copy), PresenceType (copy), groupPresenceAggregateEquals (copy), SignalsReactModule (copy), UseFoundationPresenceModule (copy), UserPresence (copy), UseIsRobloxSubscriberFunction (copy), UserTile (copy), LayoutMode (copy), EscapeRichFormattingFunction (copy)
	local ConversationId = p1.conversationId
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local LocalUserId = p1.localUserId
	local Text = (if LocalUserId == nil or LocalUserId == "" then nil else tostring(LocalUserId)) or ((if UseLocalUserIdResult == nil or UseLocalUserIdResult == "" then nil else tostring(UseLocalUserIdResult)) or "")
	local UseGetConversationFromIdModuleResult = if FFlagAppChatUseSignalsForConversationsModule then UseGetConversationFromIdModule(if p1.participants == nil then ConversationId else nil) else UseSelectorFunction((ReactModule.useCallback(function(p2)
		-- upvalues: ConversationId (copy)
		return if p2 and p2.ChatAppReducer and p2.ChatAppReducer.Conversations then p2.ChatAppReducer.Conversations[ConversationId] else nil
	end, { ConversationId })))
	local Participants = p1.participants or (if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.participants then UseGetConversationFromIdModuleResult.participants else {})
	local List = {}
	
	if #Participants == 1 then
		table.insert(List, Text)
	else
		for _, participant in Participants do
			local Text1 = nil
			if type(participant) == "table" then
				local Id = participant.id or participant.userId
				Text1 = if Id == nil then nil else tostring(Id)
			else
				Text1 = if participant == nil then nil else tostring(participant)
			end
			if Text1 and tostring(Text1) ~= tostring(Text) then
				table.insert(List, Text1)
			end
		end
	end
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), List (copy), GetResult (upval), PresenceType (upval), groupPresenceAggregateEquals (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: List (upval), GetResult (upval), PresenceType (upval)
			local HasInExperienceUser = false
			local HasOnlineUser = false
			
			for _, value in List do
				local DataResult = GetResult.GetPresenceByUserId(value).data(p2)
				
				if DataResult then
					local UserPresenceType = DataResult.userPresenceType
					
					if UserPresenceType == PresenceType.InGame or UserPresenceType == PresenceType.InStudio then
						HasInExperienceUser = true
					elseif UserPresenceType == PresenceType.Online then
						HasOnlineUser = true
					end
				end
			end
			return {
				hasInExperienceUser = HasInExperienceUser,
				hasOnlineUser = HasOnlineUser
			}
		end, groupPresenceAggregateEquals)
	end, { table.concat(List, ",") })))
	local Entry = List[1] or Text
	local UseFoundationPresenceModuleResult = UseFoundationPresenceModule(Entry)
	local None = UserPresence.None
	
	if #List >= 2 then
		local HasOnlineUser = if UseSignalStateResult then UseSignalStateResult.hasOnlineUser else false
		
		if if UseSignalStateResult then UseSignalStateResult.hasInExperienceUser else false then
			None = UserPresence.InExperience
		elseif HasOnlineUser then
			None = UserPresence.Active
		end
	else
		None = UseFoundationPresenceModuleResult.presence
	end
	local v1: string? = nil
	
	if #Participants == 2 then
		local Text2 = nil
		for _, participant1 in Participants do
			if type(participant1) == "table" then
				local Id = participant1.id or participant1.userId
				Text2 = if Id == nil then nil else tostring(Id)
			else
				Text2 = if participant1 == nil then nil else tostring(participant1)
			end
			if Text2 and tostring(Text2) ~= tostring(Text) then
				v1 = tostring(Text2)
				break
			end
		end
	end
	return ReactModule.createElement(UserTile, {
		userId = Entry,
		facePileSecondUserId = List[2] or nil,
		layoutMode = LayoutMode.wide,
		title = if p1.titleText then EscapeRichFormattingFunction(p1.titleText) else p1.titleText,
		subtitle = if p1.subtitleText then EscapeRichFormattingFunction(p1.subtitleText) else p1.subtitleText,
		titleStyle = p1.titleStyle,
		subtitleStyle = p1.subtitleStyle,
		userPresenceType = None,
		onActivated = p1.onActivated,
		selectable = p1.selectable,
		customTextTruncation = Enum.TextTruncate.SplitWord,
		trustedConnectionIndicatorEnabled = p1.trustedConnectionIndicatorEnabled,
		isRobloxSubscriber = UseIsRobloxSubscriberFunction(v1),
		shouldShowUnfilteredChatIndicator = p1.shouldShowUnfilteredChatIndicator
	})
end

return function(Tbl)
	-- upvalues: NewResult (copy), ReactModule (copy), ConversationFacePileInner (copy)
	local ConversationId = Tbl.conversationId
	
	if ConversationId and ConversationId ~= "" then
		local Copy = table.clone(Tbl)
		Copy.conversationId = ConversationId
		
		return ReactModule.createElement(ConversationFacePileInner, Copy)
	else
		NewResult:warning("conversationId cannot be nil nor an empty string")
		
		return nil
	end
end