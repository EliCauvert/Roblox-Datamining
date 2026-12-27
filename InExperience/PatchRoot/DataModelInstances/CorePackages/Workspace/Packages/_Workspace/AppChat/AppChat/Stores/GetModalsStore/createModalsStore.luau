local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local LoggerModule = require(AppChat.Logger)
local FFlagEnableAEGIS2AppChatConversationBanner = require(Parent.SharedFlags).FFlagEnableAEGIS2AppChatConversationBanner
local ModalSequence = require(Parent.AppChatNetworking).Constants.ModalSequence

local function _(Tbl, Key, p1)
	local Copy = table.clone(Tbl)
	Copy[Key] = p1
	
	return Copy
end

local _ = function(Tbl, Key)
	if Tbl[Key] == nil then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy[Key] = nil
		
		return Copy
	end
end

local _ = function(Tbl, Key, Key1)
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
	-- upvalues: CreateSessionScopedSignalFunction (copy), ModalSequence (copy), FFlagEnableAEGIS2AppChatConversationBanner (copy), LoggerModule (copy), SignalsExperimentalModule (copy)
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
		setConversationTopModal = function(Key, p1)
			-- upvalues: SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy)
			local Copy = table.clone((SessionScopedSignal1(false)))
			Copy[Key] = p1
			SessionScopedSignal2_1(Copy)
		end,
		setConversationOverlay = function(Key, p1)
			-- upvalues: SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy)
			local Copy = table.clone((SessionScopedSignal3(false)))
			Copy[Key] = p1
			SessionScopedSignal2_2(Copy)
		end,
		setPendingStateModal = function(Key, p1)
			-- upvalues: SessionScopedSignal2_3 (copy), SessionScopedSignal4 (copy)
			local Copy = table.clone((SessionScopedSignal4(false)))
			Copy[Key] = p1
			SessionScopedSignal2_3(Copy)
		end,
		setConversationBottomModal = function(Key, p1)
			-- upvalues: SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy)
			local Copy = table.clone((SessionScopedSignal5(false)))
			Copy[Key] = p1
			SessionScopedSignal2_4(Copy)
		end,
		dismissedChatModal = function(ConversationOverlay, Key)
			-- upvalues: ModalSequence (upval), SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy)
			if not Key then return end
			if ConversationOverlay == ModalSequence.ConversationOverlay then
				local SessionScopedSignalResult = SessionScopedSignal3(false)
				local SessionScopedSignalResult1 = nil
				
				if SessionScopedSignalResult[Key] == nil then
					SessionScopedSignalResult1 = SessionScopedSignalResult
				else
					local Copy = table.clone(SessionScopedSignalResult)
					Copy[Key] = nil
					SessionScopedSignalResult1 = Copy
				end
				SessionScopedSignal2_2(SessionScopedSignalResult1)
				
				return
			else
				if ConversationOverlay == ModalSequence.ConversationTopModal then
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local SessionScopedSignalResult2 = nil
					
					if SessionScopedSignalResult[Key] == nil then
						SessionScopedSignalResult2 = SessionScopedSignalResult
					else
						local Copy = table.clone(SessionScopedSignalResult)
						Copy[Key] = nil
						SessionScopedSignalResult2 = Copy
					end
					SessionScopedSignal2_1(SessionScopedSignalResult2)
				end
			end
		end,
		dismissedAllConversationModalsForSequence = function(ConversationBottomModal)
			-- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (upval), ModalSequence (upval), LoggerModule (upval), SessionScopedSignal2_4 (copy)
			if FFlagEnableAEGIS2AppChatConversationBanner and ConversationBottomModal == ModalSequence.ConversationBottomModal then
				LoggerModule:debug("Removing all modals of sequence:ConversationBottomModal from the store")
				SessionScopedSignal2_4({})
				
				return
			else
				LoggerModule:warning(`DismissedAllConversationModalsForSequence received unsupported modal sequence: {ConversationBottomModal} `)
			end
		end,
		removedConversation = function(p1)
			-- upvalues: SignalsExperimentalModule (upval), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), SessionScopedSignal2_3 (copy), SessionScopedSignal4 (copy), SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy)
			if p1 then
				SignalsExperimentalModule.batch(function()
					-- upvalues: SessionScopedSignal2_1 (upval), SessionScopedSignal1 (upval), p1 (copy), SessionScopedSignal2_3 (upval), SessionScopedSignal4 (upval), SessionScopedSignal2_4 (upval), SessionScopedSignal5 (upval)
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local SessionScopedSignalResult1 = nil
					
					if SessionScopedSignalResult[p1] == nil then
						SessionScopedSignalResult1 = SessionScopedSignalResult
					else
						local Copy = table.clone(SessionScopedSignalResult)
						Copy[p1] = nil
						SessionScopedSignalResult1 = Copy
					end
					SessionScopedSignal2_1(SessionScopedSignalResult1)
					local SessionScopedSignalResult2 = SessionScopedSignal4(false)
					local SessionScopedSignalResult21 = nil
					
					if SessionScopedSignalResult2[p1] == nil then
						SessionScopedSignalResult21 = SessionScopedSignalResult2
					else
						local Copy = table.clone(SessionScopedSignalResult2)
						Copy[p1] = nil
						SessionScopedSignalResult21 = Copy
					end
					SessionScopedSignal2_3(SessionScopedSignalResult21)
					local SessionScopedSignalResult3 = SessionScopedSignal5(false)
					local SessionScopedSignalResult31 = nil
					
					if SessionScopedSignalResult3[p1] == nil then
						SessionScopedSignalResult31 = SessionScopedSignalResult3
					else
						local Copy = table.clone(SessionScopedSignalResult3)
						Copy[p1] = nil
						SessionScopedSignalResult31 = Copy
					end
					SessionScopedSignal2_4(SessionScopedSignalResult31)
				end)
				
				return
			end
		end,
		friendConversationCreated = function(p1, p2)
			-- upvalues: SignalsExperimentalModule (upval), SessionScopedSignal2_1 (copy), SessionScopedSignal1 (copy), SessionScopedSignal2_2 (copy), SessionScopedSignal3 (copy), SessionScopedSignal2_4 (copy), SessionScopedSignal5 (copy)
			if p1 and p2 then
				SignalsExperimentalModule.batch(function()
					-- upvalues: SessionScopedSignal2_1 (upval), SessionScopedSignal1 (upval), p1 (copy), p2 (copy), SessionScopedSignal2_2 (upval), SessionScopedSignal3 (upval), SessionScopedSignal2_4 (upval), SessionScopedSignal5 (upval)
					local SessionScopedSignalResult = SessionScopedSignal1(false)
					local SessionScopedSignalResultEntry = SessionScopedSignalResult[p1]
					local SessionScopedSignalResult1 = nil
					
					if SessionScopedSignalResultEntry == nil or p1 == p2 then
						SessionScopedSignalResult1 = SessionScopedSignalResult
					else
						local Copy = table.clone(SessionScopedSignalResult)
						Copy[p2] = SessionScopedSignalResultEntry
						Copy[p1] = nil
						SessionScopedSignalResult1 = Copy
					end
					SessionScopedSignal2_1(SessionScopedSignalResult1)
					local SessionScopedSignalResult2 = SessionScopedSignal3(false)
					local SessionScopedSignalResultEntry1 = SessionScopedSignalResult2[p1]
					local SessionScopedSignalResult21 = nil
					
					if SessionScopedSignalResultEntry1 == nil or p1 == p2 then
						SessionScopedSignalResult21 = SessionScopedSignalResult2
					else
						local Copy = table.clone(SessionScopedSignalResult2)
						Copy[p2] = SessionScopedSignalResultEntry1
						Copy[p1] = nil
						SessionScopedSignalResult21 = Copy
					end
					SessionScopedSignal2_2(SessionScopedSignalResult21)
					local SessionScopedSignalResult3 = SessionScopedSignal5(false)
					local SessionScopedSignalResultEntry2 = SessionScopedSignalResult3[p1]
					local SessionScopedSignalResult31 = nil
					
					if SessionScopedSignalResultEntry2 == nil or p1 == p2 then
						SessionScopedSignalResult31 = SessionScopedSignalResult3
					else
						local Copy = table.clone(SessionScopedSignalResult3)
						Copy[p2] = SessionScopedSignalResultEntry2
						Copy[p1] = nil
						SessionScopedSignalResult31 = Copy
					end
					SessionScopedSignal2_4(SessionScopedSignalResult31)
				end)
				
				return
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