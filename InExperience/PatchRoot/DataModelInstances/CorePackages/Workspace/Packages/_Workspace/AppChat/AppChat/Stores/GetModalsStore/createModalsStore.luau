-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local _ = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local LoggerModule = require(AppChat.Logger)
local FFlagEnableAEGIS2AppChatConversationBanner = require(Parent.SharedFlags).FFlagEnableAEGIS2AppChatConversationBanner
local ModalSequence = AppChatNetworkingModule.Constants.ModalSequence

local function withEntry(Tbl, Key, p1) --[[ Line: 44 | Recovered 4 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy[Key] = p1
	
	return Copy
end

local function withoutEntry(Tbl, Key) --[[ Line: 50 | Recovered 5 calls inlined by the compiler ]]
	if Tbl[Key] == nil then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy[Key] = nil
		
		return Copy
	end
end

local function withMovedEntry(Tbl, Key, Key1) --[[ Line: 59 | Recovered 3 calls inlined by the compiler ]]
	local Entry = Tbl[Key]
	
	if Entry == nil or Key == Key1 then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy[Key1] = Entry
		Copy[Key] = nil
		
		return Copy
	end
end

return function()
	-- upvalues: CreateSessionScopedSignalFunction (copy), ModalSequence (copy), FFlagEnableAEGIS2AppChatConversationBanner (copy), LoggerModule (copy), SignalsExperimentalModule (copy), withEntry (copy), withoutEntry (copy), withMovedEntry (copy)
	local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(nil)
	local SessionScopedSignal1, SessionScopedSignal2_1 = CreateSessionScopedSignalFunction({})
	local SessionScopedSignal3, SessionScopedSignal2_2 = CreateSessionScopedSignalFunction({})
	local SessionScopedSignal4, SessionScopedSignal2_3 = CreateSessionScopedSignalFunction({})
	local SessionScopedSignal5, SessionScopedSignal2_4 = CreateSessionScopedSignalFunction({})
	
	return {
		getChatLandingModal = SessionScopedSignal,
		getConversationTopModals = SessionScopedSignal1,
		getConversationOverlays = SessionScopedSignal3,
		getPendingStateModals = SessionScopedSignal4,
		getConversationBottomModals = SessionScopedSignal5,
		setChatLandingModal = SessionScopedSignal2,
		setConversationTopModal = function(p1, p2)
			-- upvalues: SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), withEntry (upval)
			SessionScopedSignal2_1(withEntry(SessionScopedSignal1(false), p1, p2))
		end,
		setConversationOverlay = function(p1, p2)
			-- upvalues: SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy), withEntry (upval)
			SessionScopedSignal2_2(withEntry(SessionScopedSignal3(false), p1, p2))
		end,
		setPendingStateModal = function(p1, p2)
			-- upvalues: SessionScopedSignal2_3 (copy), SessionScopedSignal4 (copy), withEntry (upval)
			SessionScopedSignal2_3(withEntry(SessionScopedSignal4(false), p1, p2))
		end,
		setConversationBottomModal = function(p1, p2)
			-- upvalues: SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy), withEntry (upval)
			SessionScopedSignal2_4(withEntry(SessionScopedSignal5(false), p1, p2))
		end,
		dismissedChatModal = function(ConversationOverlay, p1)
			-- upvalues: ModalSequence (upval), SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), withoutEntry (upval)
			if not p1 then return end
			if ConversationOverlay == ModalSequence.ConversationOverlay then
				local SessionScopedSignalResult = SessionScopedSignal3(false)
				local WithoutEntryResult = withoutEntry(SessionScopedSignalResult, p1)
				SessionScopedSignal2_2(WithoutEntryResult)
			else
				if ConversationOverlay == ModalSequence.ConversationTopModal then
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local WithoutEntryResult = withoutEntry(SessionScopedSignalResult, p1)
					SessionScopedSignal2_1(WithoutEntryResult)
				end
			end
		end,
		dismissedAllConversationModalsForSequence = function(ConversationBottomModal)
			-- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (upval), ModalSequence (upval), LoggerModule (upval), SessionScopedSignal2_4 (copy)
			if FFlagEnableAEGIS2AppChatConversationBanner and ConversationBottomModal == ModalSequence.ConversationBottomModal then
				LoggerModule:debug("Removing all modals of sequence:ConversationBottomModal from the store")
				SessionScopedSignal2_4({})
			else
				LoggerModule:warning(`DismissedAllConversationModalsForSequence received unsupported modal sequence: {ConversationBottomModal} `)
			end
		end,
		removedConversation = function(p1)
			-- upvalues: SignalsExperimentalModule (upval), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), SessionScopedSignal2_3 (copy), SessionScopedSignal4 (copy), SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy), withoutEntry (upval)
			if p1 then
				SignalsExperimentalModule.batch(function()
					-- upvalues: SessionScopedSignal2_1 (upval), SessionScopedSignal1 (upval), p1 (copy), SessionScopedSignal2_3 (upval), SessionScopedSignal4 (upval), SessionScopedSignal2_4 (upval), SessionScopedSignal5 (upval), withoutEntry (upval)
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local WithoutEntryResult = withoutEntry(SessionScopedSignalResult, p1)
					SessionScopedSignal2_1(WithoutEntryResult)
					local SessionScopedSignalResult1 = SessionScopedSignal4(false)
					local WithoutEntryResult1 = withoutEntry(SessionScopedSignalResult1, p1)
					SessionScopedSignal2_3(WithoutEntryResult1)
					local SessionScopedSignalResult2 = SessionScopedSignal5(false)
					local WithoutEntryResult2 = withoutEntry(SessionScopedSignalResult2, p1)
					SessionScopedSignal2_4(WithoutEntryResult2)
				end)
			end
		end,
		friendConversationCreated = function(Key, Key1)
			-- upvalues: SignalsExperimentalModule (upval), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy), SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy), withMovedEntry (upval)
			if Key and Key1 then
				SignalsExperimentalModule.batch(function()
					-- upvalues: SessionScopedSignal2_1 (upval), SessionScopedSignal1 (upval), Key (copy), Key1 (copy), SessionScopedSignal2_2 (upval), SessionScopedSignal3 (upval), SessionScopedSignal2_4 (upval), SessionScopedSignal5 (upval), withMovedEntry (upval)
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local WithMovedEntryResult = withMovedEntry(SessionScopedSignalResult, Key, Key1)
					SessionScopedSignal2_1(WithMovedEntryResult)
					local SessionScopedSignalResult1 = SessionScopedSignal3(false)
					local WithMovedEntryResult1 = withMovedEntry(SessionScopedSignalResult1, Key, Key1)
					SessionScopedSignal2_2(WithMovedEntryResult1)
					local SessionScopedSignalResult2 = SessionScopedSignal5(false)
					local WithMovedEntryResult2 = withMovedEntry(SessionScopedSignalResult2, Key, Key1)
					SessionScopedSignal2_4(WithMovedEntryResult2)
				end)
			end
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), SessionScopedSignal2 (copy), SessionScopedSignal2_1 (copy), SessionScopedSignal2_2 (copy), SessionScopedSignal2_3 (copy), SessionScopedSignal2_4 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: SessionScopedSignal2 (upval), SessionScopedSignal2_1 (upval), SessionScopedSignal2_2 (upval), SessionScopedSignal2_3 (upval), SessionScopedSignal2_4 (upval)
				SessionScopedSignal2(nil)
				SessionScopedSignal2_1({})
				SessionScopedSignal2_2({})
				SessionScopedSignal2_3({})
				SessionScopedSignal2_4({})
			end)
		end
	}
end