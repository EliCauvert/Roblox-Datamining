-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Logger = require(Parent.Loggers).Logger
local ReactModule = require(Parent.React)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FoundationModule = require(Parent.Foundation)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local EscapeRichFormattingFunction = require(Parent.InlineRichText).escapeRichFormatting
local UseIsRobloxSubscriberFunction = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local NewResult = Logger:new(script.Name)
local UseFoundationPresenceModule = require(AppChat.Hooks.useFoundationPresence)
local UserPresence = FoundationModule.Enums.UserPresence
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()

local function groupPresenceAggregateEquals(p1, p2): boolean
	return p1.hasInExperienceUser == p2.hasInExperienceUser and p1.hasOnlineUser == p2.hasOnlineUser
end

local function getParticipantId(p1) --[[ Line: 65 | Recovered 2 calls inlined by the compiler ]]
	if type(p1) == "table" then
		local Id = p1.id or p1.userId
		
		return if Id == nil then nil else tostring(Id)
	else
		return if p1 == nil then nil else tostring(p1)
	end
end

local function getNonEmptyLocalUserId(LocalUserId) --[[ Line: 74 | Recovered 2 calls inlined by the compiler ]]
	return if LocalUserId == nil or LocalUserId == "" then nil else tostring(LocalUserId)
end

local function ConversationFacePileInner(p1)
	-- upvalues: UseLocalUserIdFunction (copy), ReactModule (copy), UseSelectorFunction (copy), SignalsModule (copy), GetResult (copy), PresenceType (copy), groupPresenceAggregateEquals (copy), SignalsReactModule (copy), UseFoundationPresenceModule (copy), UserPresence (copy), FFlagEnableBlackbirdCheck (copy), UseIsRobloxSubscriberFunction (copy), UserTile (copy), LayoutMode (copy), EscapeRichFormattingFunction (copy), getParticipantId (copy), getNonEmptyLocalUserId (copy)
	local ConversationId = p1.conversationId
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local LocalUserId = p1.localUserId
	local NonEmptyLocalUserId = getNonEmptyLocalUserId(LocalUserId) or (getNonEmptyLocalUserId(UseLocalUserIdResult) or "")
	local UseSelectorResult = UseSelectorFunction((ReactModule.useCallback(function(p2)
		-- upvalues: ConversationId (copy)
		return if p2 and p2.ChatAppReducer and p2.ChatAppReducer.Conversations then p2.ChatAppReducer.Conversations[ConversationId] else nil
	end, { ConversationId })))
	local Participants = p1.participants or (if UseSelectorResult and UseSelectorResult.participants then UseSelectorResult.participants else {})
	local List = {}
	
	if #Participants == 1 then
		table.insert(List, NonEmptyLocalUserId)
	else
		for _, Participant in Participants do
			local ParticipantId = getParticipantId(Participant)
			if ParticipantId and tostring(ParticipantId) ~= tostring(NonEmptyLocalUserId) then
				table.insert(List, ParticipantId)
			end
		end
	end
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), List (copy), GetResult (upval), PresenceType (upval), groupPresenceAggregateEquals (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: List (upval), GetResult (upval), PresenceType (upval)
			local HasInExperienceUser = false
			local HasOnlineUser = false
			
			for _, Value in List do
				local DataResult = GetResult.GetPresenceByUserId(Value).data(p2)
				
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
	local Item = List[1] or NonEmptyLocalUserId
	local UseFoundationPresenceModuleResult = UseFoundationPresenceModule(Item)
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
	
	if FFlagEnableBlackbirdCheck and #Participants == 2 then
		local ParticipantId = nil
		for _, Participant1 in Participants do
			ParticipantId = getParticipantId(Participant1)
			if ParticipantId and tostring(ParticipantId) ~= tostring(NonEmptyLocalUserId) then
				v1 = tostring(ParticipantId)
				break
			end
		end
	end
	local UseIsRobloxSubscriberResult = UseIsRobloxSubscriberFunction(v1)
	
	return ReactModule.createElement(UserTile, {
		userId = Item,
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
		isRobloxSubscriber = if FFlagEnableBlackbirdCheck then UseIsRobloxSubscriberResult else nil,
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