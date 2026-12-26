-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 26.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAgentChatModule = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local ChatTypesModule = require(script.Parent.chatTypes)
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceOpenTurnResumeModule = require(BuildExperience.Flags.FFlagBuildExperienceOpenTurnResume)
local FFlagBuildExperienceResumeAfterStopModule = require(BuildExperience.Flags.FFlagBuildExperienceResumeAfterStop)
local FFlagBuildExperienceUserMessageMergeGuardModule = require(BuildExperience.Flags.FFlagBuildExperienceUserMessageMergeGuard)
local FFlagBuildChatKeepSentImagePreviewsModule = require(BuildExperience.Flags.FFlagBuildChatKeepSentImagePreviews)
local FFlagBuildExperienceThoughtStatus = CreatorAgentChatModule.FFlagBuildExperienceThoughtStatus
local FFlagBuildExperienceGameListLiveHeader = CreatorAgentChatModule.FFlagBuildExperienceGameListLiveHeader
local PublishToolUtils = CreatorAgentChatModule.PublishToolUtils
local TurnStateReducer = CreatorAgentChatModule.TurnStateReducer
local SubagentTasks = CreatorAgentChatModule.SubagentTasks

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

local function contentBlockToText(Content) --[[ Line: 139 | Recovered 2 calls inlined by the compiler ]]
	return if Content == nil or Content.type ~= "text" or typeof(Content.text) ~= "string" then "" else Content.text
end

local function contentBlockToImage(Content) --[[ Line: 146 | Recovered 2 calls inlined by the compiler ]]
	return if Content == nil or Content.type ~= "image" or typeof(Content.uri) ~= "string" or Content.uri == "" then nil else { uri = Content.uri }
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
	-- upvalues: contentBlockToText (copy)
	if typeof(Content) ~= "table" then
		return ""
	end
	local List = {}
	
	for _, Value in Content do
		local ContentBlockToTextResult = contentBlockToText(Value)
		
		if ContentBlockToTextResult ~= "" then
			table.insert(List, ContentBlockToTextResult)
		end
	end
	return table.concat(List)
end

local function contentBlocksToImages(Content)
	-- upvalues: contentBlockToImage (copy)
	local List = {}
	
	if typeof(Content) ~= "table" then
		return List
	end
	for _, Value in Content do
		local ContentBlockToImageResult = contentBlockToImage(Value)
		
		if ContentBlockToImageResult ~= nil then
			table.insert(List, ContentBlockToImageResult)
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
	for _, Value in Content do
		local ContentBlockToResourceAttachmentResult = contentBlockToResourceAttachment(Value)
		
		if ContentBlockToResourceAttachmentResult ~= nil then
			table.insert(List, ContentBlockToResourceAttachmentResult)
		end
	end
	return List
end

local function getSequenceId(p1) --[[ Line: 228 | Recovered 5 calls inlined by the compiler ]]
	local SequenceId: number = p1.sequenceId
	
	return if typeof(SequenceId) == "number" and SequenceId >= 0 then SequenceId else nil
end

local function asOptimisticallyCancelled(p1)
	-- upvalues: TurnStateReducer (copy)
	return TurnStateReducer.applySessionUpdate(p1, {
		sessionUpdate = "state_change",
		state = "idle",
		stop_reason = "cancelled"
	}, nil)
end

local function getMessageId(p1) --[[ Line: 244 | Recovered 1 call inlined by the compiler ]]
	local MessageId = p1.messageId
	
	return if typeof(MessageId) == "string" and MessageId ~= "" then MessageId else nil
end

