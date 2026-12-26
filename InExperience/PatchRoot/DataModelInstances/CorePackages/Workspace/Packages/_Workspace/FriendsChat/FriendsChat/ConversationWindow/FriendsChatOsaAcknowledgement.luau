-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local GetConversationStoreModule = require(Parent.AppChat.GetConversationStore)
local FetchConversationDetailsToSignalsModule = require(Parent.AppChat.fetchConversationDetailsToSignals)
local UseIsGuiInChatVisibleModule = require(Parent.AppChat.useIsGuiInChatVisible)
local NewResult = require(Parent.ExpChatShared).Logger:new(script.Name)
local T = {}
local RecordModalSequenceResponseResults = {}
local T1 = {}
local T2 = {}

local function getSubmissionKey(ConversationId): string --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return `{if LocalPlayer then LocalPlayer.UserId else 0}:{ConversationId}`
end

local function isRetryable(p1): boolean --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	if typeof(p1) == "table" then
		local StatusCode = p1.StatusCode or (p1.statusCode or p1.responseCode)
		
		return StatusCode == nil or (StatusCode <= 0 or (StatusCode == 408 or (StatusCode == 429 or StatusCode >= 500)))
	else
		return true
	end
end

local function markAcknowledged(ConversationId)
	-- upvalues: GetConversationStoreModule (copy), AppChatNetworkingModule (copy)
	local ConversationStoreModule = GetConversationStoreModule(false)
	local Conversation = ConversationStoreModule.getConversation(ConversationId, false)
	
	if Conversation and Conversation.osaAcknowledgementStatus ~= AppChatNetworkingModule.Constants.OsaAcknowledgementStatusResponse.Acknowledged then
		local Copy = table.clone(Conversation)
		Copy.osaAcknowledgementStatus = AppChatNetworkingModule.Constants.OsaAcknowledgementStatusResponse.Acknowledged
		ConversationStoreModule.upsertConversation(Copy)
	end
end

return {
	useAcknowledgement = function(p1)
		-- upvalues: ReactModule (copy), SignalsModule (copy), GetConversationStoreModule (copy), SignalsReactModule (copy), AppChatNetworkingModule (copy), UseIsGuiInChatVisibleModule (copy), Players (copy), T (copy), T2 (copy), T1 (copy), RecordModalSequenceResponseResults (copy), markAcknowledged (copy), FetchConversationDetailsToSignalsModule (copy), NewResult (copy), getSubmissionKey (copy), isRetryable (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), GetConversationStoreModule (upval), p1 (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: GetConversationStoreModule (upval), p1 (upval)
				return GetConversationStoreModule(p2).getConversation(p1.conversationId, p2)
			end)
		end, { p1.conversationId })))
		local IsOsaAcknowledgementStatusMatch: boolean = UseSignalStateResult ~= nil and UseSignalStateResult.osaAcknowledgementStatus == AppChatNetworkingModule.Constants.OsaAcknowledgementStatusResponse.Unacknowledged
		local Source = if UseSignalStateResult then UseSignalStateResult.source else nil
		local UseIsGuiInChatVisibleModuleResult = UseIsGuiInChatVisibleModule(p1.guiObjectRef, { p1.guiObjectRef.current })
		local UseStateResult, UseStateResult2 = ReactModule.useState(0)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), Players (upval), IsOsaAcknowledgementStatusMatch (copy), UseIsGuiInChatVisibleModuleResult (copy), T (upval), T2 (upval), T1 (upval), UseStateResult2 (copy), RecordModalSequenceResponseResults (upval), Source (copy), AppChatNetworkingModule (upval), markAcknowledged (upval), FetchConversationDetailsToSignalsModule (upval), NewResult (upval), getSubmissionKey (upval), isRetryable (upval)
			local ConversationId = p1.conversationId
			local SubmissionKey: string = getSubmissionKey(ConversationId)
			
			if ConversationId == "" or not IsOsaAcknowledgementStatusMatch or not UseIsGuiInChatVisibleModuleResult or T[SubmissionKey] or T2[SubmissionKey] then return end
			local Flag = false
			
			local function scheduleRetry(Err)
				-- upvalues: T1 (upval), SubmissionKey (copy), T2 (upval), Flag (ref), UseStateResult2 (upval), isRetryable (upval)
				local Entry = T1[SubmissionKey] or 0
				local IsRetryable: boolean = isRetryable(Err)
				if not IsRetryable or Entry >= 4 then
					T2[SubmissionKey] = true
				else
					task.delay(2 ^ math.max(Entry - 1, 0) * 1, function()
						-- upvalues: Flag (upval), UseStateResult2 (upval)
						if not Flag then
							UseStateResult2(function(A: number): number
								return A + 1
							end)
						end
					end)
				end
			end
			
			local RecordModalSequenceResponseResult = RecordModalSequenceResponseResults[SubmissionKey]
			
			if RecordModalSequenceResponseResult then
				RecordModalSequenceResponseResult:catch(scheduleRetry)
				
				return function()
					-- upvalues: Flag (ref)
					Flag = true
				end
			else
				local IsFriends = Source == "friends"
				local RecordModalSequenceResponseResult1 = AppChatNetworkingModule.http.RecordModalSequenceResponse(nil, {
					actionType = "record_has_seen",
					modalSequence = "conversation_inline_top_modal",
					modalVariant = "OsaContextCard",
					conversationId = if IsFriends then nil else ConversationId,
					friendId = if IsFriends then p1.userId else nil
				})
				T1[SubmissionKey] = (T1[SubmissionKey] or 0) + 1
				RecordModalSequenceResponseResults[SubmissionKey] = RecordModalSequenceResponseResult1
				RecordModalSequenceResponseResult1:andThen(function()
					-- upvalues: RecordModalSequenceResponseResults (upval), SubmissionKey (copy), T1 (upval), T (upval), markAcknowledged (upval), ConversationId (copy), IsFriends (copy), FetchConversationDetailsToSignalsModule (upval), NewResult (upval)
					RecordModalSequenceResponseResults[SubmissionKey] = nil
					T1[SubmissionKey] = nil
					T[SubmissionKey] = true
					markAcknowledged(ConversationId)
					
					if not IsFriends then
						FetchConversationDetailsToSignalsModule(ConversationId):andThen(function()
							-- upvalues: markAcknowledged (upval), ConversationId (upval)
							markAcknowledged(ConversationId)
						end):catch(function(Err)
							-- upvalues: NewResult (upval)
							NewResult:warning(`Failed to refresh conversation after Friends Chat OSA acknowledgement: {tostring(Err)}`)
						end)
					end
				end):catch(function(Err)
					-- upvalues: RecordModalSequenceResponseResults (upval), SubmissionKey (copy), NewResult (upval), scheduleRetry (copy)
					RecordModalSequenceResponseResults[SubmissionKey] = nil
					NewResult:error(`Failed to record Friends Chat OSA acknowledgement: {tostring(Err)}`)
					scheduleRetry(Err)
				end)
				
				return function()
					-- upvalues: Flag (ref)
					Flag = true
				end
			end
		end, {
			p1.conversationId, p1.userId, IsOsaAcknowledgementStatusMatch,
			UseIsGuiInChatVisibleModuleResult, Source, UseStateResult
		})
	end,
	hasSubmitted = function(p1): boolean
		-- upvalues: T (copy), Players (copy), getSubmissionKey (copy)
		return T[getSubmissionKey(p1)] == true
	end
}