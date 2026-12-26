-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibrariesModule = require(AppChat.SocialLibraries)
local CryoModule = require(Parent.Cryo)
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserModel = require(Parent.UserLib).Models.UserModel
local MemoFunction = ReactModule.memo
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LoggerModule = require(script.Parent.Logger)
local PresenceSortComparator = SocialLibrariesModule.Utils.presenceSortComparator
local SortedList = SocialLibrariesModule.Components.SortedList
local ParticipantEntryRightFrameModule = require(script.Parent.ParticipantEntryRightFrame)
local ParticipantEntryModule = require(script.Parent.ParticipantEntry)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local Map = {
	[PresenceType.Offline] = UserModel.PresenceType.OFFLINE,
	[PresenceType.Online] = UserModel.PresenceType.ONLINE,
	[PresenceType.InGame] = UserModel.PresenceType.IN_GAME,
	[PresenceType.InStudio] = UserModel.PresenceType.IN_STUDIO
}
local Data = {
	entryHeight = 64,
	pendingKey = "Feature.Chat.Label.Pending",
	invitedKey = "Feature.SettingsHub.Label.Invited",
	LayoutOrder = 0,
	entries = {},
	onEntryActivated = function(_, _)
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("onEntryActivated was not passed to ParticipantList")
	end,
	sortComparator = PresenceSortComparator
}

function ParticipantList(p1)
	-- upvalues: CryoModule (copy), Data (copy), ReactModule (copy), UseLocalizationFunction (copy), SignalsModule (copy), GetResult (copy), Map (copy), SignalsReactModule (copy), ParticipantEntryModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), ParticipantEntryRightFrameModule (copy), SortedList (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local OnEntryActivated = JoinResult.onEntryActivated or Data.onEntryActivated
	local UseRefResult = ReactModule.useRef({})
	local UseLocalizationResult = UseLocalizationFunction({
		pendingLabelText = JoinResult.pendingKey,
		invitedLabelText = JoinResult.invitedKey
	})
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), JoinResult (copy), GetResult (upval), Map (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: JoinResult (upval), GetResult (upval), Map (upval)
			local T = {}
			
			for _, Entry in pairs(JoinResult.entries) do
				local Text = tostring(Entry.id)
				local DataResult = GetResult.GetPresenceByUserId(Text).data(p2)
				
				if DataResult then
					T[Text] = Map[DataResult.userPresenceType]
				end
			end
			return T
		end)
	end, { JoinResult.entries })))
	
	local function v25(ActiveParticipantId) --[[ Line: 93 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy), ReactModule (upval)
		if UseRefResult.current[ActiveParticipantId] == nil then
			UseRefResult.current[ActiveParticipantId] = ReactModule.createRef()
		end
		return UseRefResult.current[ActiveParticipantId]
	end
	
	local function RenderEntry(p2, _)
		-- upvalues: UseLocalizationResult (copy), UseRefResult (copy), ReactModule (upval), JoinResult (copy), OnEntryActivated (copy), ParticipantEntryModule (upval), v25 (copy)
		local IsInvited = p2.metadata and p2.metadata.isInvited
		local Text = tostring(p2.id)
		local Data = {
			userId = p2.id,
			statusText = if IsInvited then UseLocalizationResult.invitedLabelText else nil
		}
		local v1 = v25(Text)
		local IsActiveParticipantIdMatch = JoinResult.activeParticipantId == Text
		
		function Data.onActivated()
			-- upvalues: IsActiveParticipantIdMatch (copy), OnEntryActivated (upval), p2 (copy), v1 (copy)
			if not IsActiveParticipantIdMatch then
				OnEntryActivated(p2, v1)
			end
		end
		
		return ReactModule.createElement(ParticipantEntryModule, Data, p2.children)
	end
	
	local Entries = {}
	
	for _, Entry in pairs(JoinResult.entries) do
		local Data1 = {
			presence = UseSignalStateResult and UseSignalStateResult[tostring(Entry.id)] or nil
		}
		local NoIsLocalUser = not Entry.isLocalUser
		local IsPending = Entry.metadata and Entry.metadata.isPending
		
		if NoIsLocalUser or IsPending then
			local Data2 = {
				labelText = if IsPending then UseLocalizationResult.pendingLabelText else nil,
				shouldShowDots = NoIsLocalUser,
				testId = if FFlagDebugAppChatEnableDomLocatorsModule and NoIsLocalUser then DomLocatorsModule.chatDetailsParticipantMoreButton(Entry.displayName) else nil
			}
			
			if NoIsLocalUser then
				local Text = tostring(Entry.id)
				local DotsRef = v25(Text)
				Data2.dotsRef = DotsRef
				
				function Data2.onDotsActivated()
					-- upvalues: OnEntryActivated (copy), Entry (copy), DotsRef (copy)
					OnEntryActivated(Entry, DotsRef)
				end
			else
				Data2.dotsRef = nil
				Data2.onDotsActivated = nil
			end
			Data1.children = {
				rightFrame = ReactModule.createElement(ParticipantEntryRightFrameModule, Data2)
			}
		end
		table.insert(Entries, CryoModule.Dictionary.join(Data1, Entry))
	end
	return ReactModule.createElement(SortedList, {
		entries = Entries,
		entryHeight = JoinResult.entryHeight,
		renderEntry = RenderEntry,
		sortComparator = JoinResult.sortComparator,
		LayoutOrder = JoinResult.LayoutOrder
	})
end

return MemoFunction(ParticipantList)