local function isAssistantTurnUpdate(SessionUpdate): boolean --[[ Line: 249 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceThoughtStatus (copy)
	return SessionUpdate == "agent_message" or (SessionUpdate == "agent_message_chunk" or (SessionUpdate == "tool_call_update" or (SessionUpdate == "tool_call_content_chunk" or (SessionUpdate == "state_change" or FFlagBuildExperienceThoughtStatus and SessionUpdate == "agent_thought_chunk"))))
end

local function hasAssistantTurnContent(TurnState): boolean --[[ Line: 258 | Recovered 2 calls inlined by the compiler ]]
	return TurnState.assistantText ~= "" or (#TurnState.activityItems > 0 or TurnState.toolCallCount > 0)
end

local function hasContentBeyondThoughts(p1): boolean
	if p1.assistantText ~= "" or p1.toolCallCount > 0 then
		return true
	end
	for _, ActivityItem in p1.activityItems do
		if ActivityItem.kind ~= "thought" then
			return true
		end
	end
	return false
end

local function shouldEmitAssistantTurn(TurnState, p2): boolean
	-- upvalues: FFlagBuildExperienceThoughtStatus (copy), hasAssistantTurnContent (copy)
	local HasAssistantTurnContent = nil
	if FFlagBuildExperienceThoughtStatus then
		if TurnState.assistantText ~= "" or TurnState.toolCallCount > 0 then
			HasAssistantTurnContent = true
		else
			HasAssistantTurnContent = false
			
			for _, ActivityItem in TurnState.activityItems do
				if ActivityItem.kind ~= "thought" then
					HasAssistantTurnContent = true
					break
				end
			end
		end
	else
		HasAssistantTurnContent = hasAssistantTurnContent(TurnState)
	end
	if not HasAssistantTurnContent then
		HasAssistantTurnContent = #TurnState.pendingAgentMessageContent > 0 or (FFlagBuildExperienceThoughtStatus and p2 and TurnState.latestThought ~= nil and not TurnState.isDone or (TurnState.status == "cancelled" or (TurnState.stopReason == "cancelled" or TurnState.stopReason == "error")))
	end
	return HasAssistantTurnContent
end

local function orderedBySequenceId(Tbl)
	-- upvalues: getSequenceId (copy)
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		-- upvalues: getSequenceId (upval)
		return (getSequenceId(A) or -1) < (getSequenceId(B) or -1)
	end)
	
	return Copy
end

local function parseChatItems(List, p3, IsStartsMidTurn)
	-- upvalues: FFlagBuildExperienceGameListLiveHeader (copy), shouldEmitAssistantTurn (copy), FFlagBuildExperienceThoughtStatus (copy), FFlagBuildExperienceResumeAfterStopModule (copy), FFlagBuildExperienceUserMessageMergeGuardModule (copy), contentBlocksToText (copy), contentBlocksToImages (copy), contentBlocksToResourceAttachments (copy), contentBlockToResourceAttachment (copy), TurnStateReducer (copy), FFlagBuildExperienceOpenTurnResumeModule (copy), getEmittedAtSeconds (copy), getSequenceId (copy), getMessageId (copy), isAssistantTurnUpdate (copy), hasAssistantTurnContent (copy), contentBlockToText (copy), contentBlockToImage (copy)
	local List1 = {}
	local StartSequenceIds = {}
	local TurnState = nil
	local StartSequenceId = nil
	local EndSequenceId = nil
	local SequenceIds = {}
	local Flag = false
	local IsStartsMidTurn1 = FFlagBuildExperienceGameListLiveHeader and IsStartsMidTurn
	
	local function flushActiveTurn(p4)
		-- upvalues: TurnState (ref), Flag (ref), shouldEmitAssistantTurn (upval), FFlagBuildExperienceThoughtStatus (upval), List1 (copy), StartSequenceId (ref), EndSequenceId (ref), SequenceIds (ref), FFlagBuildExperienceResumeAfterStopModule (upval), StartSequenceIds (copy)
		if TurnState == nil or not Flag or not shouldEmitAssistantTurn(TurnState, if FFlagBuildExperienceThoughtStatus then p4 else nil) then
			if FFlagBuildExperienceResumeAfterStopModule and TurnState ~= nil and Flag and StartSequenceId ~= nil and TurnState.isDone then
				table.insert(StartSequenceIds, StartSequenceId)
			end
		else
			table.insert(List1, {
				kind = "assistant_turn",
				startSequenceId = StartSequenceId,
				endSequenceId = EndSequenceId,
				sequenceIds = SequenceIds,
				turnState = TurnState
			})
		end
		TurnState = nil
		StartSequenceId = nil
		EndSequenceId = nil
		SequenceIds = {}
		Flag = false
	end
	
	local function appendUserMessage(MessageId, SequenceId, Text, Images, ResourceAttachments)
		-- upvalues: List1 (copy), FFlagBuildExperienceUserMessageMergeGuardModule (upval)
		if Text == "" and #Images == 0 and #ResourceAttachments == 0 then return end
		local Item = List1[#List1]
		
		if Item == nil or Item.kind ~= "user_message" or Item.messageId ~= MessageId or FFlagBuildExperienceUserMessageMergeGuardModule and MessageId == nil then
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
		Item.text ..= Text
		
		for _, Image in Images do
			table.insert(Item.images, Image)
		end
		for _, ResourceAttachment in ResourceAttachments do
			table.insert(Item.resourceAttachments, ResourceAttachment)
		end
	end
	
	local function markLatestTurnPast() --[[ Line: 390 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: List1 (copy)
		local Item = nil
		for i = #List1, 1, -1 do
			Item = List1[i]
			
			if Item.kind == "assistant_turn" then
				Item.isPast = true
				break
			end
		end
	end
	
	for _, Value1 in List do
		local SessionUpdate = Value1.sessionUpdate
		local SequenceId = getSequenceId(Value1)
		
		if SessionUpdate ~= "user_message" and SessionUpdate ~= "user_message_chunk" then
			if isAssistantTurnUpdate(SessionUpdate) then
				if TurnState == nil then
					TurnState = TurnStateReducer.createEmptyTurnState(p3)
					
					if FFlagBuildExperienceGameListLiveHeader and IsStartsMidTurn then
						markLatestTurnPast()
					end
					if FFlagBuildExperienceGameListLiveHeader and IsStartsMidTurn1 then
						Flag = true
						IsStartsMidTurn1 = false
					end
				end
				if SessionUpdate == "state_change" and Value1.state == "running" then
					Flag = true
				end
				if SequenceId ~= nil then
					table.insert(SequenceIds, SequenceId)
					
					if StartSequenceId == nil or SequenceId < StartSequenceId then
						StartSequenceId = SequenceId
					end
					if EndSequenceId == nil or EndSequenceId < SequenceId then
						EndSequenceId = SequenceId
					end
				end
				TurnState = TurnStateReducer.applySessionUpdate(TurnState, Value1, { sequenceNumber = SequenceId })
				
				if TurnState.isDone then
					flushActiveTurn()
				end
				continue
			end
			continue
		end
		if TurnState ~= nil then
			local TurnState1 = TurnState
			
			if hasAssistantTurnContent(TurnState1) then
				flushActiveTurn()
			end
		end
		local ContentBlocksToTextResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToTextResult = contentBlocksToText(Value1.content)
		else
			local Content = Value1.content
			ContentBlocksToTextResult = contentBlockToText(Content)
		end
		local ContentBlocksToImagesResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToImagesResult = contentBlocksToImages(Value1.content)
		else
			ContentBlocksToImagesResult = {}
			local Content = Value1.content
			local ContentBlockToImageResult = contentBlockToImage(Content)
			
			if ContentBlockToImageResult ~= nil then
				table.insert(ContentBlocksToImagesResult, ContentBlockToImageResult)
			end
		end
		local ContentBlocksToResourceAttachmentsResult = nil
		if SessionUpdate == "user_message" then
			ContentBlocksToResourceAttachmentsResult = contentBlocksToResourceAttachments(Value1.content)
		else
			ContentBlocksToResourceAttachmentsResult = {}
			local ContentBlockToResourceAttachmentResult = contentBlockToResourceAttachment(Value1.content)
			
			if ContentBlockToResourceAttachmentResult ~= nil then
				table.insert(ContentBlocksToResourceAttachmentsResult, ContentBlockToResourceAttachmentResult)
			end
		end
		appendUserMessage(getMessageId(Value1), SequenceId, ContentBlocksToTextResult, ContentBlocksToImagesResult, ContentBlocksToResourceAttachmentsResult)
		
		if FFlagBuildExperienceGameListLiveHeader then
			IsStartsMidTurn1 = false
			
			if IsStartsMidTurn then
				markLatestTurnPast()
			end
		end
	end
	local v1 = nil
	
	if FFlagBuildExperienceOpenTurnResumeModule and TurnState ~= nil and Flag and not TurnState.isDone and not shouldEmitAssistantTurn(TurnState, if FFlagBuildExperienceThoughtStatus then true else nil) then
		local Copy = table.clone(SequenceIds)
		local LastEmittedAtSeconds = nil
		
		for _, Value in List do
			local SequenceId1 = getSequenceId(Value)
			
			if SequenceId1 ~= nil and (StartSequenceId or 0) <= SequenceId1 then
				if not table.find(Copy, SequenceId1) then
					table.insert(Copy, SequenceId1)
				end
				local EmittedAtSeconds = getEmittedAtSeconds(Value)
				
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
	flushActiveTurn(if FFlagBuildExperienceThoughtStatus then true else nil)
	
	return List1, v1, StartSequenceIds
end

local function buildUserMessageItem(UserMessageItem, SessionId)
	return {
		kind = "user_message",
		id = if SessionId == nil or UserMessageItem.sequenceId == nil then UserMessageItem.messageId else `{SessionId}:{UserMessageItem.sequenceId}:user`,
		text = UserMessageItem.text,
		images = UserMessageItem.images,
		resourceAttachments = if #UserMessageItem.resourceAttachments > 0 then UserMessageItem.resourceAttachments else nil
	}
end

local function withSentImages(Images, SentImagesByUri)
	local Buffer = table.create(#Images)
	
	for _, Image in Images do
		local SentImagesByUriEntry = if Image.uri == nil then nil else SentImagesByUri[Image.uri]
		table.insert(Buffer, if SentImagesByUriEntry == nil then Image else SentImagesByUriEntry)
	end
	return Buffer
end

local function getEventMeta(p4, EndSequenceId) --[[ Line: 536 | Recovered 2 calls inlined by the compiler ]]
	return if EndSequenceId == nil or p4.eventMetaBySequenceId == nil then nil else p4.eventMetaBySequenceId[EndSequenceId]
end

local function resolveTurnId(TurnState, p4)
	-- upvalues: getEventMeta (copy)
	local EndSequenceId = p4.endSequenceId
	local EventMeta = getEventMeta(TurnState, EndSequenceId)
	
	if EventMeta ~= nil and EventMeta.turnId ~= nil then
		return EventMeta.turnId
	end
	local EventMeta1 = nil
	for _, SequenceId in p4.sequenceIds do
		EventMeta1 = getEventMeta(TurnState, SequenceId)
		
		if EventMeta1 ~= nil and EventMeta1.turnId ~= nil then
			return EventMeta1.turnId
		end
	end
	return nil
end

local function buildTurnFeedbackIds(p5, TurnFeedbackIds)
	-- upvalues: PublishToolUtils (copy), resolveTurnId (copy)
	local LatestSuccessfulResult = PublishToolUtils.getLatestSuccessfulResult(p5.turnState)
	
	return {
		universeId = TurnFeedbackIds.universeId,
		placeId = TurnFeedbackIds.placeId,
		sessionId = TurnFeedbackIds.sessionId,
		sequenceId = p5.endSequenceId,
		turnId = resolveTurnId(p5.turnState, p5),
		publishedVersionNumber = if LatestSuccessfulResult == nil then nil else LatestSuccessfulResult.publishedVersionNumber,
		rollbackTargetVersionNumber = if LatestSuccessfulResult == nil then nil else LatestSuccessfulResult.rollbackTargetVersionNumber
	}
end

return function(Tbl, p5)
	-- upvalues: parseChatItems (copy), FFlagBuildExperienceGameListLiveHeader (copy), buildUserMessageItem (copy), FFlagBuildChatKeepSentImagePreviewsModule (copy), withSentImages (copy), FFlagBuildExperienceResumeAfterStopModule (copy), TurnStateReducer (copy), PublishToolUtils (copy), SubagentTasks (copy), FFlagBuildAdUpsellModule (copy), buildTurnFeedbackIds (copy), FFlagBuildExperienceOpenTurnResumeModule (copy), ChatTypesModule (copy), getSequenceId (copy)
	local SessionId = p5.sessionId
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		return (getSequenceId(A) or -1) < (getSequenceId(B) or -1)
	end)
	local ParseChatItemsResult, ParseChatItemsResult2, ParseChatItemsResult3 = parseChatItems(Copy, SessionId or "", FFlagBuildExperienceGameListLiveHeader and p5.startsMidTurn == true)
	local LatestSequenceId = nil
	
	for _, Value in Tbl do
		local SequenceId = getSequenceId(Value)
		
		if SequenceId ~= nil and (LatestSequenceId == nil or LatestSequenceId < SequenceId) then
			LatestSequenceId = SequenceId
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
	
	for _, Value1 in ParseChatItemsResult3 do
		if LatestDoneTurnStartSequenceId == nil or LatestDoneTurnStartSequenceId < Value1 then
			LatestDoneTurnStartSequenceId = Value1
		end
		if Value1 == p5.optimisticCancelledStartSequenceId then
			CancelledTurnEnded = true
		end
	end
	for _, Value2 in ParseChatItemsResult do
		if Value2.kind == "user_message" then
			table.insert(List, (buildUserMessageItem(Value2, SessionId)))
			
			if FFlagBuildChatKeepSentImagePreviewsModule and p5.sentImagesByUri ~= nil then
				local Item = List[#List]
				Item.images = withSentImages(Item.images, p5.sentImagesByUri)
			end
			continue
		end
		local TurnState = Value2.turnState
		
		if FFlagBuildExperienceResumeAfterStopModule and TurnState.isDone and Value2.startSequenceId ~= nil then
			local StartSequenceId1 = Value2.startSequenceId
			
			if LatestDoneTurnStartSequenceId == nil or LatestDoneTurnStartSequenceId < StartSequenceId1 then
				LatestDoneTurnStartSequenceId = StartSequenceId1
			end
			if StartSequenceId1 == p5.optimisticCancelledStartSequenceId then
				CancelledTurnEnded = true
			end
		end
		local NoIsDone: boolean = p5.optimisticCancelledStartSequenceId ~= nil and (Value2.startSequenceId == p5.optimisticCancelledStartSequenceId and not TurnState.isDone)
		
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
		local Text = if SessionId == nil or Value2.startSequenceId == nil then nil else `{SessionId}:{Value2.startSequenceId}`
		local NoIsDone1 = not TurnState.isDone
		table.insert(List, {
			kind = "assistant_turn",
			id = Text,
			isDone = TurnState.isDone,
			turnState = TurnState,
			turnKey = Text,
			startSequenceId = Value2.startSequenceId,
			endSequenceId = Value2.endSequenceId,
			isOptimisticallyCancelled = if FFlagBuildAdUpsellModule and NoIsDone then true else nil,
			optimisticLocalTools = if NoIsDone1 then p5.optimisticLocalTools else nil,
			universeId = p5.universeId,
			sessionId = SessionId,
			turnFeedbackIds = buildTurnFeedbackIds(Value2, p5)
		})
		
		if IncludesPublishPlaceToolResult and TurnState.isDone then
			Count1 = #List
		end
		if NoIsDone1 and (not FFlagBuildExperienceGameListLiveHeader or Value2.isPast ~= true) then
			Count = #List
			ActiveTurnState = TurnState
			StartSequenceId = Value2.startSequenceId
			SequenceIds = Value2.sequenceIds
		end
	end
	local HasOpenTurn = false
	local TurnState = nil
	local StartSequenceId2 = nil
	local SequenceIds1 = nil
	local IsLastEmittedAtSecondsAbove: boolean = ParseChatItemsResult2 ~= nil and (ParseChatItemsResult2.lastEmittedAtSeconds ~= nil and (p5.nowUnixSeconds or os.time()) - ParseChatItemsResult2.lastEmittedAtSeconds > 600)
	
	if ParseChatItemsResult2 ~= nil and not IsLastEmittedAtSecondsAbove and (p5.optimisticCancelledStartSequenceId == nil or ParseChatItemsResult2.startSequenceId ~= p5.optimisticCancelledStartSequenceId) then
		TurnState = ParseChatItemsResult2.turnState
		StartSequenceId2 = ParseChatItemsResult2.startSequenceId
		SequenceIds1 = ParseChatItemsResult2.sequenceIds
	end
	if FFlagBuildExperienceOpenTurnResumeModule then
		HasOpenTurn = Count ~= nil or TurnState ~= nil
	end
	if Count1 ~= nil then
		List[Count1].isLatestPublishTurn = true
	end
	local IsAwaitingUserMessageEcho = false
	local PendingUserMessage = p5.pendingUserMessage
	local PendingUserImages = p5.pendingUserImages or {}
	local PendingUserResourceAttachments = p5.pendingUserResourceAttachments or {}
	
	if PendingUserMessage ~= nil and PendingUserMessage ~= "" or (#PendingUserImages > 0 or #PendingUserResourceAttachments > 0) then
		local PendingUserMessageAfterSequenceId = p5.pendingUserMessageAfterSequenceId or -1
		local Flag = false
		
		for _, Value3 in ParseChatItemsResult do
			if Value3.kind == "user_message" then
				local SequenceId = Value3.sequenceId
				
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
	local LiveAssistantMessage = p5.liveAssistantMessage
	local Item = List[#List]
	local IsAssistantTurn: boolean = Item ~= nil and Item.kind == "assistant_turn"
	
	if IsAssistantTurn then
		local StartSequenceId3 = Item.startSequenceId
		IsAssistantTurn = StartSequenceId3 == nil or (p5.pendingUserMessageAfterSequenceId or -1) < StartSequenceId3
	end
	if LiveAssistantMessage ~= nil and not IsAssistantTurn then
		local LiveName = if SessionId == nil then nil else `{SessionId}:live`
		table.insert(List, {
			kind = "assistant_turn",
			isDone = false,
			id = LiveName,
			turnKey = LiveName,
			loading = LiveAssistantMessage.setupErrorText == nil or nil,
			setupErrorText = LiveAssistantMessage.setupErrorText,
			universeId = p5.universeId,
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
		hasOpenTurn = HasOpenTurn,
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