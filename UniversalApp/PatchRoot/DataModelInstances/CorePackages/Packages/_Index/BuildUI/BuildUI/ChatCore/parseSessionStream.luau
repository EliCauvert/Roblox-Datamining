local CASDataHydrationModule = require(script:FindFirstAncestor("BuildUI").CASDataHydration)
local ChatTypesModule = require(script.Parent.chatTypes)
local PublishToolUtils = CASDataHydrationModule.PublishToolUtils
local SubagentTasks = CASDataHydrationModule.SubagentTasks
local TurnStateReducer = CASDataHydrationModule.TurnStateReducer

local function getEmittedAtSeconds(p1)
	local Meta = p1._meta
	local Roblox = if typeof(Meta) == "table" then Meta._roblox else nil
	local EmittedTime = if typeof(Roblox) == "table" then Roblox.emittedTime else nil
	
	if typeof(EmittedTime) == "string" then
		local Success, Result = pcall(DateTime.fromIsoDate, EmittedTime)
		
		return if Success and Result ~= nil then Result.UnixTimestamp else nil
	else
		return nil
	end
end

local function _(p1)
	return if p1 == nil or p1.type ~= "text" or typeof(p1.text) ~= "string" then "" else p1.text
end

local _ = function(p1)
	return if p1 == nil or p1.type ~= "image" or typeof(p1.uri) ~= "string" or p1.uri == "" then nil else { uri = p1.uri }
end

local function contentBlockToResourceAttachment(Content)
	return if Content == nil or Content.type ~= "resource_link" or typeof(Content.name) ~= "string" or Content.name == "" or typeof(Content.uri) ~= "string" or Content.uri == "" then if Content == nil or Content.type ~= "resource" or typeof(Content.resource) ~= "table" or typeof(Content.resource.uri) ~= "string" or Content.resource.uri == "" or typeof(Content.resource.text) ~= "string" then nil else { type = "resource", resource = Content.resource } else {
		type = "resource_link",
		name = Content.name,
		uri = Content.uri,
		mimeType = if typeof(Content.mimeType) == "string" then Content.mimeType else nil
	}
end

local function contentBlocksToText(Content): string
	if typeof(Content) ~= "table" then
		return ""
	end
	local List = {}
	
	for _, value in Content do
		local Text = if value == nil or value.type ~= "text" or typeof(value.text) ~= "string" then "" else value.text
		
		if Text ~= "" then
			table.insert(List, Text)
		end
	end
	return table.concat(List)
end

local function contentBlocksToImages(Content)
	local List = {}
	
	if typeof(Content) ~= "table" then
		return List
	end
	for _, value in Content do
		local Config = if value == nil or value.type ~= "image" or typeof(value.uri) ~= "string" or value.uri == "" then nil else { uri = value.uri }
		
		if Config ~= nil then
			table.insert(List, Config)
		end
	end
	return List
end

local function contentBlocksToResourceAttachments(Content)
	-- upvalues: contentBlockToResourceAttachment (copy)
	local List = {}
	
	if typeof(Content) ~= "table" then
		return List
	end
	for _, value in Content do
		local ContentBlockToResourceAttachmentResult = contentBlockToResourceAttachment(value)
		
		if ContentBlockToResourceAttachmentResult ~= nil then
			table.insert(List, ContentBlockToResourceAttachmentResult)
		end
	end
	return List
end

local _ = function(p1)
	local SequenceId: number = p1.sequenceId
	
	return if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
end

local _ = function(p1)
	-- upvalues: TurnStateReducer (copy)
	return TurnStateReducer.applySessionUpdate(p1, {
		sessionUpdate = "state_change",
		state = "idle",
		stop_reason = "cancelled"
	}, nil)
end

local _ = function(p1)
	local MessageId = p1.messageId
	
	return if typeof(MessageId) == "string" and MessageId ~= "" then MessageId else nil
end

local _ = function(p1): boolean
	return p1 == "agent_message" or (p1 == "agent_message_chunk" or (p1 == "tool_call_update" or (p1 == "tool_call_content_chunk" or (p1 == "state_change" or p1 == "agent_thought_chunk"))))
end

local _ = function(p1): boolean
	return p1.assistantText ~= "" or (#p1.activityItems > 0 or p1.toolCallCount > 0)
end

local _ = function(p1): boolean
	if p1.assistantText ~= "" or p1.toolCallCount > 0 then
		return true
	end
	for _, activityItem in p1.activityItems do
		if activityItem.kind ~= "thought" then
			return true
		end
	end
	return false
end

local _ = function(p2, Enabled): boolean
	local Flag = nil
	if p2.assistantText == "" and p2.toolCallCount <= 0 then
		Flag = false
		
		for _, activityItem in p2.activityItems do
			if activityItem.kind ~= "thought" then
				Flag = true
				break
			end
		end
	else
		Flag = true
	end
	if not Flag then
		Flag = #p2.pendingAgentMessageContent > 0 or (Enabled == true and p2.latestThought ~= nil and not p2.isDone or (p2.status == "cancelled" or (p2.stopReason == "cancelled" or p2.stopReason == "error")))
	end
	return Flag
end

local _ = function(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		local SequenceId: number = A.sequenceId
		local SequenceId1: number = B.sequenceId
		
		return ((if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil) or -1) < ((if typeof(SequenceId1) == "number" and SequenceId1 >= 0 then SequenceId1 else nil) or -1)
	end)
	
	return Copy
end

local function parseChatItems(List, p3, IsStartsMidTurn)
	-- upvalues: contentBlocksToText (copy), contentBlocksToImages (copy), contentBlocksToResourceAttachments (copy), contentBlockToResourceAttachment (copy), TurnStateReducer (copy), getEmittedAtSeconds (copy)
	local List1 = {}
	local List2 = {}
	local TurnState = nil
	local StartSequenceId = nil
	local EndSequenceId = nil
	local SequenceIds = {}
	local Flag = false
	local Flag1: boolean = IsStartsMidTurn
	
	local function flushActiveTurn(Enabled)
		-- upvalues: TurnState (ref), Flag (ref), List1 (copy), StartSequenceId (ref), EndSequenceId (ref), SequenceIds (ref), List2 (copy)
		repeat
			if TurnState ~= nil and Flag then
				local TurnState1 = TurnState
				local Flag1 = nil
				
				if TurnState1.assistantText == "" and TurnState1.toolCallCount <= 0 then
					Flag1 = false
					
					for _, activityItem in TurnState1.activityItems do
						if activityItem.kind ~= "thought" then
							Flag1 = true
							break
						end
					end
				else
					Flag1 = true
				end
				if not Flag1 then
					Flag1 = #TurnState1.pendingAgentMessageContent > 0 or (Enabled == true and TurnState1.latestThought ~= nil and not TurnState1.isDone or (TurnState1.status == "cancelled" or (TurnState1.stopReason == "cancelled" or TurnState1.stopReason == "error")))
				end
				if Flag1 then
					table.insert(List1, {
						kind = "assistant_turn",
						startSequenceId = StartSequenceId,
						endSequenceId = EndSequenceId,
						sequenceIds = SequenceIds,
						turnState = TurnState
					})
					break
				end
			end
			if TurnState == nil or not Flag or StartSequenceId == nil or not TurnState.isDone then break end
			table.insert(List2, StartSequenceId)
		until true
		TurnState = nil
		StartSequenceId = nil
		EndSequenceId = nil
		SequenceIds = {}
		Flag = false
	end
	
	local function appendUserMessage(MessageId, SequenceId, Text, Images, ResourceAttachments)
		-- upvalues: List1 (copy)
		if Text == "" and #Images == 0 and #ResourceAttachments == 0 then return end
		local Entry = List1[#List1]
		
		if Entry == nil or Entry.kind ~= "user_message" or Entry.messageId ~= MessageId or MessageId == nil then
			table.insert(List1, {
				kind = "user_message",
				messageId = MessageId,
				sequenceId = SequenceId,
				text = Text,
				images = Images,
				resourceAttachments = ResourceAttachments
			})
			
			return
		end
		Entry.text ..= Text
		
		for _, image in Images do
			table.insert(Entry.images, image)
		end
		for _, resourceAttachment in ResourceAttachments do
			table.insert(Entry.resourceAttachments, resourceAttachment)
		end
	end
	
	local function _()
		-- upvalues: List1 (copy)
		local Entry = nil
		for i = #List1, 1, -1 do
			Entry = List1[i]
			
			if Entry.kind == "assistant_turn" then
				Entry.isPast = true
				break
			end
		end
	end
	local Entry = nil
	local Entry1 = nil
	
	for _, value1 in List do
		local SessionUpdate = value1.sessionUpdate
		local SequenceId: number = value1.sequenceId
		local SequenceId1 = if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
		
		if SessionUpdate ~= "user_message" and SessionUpdate ~= "user_message_chunk" then
			if SessionUpdate == "agent_message" or (SessionUpdate == "agent_message_chunk" or (SessionUpdate == "tool_call_update" or (SessionUpdate == "tool_call_content_chunk" or (SessionUpdate == "state_change" or SessionUpdate == "agent_thought_chunk")))) then
				if TurnState == nil then
					TurnState = TurnStateReducer.createEmptyTurnState(p3)
					
					if IsStartsMidTurn then
						for i1 = #List1, 1, -1 do
							Entry = List1[i1]
							
							if Entry.kind ~= "assistant_turn" then
								continue
							end
							Entry.isPast = true
							break
						end
					end
					if Flag1 then
						Flag = true
						Flag1 = false
					end
				end
				if SessionUpdate == "state_change" and value1.state == "running" then
					Flag = true
				end
				if SequenceId1 ~= nil then
					table.insert(SequenceIds, SequenceId1)
					
					if StartSequenceId == nil or SequenceId1 < StartSequenceId then
						StartSequenceId = SequenceId1
					end
					if EndSequenceId == nil or EndSequenceId < SequenceId1 then
						EndSequenceId = SequenceId1
					end
				end
				TurnState = TurnStateReducer.applySessionUpdate(TurnState, value1, { sequenceNumber = SequenceId1 })
				
				if TurnState.isDone then
					flushActiveTurn(nil)
				end
				continue
			end
			continue
		end
		if TurnState ~= nil then
			local TurnState1 = TurnState
			
			if TurnState1.assistantText ~= "" or (#TurnState1.activityItems > 0 or TurnState1.toolCallCount > 0) then
				flushActiveTurn(nil)
			end
		end
		local ContentBlocksToTextResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToTextResult = contentBlocksToText(value1.content)
		else
			local Content = value1.content
			ContentBlocksToTextResult = if Content == nil or Content.type ~= "text" or typeof(Content.text) ~= "string" then "" else Content.text
		end
		local ContentBlocksToImagesResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToImagesResult = contentBlocksToImages(value1.content)
		else
			ContentBlocksToImagesResult = {}
			local Content = value1.content
			local Config = if Content == nil or Content.type ~= "image" or typeof(Content.uri) ~= "string" or Content.uri == "" then nil else { uri = Content.uri }
			
			if Config ~= nil then
				table.insert(ContentBlocksToImagesResult, Config)
			end
		end
		local ContentBlocksToResourceAttachmentsResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToResourceAttachmentsResult = contentBlocksToResourceAttachments(value1.content)
		else
			ContentBlocksToResourceAttachmentsResult = {}
			local ContentBlockToResourceAttachmentResult = contentBlockToResourceAttachment(value1.content)
			
			if ContentBlockToResourceAttachmentResult ~= nil then
				table.insert(ContentBlocksToResourceAttachmentsResult, ContentBlockToResourceAttachmentResult)
			end
		end
		local MessageId = value1.messageId
		appendUserMessage(if typeof(MessageId) == "string" and MessageId ~= "" then MessageId else nil, SequenceId1, ContentBlocksToTextResult, ContentBlocksToImagesResult, ContentBlocksToResourceAttachmentsResult)
		Flag1 = false
		
		if IsStartsMidTurn then
			for i = #List1, 1, -1 do
				Entry1 = List1[i]
				
				if Entry1.kind ~= "assistant_turn" then
					continue
				end
				Entry1.isPast = true
				break
			end
		end
	end
	local v1 = nil
	
	if TurnState ~= nil and Flag and not TurnState.isDone then
		local TurnState2 = TurnState
		local Flag2 = nil
		
		if TurnState2.assistantText == "" and TurnState2.toolCallCount <= 0 then
			Flag2 = false
			
			for _, activityItem in TurnState2.activityItems do
				if activityItem.kind ~= "thought" then
					Flag2 = true
					break
				end
			end
		else
			Flag2 = true
		end
		if not Flag2 then
			Flag2 = #TurnState2.pendingAgentMessageContent > 0 or ((if TurnState2.latestThought == nil then TurnState2.status == "cancelled" else not TurnState2.isDone or TurnState2.status == "cancelled") or (TurnState2.stopReason == "cancelled" or TurnState2.stopReason == "error"))
		end
		if not Flag2 then
			local Copy = table.clone(SequenceIds)
			local LastEmittedAtSeconds = nil
			
			for _, value in List do
				local SequenceId: number = value.sequenceId
				local Value = if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
				
				if Value ~= nil and (StartSequenceId or 0) <= Value then
					if not table.find(Copy, Value) then
						table.insert(Copy, Value)
					end
					local EmittedAtSeconds = getEmittedAtSeconds(value)
					
					if EmittedAtSeconds ~= nil and (LastEmittedAtSeconds == nil or LastEmittedAtSeconds < EmittedAtSeconds) then
						LastEmittedAtSeconds = EmittedAtSeconds
					end
				end
			end
			table.sort(Copy)
			v1 = {
				turnState = TurnState,
				startSequenceId = StartSequenceId,
				sequenceIds = Copy,
				lastEmittedAtSeconds = LastEmittedAtSeconds
			}
		end
	end
	flushActiveTurn(true)
	
	return List1, v1, List2
end

local function mergeSentImages(Tbl, p4)
	if p4 == nil or #Tbl == 0 then
		return Tbl
	end
	local v2 = nil
	
	for i, value in Tbl do
		local v3 = if value.uri == nil then nil else p4[value.uri]
		
		if v3 ~= nil and (v3.previewContent ~= nil or v3.aspectRatio ~= nil or v3.capture ~= nil) then
			if v2 == nil then
				v2 = table.clone(Tbl)
			end
			v2[i] = v3
		end
	end
	return v2 or Tbl
end

local function buildUserMessageItem(UserMessageItem, SessionId, SentImagesByUri)
	-- upvalues: mergeSentImages (copy)
	return {
		kind = "user_message",
		id = if SessionId == nil or UserMessageItem.sequenceId == nil then UserMessageItem.messageId else `{SessionId}:{UserMessageItem.sequenceId}:user`,
		text = UserMessageItem.text,
		images = mergeSentImages(UserMessageItem.images, SentImagesByUri),
		resourceAttachments = if #UserMessageItem.resourceAttachments > 0 then UserMessageItem.resourceAttachments else nil
	}
end

local _ = function(p5, p6)
	return if p6 == nil or p5.eventMetaBySequenceId == nil then nil else p5.eventMetaBySequenceId[p6]
end

local function resolveTurnId(TurnState, p5)
	local EndSequenceId = p5.endSequenceId
	local EventMetaBySequenceIdEntry = if EndSequenceId == nil or TurnState.eventMetaBySequenceId == nil then nil else TurnState.eventMetaBySequenceId[EndSequenceId]
	
	if EventMetaBySequenceIdEntry ~= nil and EventMetaBySequenceIdEntry.turnId ~= nil then
		return EventMetaBySequenceIdEntry.turnId
	end
	local EventMetaBySequenceIdEntry1 = nil
	for _, sequenceId in p5.sequenceIds do
		EventMetaBySequenceIdEntry1 = if sequenceId == nil or TurnState.eventMetaBySequenceId == nil then nil else TurnState.eventMetaBySequenceId[sequenceId]
		
		if EventMetaBySequenceIdEntry1 ~= nil and EventMetaBySequenceIdEntry1.turnId ~= nil then
			return EventMetaBySequenceIdEntry1.turnId
		end
	end
	return nil
end

local function buildTurnFeedbackIds(p6, TurnFeedbackIds)
	-- upvalues: PublishToolUtils (copy), resolveTurnId (copy)
	local LatestSuccessfulResult = PublishToolUtils.getLatestSuccessfulResult(p6.turnState)
	
	return {
		universeId = TurnFeedbackIds.universeId,
		placeId = TurnFeedbackIds.placeId,
		sessionId = TurnFeedbackIds.sessionId,
		sequenceId = p6.endSequenceId,
		turnId = resolveTurnId(p6.turnState, p6),
		publishedVersionNumber = if LatestSuccessfulResult == nil then nil else LatestSuccessfulResult.publishedVersionNumber,
		rollbackTargetVersionNumber = if LatestSuccessfulResult == nil then nil else LatestSuccessfulResult.rollbackTargetVersionNumber
	}
end

return function(Tbl, p6)
	-- upvalues: parseChatItems (copy), buildUserMessageItem (copy), TurnStateReducer (copy), PublishToolUtils (copy), SubagentTasks (copy), buildTurnFeedbackIds (copy), ChatTypesModule (copy)
	local SessionId = p6.sessionId
	local IsStartsMidTurn = p6.startsMidTurn == true
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		local SequenceId: number = A.sequenceId
		local SequenceId1: number = B.sequenceId
		
		return ((if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil) or -1) < ((if typeof(SequenceId1) == "number" and SequenceId1 >= 0 then SequenceId1 else nil) or -1)
	end)
	local ParseChatItemsResult, ParseChatItemsResult2, ParseChatItemsResult3 = parseChatItems(Copy, SessionId or "", IsStartsMidTurn)
	local LatestSequenceId = nil
	
	for _, value in Tbl do
		local SequenceId: number = value.sequenceId
		local SequenceId1 = if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
		
		if SequenceId1 ~= nil and (LatestSequenceId == nil or LatestSequenceId < SequenceId1) then
			LatestSequenceId = SequenceId1
		end
	end
	local List = {}
	local IncludesPublishTool = false
	local SubagentTaskState = nil
	local Count: number? = nil
	local ActiveTurnState = nil
	local StartSequenceId = nil
	local SequenceIds = nil
	local Count1: number? = nil
	local CancelledTurnEnded = false
	local LatestDoneTurnStartSequenceId = nil
	
	for _, value1 in ParseChatItemsResult3 do
		if LatestDoneTurnStartSequenceId == nil or LatestDoneTurnStartSequenceId < value1 then
			LatestDoneTurnStartSequenceId = value1
		end
		if value1 == p6.optimisticCancelledStartSequenceId then
			CancelledTurnEnded = true
		end
	end
	for _, value2 in ParseChatItemsResult do
		if value2.kind == "user_message" then
			table.insert(List, (buildUserMessageItem(value2, SessionId, p6.sentImagesByUri)))
			continue
		end
		local TurnState = value2.turnState
		
		if TurnState.isDone and value2.startSequenceId ~= nil then
			local StartSequenceId1 = value2.startSequenceId
			
			if LatestDoneTurnStartSequenceId == nil or LatestDoneTurnStartSequenceId < StartSequenceId1 then
				LatestDoneTurnStartSequenceId = StartSequenceId1
			end
			if StartSequenceId1 == p6.optimisticCancelledStartSequenceId then
				CancelledTurnEnded = true
			end
		end
		local NoIsDone: boolean = p6.optimisticCancelledStartSequenceId ~= nil and (value2.startSequenceId == p6.optimisticCancelledStartSequenceId and not TurnState.isDone)
		
		if NoIsDone then
			TurnState = TurnStateReducer.applySessionUpdate(TurnState, {
				sessionUpdate = "state_change",
				state = "idle",
				stop_reason = "cancelled"
			}, nil)
		end
		local IncludesPublishPlaceToolResult = PublishToolUtils.includesPublishPlaceTool(TurnState)
		
		if IncludesPublishPlaceToolResult then
			IncludesPublishTool = true
		end
		local FromTurnStateResult = SubagentTasks.fromTurnState(TurnState)
		
		if FromTurnStateResult ~= nil then
			SubagentTaskState = FromTurnStateResult
		end
		local Text = if SessionId == nil or value2.startSequenceId == nil then nil else `{SessionId}:{value2.startSequenceId}`
		local NoIsDone1 = not TurnState.isDone
		table.insert(List, {
			kind = "assistant_turn",
			id = Text,
			isDone = TurnState.isDone,
			turnState = TurnState,
			turnKey = Text,
			startSequenceId = value2.startSequenceId,
			endSequenceId = value2.endSequenceId,
			isOptimisticallyCancelled = if NoIsDone then true else nil,
			optimisticLocalTools = if NoIsDone1 then p6.optimisticLocalTools else nil,
			universeId = p6.universeId,
			sessionId = SessionId,
			turnFeedbackIds = buildTurnFeedbackIds(value2, p6)
		})
		
		if IncludesPublishPlaceToolResult and TurnState.isDone then
			Count1 = #List
		end
		if NoIsDone1 and (not IsStartsMidTurn or value2.isPast ~= true) then
			Count = #List
			ActiveTurnState = TurnState
			StartSequenceId = value2.startSequenceId
			SequenceIds = value2.sequenceIds
		end
	end
	local TurnState = nil
	local StartSequenceId2 = nil
	local SequenceIds1 = nil
	local IsLastEmittedAtSecondsAbove: boolean = ParseChatItemsResult2 ~= nil and (ParseChatItemsResult2.lastEmittedAtSeconds ~= nil and (p6.nowUnixSeconds or os.time()) - ParseChatItemsResult2.lastEmittedAtSeconds > 600)
	
	if ParseChatItemsResult2 ~= nil and not IsLastEmittedAtSecondsAbove and (p6.optimisticCancelledStartSequenceId == nil or ParseChatItemsResult2.startSequenceId ~= p6.optimisticCancelledStartSequenceId) then
		TurnState = ParseChatItemsResult2.turnState
		StartSequenceId2 = ParseChatItemsResult2.startSequenceId
		SequenceIds1 = ParseChatItemsResult2.sequenceIds
	end
	local HasCount: boolean = Count ~= nil or TurnState ~= nil
	
	if Count1 ~= nil then
		List[Count1].isLatestPublishTurn = true
	end
	local IsAwaitingUserMessageEcho = false
	local PendingUserMessage = p6.pendingUserMessage
	local PendingUserImages = p6.pendingUserImages or {}
	local PendingUserResourceAttachments = p6.pendingUserResourceAttachments or {}
	
	if PendingUserMessage ~= nil and PendingUserMessage ~= "" or (#PendingUserImages > 0 or #PendingUserResourceAttachments > 0) then
		local PendingUserMessageAfterSequenceId = p6.pendingUserMessageAfterSequenceId or -1
		local Flag = false
		
		for _, value3 in ParseChatItemsResult do
			if value3.kind == "user_message" then
				local SequenceId = value3.sequenceId
				
				if SequenceId ~= nil and PendingUserMessageAfterSequenceId < SequenceId then
					Flag = true
					break
				end
			end
		end
		if not Flag then
			IsAwaitingUserMessageEcho = true
			table.insert(List, {
				kind = "user_message",
				id = if SessionId == nil then nil else `{SessionId}{ChatTypesModule.PENDING_USER_MESSAGE_ID_SUFFIX}`,
				text = PendingUserMessage or "",
				images = PendingUserImages,
				resourceAttachments = PendingUserResourceAttachments
			})
		end
	end
	local LiveAssistantMessage = p6.liveAssistantMessage
	local Entry = List[#List]
	local NoStartSequenceId: boolean = Entry ~= nil and Entry.kind == "assistant_turn"
	
	if NoStartSequenceId then
		local StartSequenceId3 = Entry.startSequenceId
		NoStartSequenceId = StartSequenceId3 == nil or (p6.pendingUserMessageAfterSequenceId or -1) < StartSequenceId3
	end
	if LiveAssistantMessage ~= nil and not NoStartSequenceId then
		local LiveName = if SessionId == nil then nil else `{SessionId}:live`
		table.insert(List, {
			kind = "assistant_turn",
			isDone = false,
			id = LiveName,
			turnKey = LiveName,
			loading = LiveAssistantMessage.setupErrorText == nil or nil,
			setupErrorText = LiveAssistantMessage.setupErrorText,
			universeId = p6.universeId,
			turnFeedbackIds = {}
		})
	end
	return {
		messages = List,
		includesPublishTool = IncludesPublishTool,
		activeTurnItemIndex = Count,
		activeTurnState = ActiveTurnState,
		activeTurnStartSequenceId = StartSequenceId,
		activeTurnSequenceIds = SequenceIds,
		hasOpenTurn = HasCount,
		openTurnState = TurnState,
		openTurnStartSequenceId = StartSequenceId2,
		openTurnSequenceIds = SequenceIds1,
		cancelledTurnEnded = CancelledTurnEnded,
		latestDoneTurnStartSequenceId = LatestDoneTurnStartSequenceId,
		subagentTaskState = SubagentTaskState,
		isAwaitingUserMessageEcho = IsAwaitingUserMessageEcho,
		latestSequenceId = LatestSequenceId
	}
end