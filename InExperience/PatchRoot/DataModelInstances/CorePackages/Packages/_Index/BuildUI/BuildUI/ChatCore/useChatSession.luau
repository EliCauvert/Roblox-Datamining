local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatTypesModule = require(script.Parent.chatTypes)
local CreateAssistantTurnModule = require(script.Parent.createAssistantTurn)
local DataModelPathModule = require(script.Parent.DataModelPath)
local PastedTextAttachmentModule = require(script.Parent.pastedTextAttachment)
local PickedImageAttachmentModule = require(script.Parent.pickedImageAttachment)
local PickedTextFileAttachmentModule = require(script.Parent.pickedTextFileAttachment)
local CancelledTurnResumeModule = require(script.Parent.cancelledTurnResume)
local ChatConstantsModule = require(script.Parent.chatConstants)
local GetActiveAnswerFormModule = require(script.Parent.getActiveAnswerForm)
local HasPendingLocalToolResponseModule = require(script.Parent.hasPendingLocalToolResponse)
local ParseSessionStreamModule = require(script.Parent.parseSessionStream)
local SessionPromptMessageFilterModule = require(script.Parent.sessionPromptMessageFilter)
local UseChatComposerModule = require(script.Parent.useChatComposer)
local UseChatOpenTelemetryModule = require(script.Parent.useChatOpenTelemetry)
local UseChatScrollModule = require(script.Parent.useChatScroll)
local ChatStringKeys = ChatHostModule.ChatStringKeys
local IconName = FoundationModule.Enums.IconName
local Signal = SignalsModule.createSignal({
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {}
})
local Signal1 = SignalsModule.createSignal({
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {}
})
local Signal2 = SignalsModule.createSignal(nil)
local Signal3 = SignalsModule.createSignal({})
local Signal4 = SignalsModule.createSignal(nil)
local Signal5 = SignalsModule.createSignal({ session = nil, sessionId = nil, events = {} })

local function _(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local _ = function(p1, Session, CasSessionId): boolean
	return p1 ~= nil and p1.session == Session and (CasSessionId == nil or CasSessionId == "" or (p1.sessionId == CasSessionId or p1.sessionId == nil and p1.session.getCasSessionId() == CasSessionId))
end

local _ = function(Current)
	local CasSessionId = Current.getCasSessionId()
	
	if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
		return CasSessionId
	else
		local UniverseId = Current.universeId
		local PlaceId = Current.placeId
		
		return if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
	end
end

local _ = function(p1)
	-- upvalues: ChatStringKeys (copy)
	return if p1 == "ModerationRejected" then ChatStringKeys.CHAT_IMAGE_MOD_REJECTED elseif p1 == "NotSupported" then ChatStringKeys.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED elseif p1 == "TooLarge" then ChatStringKeys.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT elseif p1 == "UploadFailed" or p1 == "ModerationTimedOut" then ChatStringKeys.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY else ChatStringKeys.CHAT_ATTACHMENTS_LOAD_FAILED
end

local _ = function(p1): boolean
	return p1.type ~= "resource" or p1.loadStatus == nil
end

local _ = function(p1): boolean
	return p1.uploadStatus ~= "uploading" and (p1.uploadStatus ~= "failed" and (typeof(p1.uri) == "string" and p1.uri ~= ""))
end

local function hasSendableResourceAttachments(ComposerResourceAttachments): boolean
	-- upvalues: PastedTextAttachmentModule (copy), PickedTextFileAttachmentModule (copy)
	for _, composerResourceAttachment in ComposerResourceAttachments do
		if (composerResourceAttachment.type ~= "resource" or composerResourceAttachment.loadStatus == nil) and (PastedTextAttachmentModule.getPastedText(composerResourceAttachment) ~= nil or PickedTextFileAttachmentModule.getFileName(composerResourceAttachment) ~= nil) then
			return true
		end
	end
	return false
end

local function buildPromptPayload(Text, MergeResourceAttachmentsResult, Current)
	local List = {}
	
	if Current ~= nil then
		for _, value in Current do
			if value.uploadStatus ~= "uploading" and (value.uploadStatus ~= "failed" and (typeof(value.uri) == "string" and value.uri ~= "")) then
				table.insert(List, value)
			end
		end
	end
	local List1 = {}
	
	for _, value1 in MergeResourceAttachmentsResult do
		if value1.type ~= "resource" or value1.loadStatus == nil then
			table.insert(List1, value1)
		end
	end
	if #List1 == 0 and #List == 0 then
		return Text
	end
	local List2 = {}
	
	if Text ~= "" then
		table.insert(List2, { type = "text", text = Text })
	end
	for _, value2 in List do
		table.insert(List2, { type = "image", uri = value2.uri })
	end
	for _, value3 in List1 do
		if value3.type == "resource_link" then
			table.insert(List2, {
				type = value3.type,
				uri = value3.uri,
				name = value3.name,
				mimeType = value3.mimeType
			})
		else
			table.insert(List2, {
				type = value3.type,
				resource = {
					blob = nil,
					uri = value3.resource.uri,
					text = value3.resource.text,
					mimeType = value3.resource.mimeType
				}
			})
		end
	end
	return List2
end

local function translate(CHATATTACHMENTMAXFILES)
	-- upvalues: ChatHostModule (copy)
	return ChatHostModule.Translator:FormatByKey(CHATATTACHMENTMAXFILES)
end

return function(p1)
	-- upvalues: ChatHostModule (copy), ReactModule (copy), Signal5 (copy), SignalsModule (copy), SignalsReactModule (copy), UseChatOpenTelemetryModule (copy), Signal (copy), Signal1 (copy), Signal2 (copy), SessionPromptMessageFilterModule (copy), ParseSessionStreamModule (copy), HasPendingLocalToolResponseModule (copy), UseChatComposerModule (copy), Signal4 (copy), PickedImageAttachmentModule (copy), translate (copy), ChatStringKeys (copy), PickedTextFileAttachmentModule (copy), PastedTextAttachmentModule (copy), IconName (copy), hasSendableResourceAttachments (copy), Signal3 (copy), ChatTypesModule (copy), UseChatScrollModule (copy), ReactUtilsModule (copy), CreateAssistantTurnModule (copy), CancelledTurnResumeModule (copy), DataModelPathModule (copy), buildPromptPayload (copy), CASDataHydrationModule (copy), ChatConstantsModule (copy), GetActiveAnswerFormModule (copy)
	local UseChatHostResult = ChatHostModule.useChatHost()
	local Store = UseChatHostResult.store
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(function()
		return nil
	end)
	local UniverseId = p1.universeId
	local PlaceId = p1.placeId
	local SessionId = p1.sessionId
	
	if (SessionId == nil or SessionId == "") and (UseStateResult ~= nil and UseStateResult.universeId == UniverseId and UseStateResult.placeId == PlaceId) then
		SessionId = UseStateResult.sessionId
	end
	local NoHydrateHistoryWhen = p1.hydrateHistoryWhen == nil or p1.hydrateHistoryWhen
	local NoSendMessageWhen = p1.sendMessageWhen == nil or p1.sendMessageWhen
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UniverseId (copy), SessionId (ref), UseStateResult1 (copy), Store (copy), PlaceId (copy)
		return if UniverseId == nil and (SessionId == nil or SessionId == "") then UseStateResult1 else Store.getSessionForProject(UniverseId, PlaceId, SessionId)
	end, {
		UniverseId,
		PlaceId,
		SessionId,
		Store,
		UseStateResult1
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref)
		if UseMemoResult ~= nil and SessionId ~= nil and SessionId ~= "" then
			UseMemoResult.setCasSessionId(SessionId)
			
			return
		end
	end, { UseMemoResult, SessionId })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), Signal5 (upval), SignalsModule (upval)
		return if UseMemoResult == nil then Signal5 else SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			return {
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				events = UseMemoResult.getMergedHistory(p2)
			}
		end)
	end, { UseMemoResult })))
	local CasSessionId = if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()
	local UseChatOpenTelemetryModuleResult = UseChatOpenTelemetryModule({
		chatOpenId = p1.chatOpenId,
		universeId = UniverseId,
		placeId = PlaceId,
		sessionId = CasSessionId or SessionId,
		manageLifecycle = p1.manageChatOpenTelemetry
	})
	local Events = if UseSignalStateResult.session == UseMemoResult and UseSignalStateResult.sessionId == CasSessionId then UseSignalStateResult.events else {}
	local IsNotSessionIdMatch: boolean = SessionId ~= nil and SessionId ~= "" or UniverseId ~= nil and UniverseId ~= 0
	local Inverted: boolean = NoHydrateHistoryWhen and (UseMemoResult ~= nil and (IsNotSessionIdMatch and not (UseMemoResult.hasLoadedHistory() and #Events > 0)))
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (copy), NoHydrateHistoryWhen (copy), Inverted (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = Inverted
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult3.session == UseMemoResult and (UseStateResult3.sessionId == SessionId and UseStateResult3.universeId == UniverseId) and UseStateResult3.hydrateHistoryWhen == NoHydrateHistoryWhen
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult3.isLoading else not Inverted
	local NoNoIsLoading: boolean = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef({
		universeId = p1.universeId,
		placeId = p1.placeId,
		sessionId = p1.sessionId
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_4 (copy)
		UseStateResult2_4(nil)
	end, { UseMemoResult, SessionId })
	local SessionId1 = SessionId
	local NoSessionId: boolean = UseStateResult5 ~= nil and UseStateResult5.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (UseStateResult5.sessionId == SessionId1 or UseStateResult5.sessionId == nil and UseStateResult5.session.getCasSessionId() == SessionId1))
	local UseStateResult7 = if NoSessionId then UseStateResult5 else nil
	local UseStateResult8, UseStateResult2_6 = ReactModule.useState(function()
		return nil
	end)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(0)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseStateResult2_6 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseRefResult2.current = Current
		UseRefResult3.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		UseStateResult2_6(Current)
	end, { UseStateResult2_6 })
	local Current = UseRefResult3.current
	local SessionId2 = SessionId
	local NoSessionId1: boolean = Current ~= nil and Current.session == UseMemoResult and (SessionId2 == nil or SessionId2 == "" or (Current.sessionId == SessionId2 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId2))
	local UseStateResult9 = if NoSessionId1 then UseStateResult8 else nil
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal else UseStateResult9.getOptimisticLocalTools)
	local UseSignalStateResult11 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal1 else UseStateResult9.getLocalToolActions)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal2 else UseStateResult9.getSetupErrorKey)
	local FormatByKeyResult = if UseSignalStateResult2 == nil then nil else ChatHostModule.Translator:FormatByKey(UseSignalStateResult2)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult9 (copy), UseStateResult6 (copy), FormatByKeyResult (copy)
		return if UseStateResult9 == nil and not UseStateResult6 then nil else { setupErrorText = FormatByKeyResult }
	end, { UseStateResult9, UseStateResult6, FormatByKeyResult })
	local UseStateResult10, UseStateResult2_7 = ReactModule.useState(function()
		return {}
	end)
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult4 (copy), SessionPromptMessageFilterModule (upval), ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (copy), PlaceId (copy), UseSignalStateResult1 (copy), UseStateResult10 (copy), UseMemoResult1 (copy), UseStateResult7 (copy)
		local ShouldOptimisticallyDisplay = UseStateResult4 ~= nil and (SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult4.text) or (if UseStateResult4.images == nil then UseStateResult4.resourceAttachments ~= nil and #UseStateResult4.resourceAttachments > 0 else #UseStateResult4.images > 0 or UseStateResult4.resourceAttachments ~= nil and #UseStateResult4.resourceAttachments > 0))
		
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult1,
			pendingUserMessage = if ShouldOptimisticallyDisplay and UseStateResult4 ~= nil then UseStateResult4.text else nil,
			pendingUserImages = if ShouldOptimisticallyDisplay and UseStateResult4 ~= nil then UseStateResult4.images else nil,
			pendingUserResourceAttachments = if ShouldOptimisticallyDisplay and UseStateResult4 ~= nil then UseStateResult4.resourceAttachments else nil,
			pendingUserMessageAfterSequenceId = if UseStateResult4 == nil then nil else UseStateResult4.afterSequenceId,
			sentImagesByUri = UseStateResult10,
			liveAssistantMessage = UseMemoResult1,
			optimisticCancelledStartSequenceId = if UseStateResult7 == nil then nil else UseStateResult7.startSequenceId
		})
	end, {
		Events, UseMemoResult, SessionId, UniverseId, PlaceId, UseSignalStateResult1,
		UseStateResult4, UseStateResult10, UseMemoResult1, UseStateResult7
	})
	local Messages = UseMemoResult2.messages
	local HasNextHistoryPageToken: boolean = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local NoUseMemoResult = UseMemoResult == nil or (not IsNotSessionIdMatch or UseMemoResult.hasLoadedHistory())
	local NoHasNextHistoryPageToken: boolean = NoIsLoading and (NoUseMemoResult and (UseMemoResult == nil or (#Messages > 0 or not HasNextHistoryPageToken))) and not HasNextHistoryPageToken
	local Message = Messages[#Messages]
	local HasUseStateResult = UseStateResult9 ~= nil or (UseStateResult6 or (UseMemoResult2.hasOpenTurn or Message ~= nil and (Message.kind == "assistant_turn" and not Message.isDone)))
	local HasPendingLocalToolResponseModule1 = HasUseStateResult and HasPendingLocalToolResponseModule(UseSignalStateResult1)
	local ActiveTurnState = UseMemoResult2.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult9 (copy), ActiveTurnState (copy)
		if UseStateResult9 ~= nil and ActiveTurnState ~= nil then
			UseStateResult9.syncFromTurnState(ActiveTurnState)
			
			return
		end
	end, { UseStateResult9, ActiveTurnState })
	local Text: string = `{tostring(p1.universeId)}:{tostring(p1.placeId)}`
	local UseChatComposerModuleResult = UseChatComposerModule({
		draftKey = CasSessionId,
		draftStorage = UseChatHostResult.draftStorage,
		projectKey = Text,
		autoFocusComposer = p1.autoFocusComposer,
		focusComposerWhen = p1.focusComposerWhen
	})
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(if UseMemoResult == nil or UseMemoResult.getModels == nil then Signal4 else UseMemoResult.getModels)
	local UseStateResult11, UseStateResult2_8 = ReactModule.useState(function(): string
		return "default"
	end)
	local Advanced: string = if UseStateResult11 == "advanced" then "advanced" else "default"
	local UseRefResult8 = ReactModule.useRef(false)
	local Default = ReactModule.useRef("default")
	Default.current = Advanced
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult8 (copy), UseSignalStateResult3 (copy), UseStateResult2_8 (copy)
		if UseRefResult8.current or UseSignalStateResult3 == nil then return end
		if UseSignalStateResult3.current == "default" then
			UseStateResult2_8("default")
			
			return
		end
		if UseSignalStateResult3.current == "advanced" then
			UseStateResult2_8("advanced")
		end
	end, { UseSignalStateResult3 })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult8 (copy), Default (copy), UseStateResult2_8 (copy)
		UseRefResult8.current = true
		Default.current = Current
		UseStateResult2_8(Current)
	end, {})
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult3 (copy), Advanced (copy), HasUseStateResult (copy), UseResult1 (copy)
		local Options = {}
		
		for _, value in {
			{ id = "default", model = "Default" },
			{ id = "advanced", model = "Advanced" }
		} do
			local config = {
				id = value.id,
				model = value.model,
				isAvailable = UseSignalStateResult3 == nil
			}
			
			if UseSignalStateResult3 ~= nil then
				for _, value1 in UseSignalStateResult3.available do
					if value1.id == value.id then
						config.isAvailable = true
						config.rateMultiplier = value1.rateMultiplier
					end
				end
			end
			table.insert(Options, config)
		end
		return {
			options = Options,
			selectedId = Advanced,
			isDisabled = HasUseStateResult,
			onSelect = UseResult1
		}
	end, {
		UseSignalStateResult3,
		Advanced,
		HasUseStateResult,
		UseResult1
	})
	local UseStateResult12, UseStateResult2_9 = ReactModule.useState(function()
		return {}
	end)
	local UseRefResult9 = ReactModule.useRef({})
	local UseRefResult10 = ReactModule.useRef({})
	local UseRefResult11 = ReactModule.useRef({})
	local UseRefResult12 = ReactModule.useRef(true)
	local UseRefResult13 = ReactModule.useRef(Text)
	local UseResult2 = ReactModule.useCallback(function(List)
		-- upvalues: UseRefResult10 (copy)
		local t = {}
		
		for i, value in List do
			if value.id ~= nil then
				t[value.id] = true
			end
		end
		for i, value1 in UseRefResult10.current do
			local Entry = t[i]
			
			if not Entry then
				UseRefResult10.current[i] = nil
				Entry = value1.cancel == nil
			end
			if not Entry then
				value1.cancel()
			end
		end
	end, {})
	local UseResult3 = ReactModule.useCallback(function(Current)
		-- upvalues: UseResult2 (copy), UseRefResult9 (copy), UseStateResult2_9 (copy)
		UseResult2(Current)
		UseRefResult9.current = Current
		UseStateResult2_9(Current)
	end, { UseResult2 })
	local UseResult4 = ReactModule.useCallback(function(Id, Callback)
		-- upvalues: UseRefResult12 (copy), UseRefResult9 (copy), UseStateResult2_9 (copy)
		if not UseRefResult12.current then return end
		local Current = UseRefResult9.current
		
		for i, value in Current do
			if value.id == Id then
				local Copy = table.clone(Current)
				Copy[i] = Callback(value)
				UseRefResult9.current = Copy
				UseStateResult2_9(Copy)
				break
			end
		end
	end, {})
	local UseResult5 = ReactModule.useCallback(function(p2, Source)
		-- upvalues: UseRefResult10 (copy), UseResult4 (copy), PickedImageAttachmentModule (upval)
		local CurrentEntry = { cancel = nil, source = Source }
		UseRefResult10.current[p2] = CurrentEntry
		local StartUploadResult: () -> () = Source.startUpload({
			onPreview = function(p3, p4)
				-- upvalues: UseRefResult10 (upval), p2 (copy), CurrentEntry (copy), UseResult4 (upval), PickedImageAttachmentModule (upval)
				if UseRefResult10.current[p2] == CurrentEntry then
					UseResult4(p2, function(p5)
						-- upvalues: PickedImageAttachmentModule (upval), p3 (copy), p4 (copy)
						return PickedImageAttachmentModule.withPreview(p5, p3, p4)
					end)
					
					return
				end
			end,
			onApproved = function(p3)
				-- upvalues: UseRefResult10 (upval), p2 (copy), CurrentEntry (copy), UseResult4 (upval), PickedImageAttachmentModule (upval)
				if UseRefResult10.current[p2] == CurrentEntry then
					UseRefResult10.current[p2] = nil
					UseResult4(p2, function(p4)
						-- upvalues: PickedImageAttachmentModule (upval), p3 (copy)
						return PickedImageAttachmentModule.approve(p4, p3)
					end)
					
					return
				end
			end,
			onFailed = function(p3)
				-- upvalues: UseRefResult10 (upval), p2 (copy), CurrentEntry (copy), UseResult4 (upval), PickedImageAttachmentModule (upval)
				if UseRefResult10.current[p2] == CurrentEntry then
					CurrentEntry.cancel = nil
					UseResult4(p2, function(p4)
						-- upvalues: PickedImageAttachmentModule (upval), p3 (copy)
						return PickedImageAttachmentModule.fail(p4, p3)
					end)
					
					return
				end
			end
		})
		
		if UseRefResult10.current[p2] == CurrentEntry then
			CurrentEntry.cancel = StartUploadResult
			
			return
		end
		if StartUploadResult ~= nil then
			StartUploadResult()
		end
	end, { UseResult4 })
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult9 (copy), UseChatComposerModuleResult (copy), translate (upval), ChatStringKeys (upval), PickedImageAttachmentModule (upval), UseResult3 (copy), UseResult5 (copy)
		if #p2 == 0 then return end
		local Current = UseRefResult9.current
		local Largest = math.max(0, 5 - #Current)
		
		if Largest == 0 then
			UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENT_MAX_IMAGES))
			
			return
		end
		local Copy = table.clone(Current)
		local List = {}
		
		for i = 1, math.min(Largest, #p2) do
			local Source = p2[i]
			local Loading, Loading2 = PickedImageAttachmentModule.createLoading(Source.previewContent, Source.aspectRatio)
			table.insert(Copy, Loading)
			table.insert(List, { id = Loading2, source = Source })
		end
		UseChatComposerModuleResult.setComposerErrorText(nil)
		UseResult3(Copy)
		
		for _, value in List do
			UseResult5(value.id, value.source)
		end
	end, {
		UseChatComposerModuleResult.setComposerErrorText,
		UseResult3,
		UseResult5
	})
	local UseResult7 = ReactModule.useCallback(function(Index: number)
		-- upvalues: UseRefResult9 (copy), UseResult3 (copy)
		local Current = UseRefResult9.current
		
		if Index >= 1 and #Current >= Index then
			local Copy = table.clone(Current)
			table.remove(Copy, Index)
			UseResult3(Copy)
			
			return
		end
	end, { UseResult3 })
	local UseResult8 = ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult9 (copy), PickedImageAttachmentModule (upval), UseRefResult10 (copy), UseResult4 (copy), UseResult5 (copy)
		local CurrentEntry = UseRefResult9.current[p3]
		
		if CurrentEntry == nil or CurrentEntry.id == nil or not PickedImageAttachmentModule.canRetry(CurrentEntry) then return end
		local CurrentEntry1 = UseRefResult10.current[CurrentEntry.id]
		
		if CurrentEntry1 ~= nil then
			UseResult4(CurrentEntry.id, PickedImageAttachmentModule.retry)
			UseResult5(CurrentEntry.id, CurrentEntry1.source)
			
			return
		end
	end, { UseResult4, UseResult5 })
	local UseResult9 = ReactModule.useCallback(function(p3)
		-- upvalues: UseChatComposerModuleResult (copy), translate (upval), ChatStringKeys (upval), PickedTextFileAttachmentModule (upval), UseRefResult12 (copy), UseRefResult11 (copy)
		if #p3 == 0 then return end
		local Current = UseChatComposerModuleResult.composerResourceAttachmentsRef.current
		local Largest = math.max(0, 10 - #Current)
		
		if Largest == 0 then
			UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENT_MAX_FILES))
			
			return
		end
		local Copy = table.clone(Current)
		local List = {}
		
		for i = 1, math.min(Largest, #p3) do
			local Source = p3[i]
			local Loading = PickedTextFileAttachmentModule.createLoading(Source.fileName)
			table.insert(Copy, Loading)
			table.insert(List, { uri = Loading.resource.uri, source = Source })
		end
		UseChatComposerModuleResult.setComposerResourceAttachments(Copy)
		
		for _, value in List do
			task.spawn(function()
				-- upvalues: value (copy), UseRefResult12 (upval), UseRefResult11 (upval), UseChatComposerModuleResult (upval), PickedTextFileAttachmentModule (upval)
				local Success, Result = pcall(value.source.readAsync)
				
				if not UseRefResult12.current or UseRefResult11.current[value.uri] then return end
				local Current = UseChatComposerModuleResult.composerResourceAttachmentsRef.current
				
				for i, value1 in Current do
					if value1.type == "resource" and value1.resource.uri == value.uri then
						local Copy = table.clone(Current)
						
						if Success and Result ~= nil and Result.status == "Success" then
							Copy[i] = PickedTextFileAttachmentModule.settleSuccess(value1, Result.text, Result.mimeType)
						else
							Copy[i] = PickedTextFileAttachmentModule.settleError(value1, if Success and Result ~= nil and Result.status ~= "Success" then Result.status else "LoadFailed")
						end
						UseChatComposerModuleResult.setComposerResourceAttachments(Copy)
						break
					end
				end
			end)
		end
	end, {
		UseChatComposerModuleResult.composerResourceAttachmentsRef,
		UseChatComposerModuleResult.setComposerErrorText,
		UseChatComposerModuleResult.setComposerResourceAttachments
	})
	local UseResult10 = ReactModule.useCallback(function(p4)
		-- upvalues: UseChatComposerModuleResult (copy), translate (upval), ChatStringKeys (upval), PastedTextAttachmentModule (upval)
		if p4 == "" then return end
		if #UseChatComposerModuleResult.composerResourceAttachmentsRef.current >= 10 then
			UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENT_MAX_FILES))
			
			return
		else
			UseChatComposerModuleResult.addComposerResourceAttachment(PastedTextAttachmentModule.create(p4))
		end
	end, {
		UseChatComposerModuleResult.composerResourceAttachmentsRef,
		UseChatComposerModuleResult.setComposerErrorText,
		UseChatComposerModuleResult.addComposerResourceAttachment
	})
	local UseResult11 = ReactModule.useCallback(function(p4)
		-- upvalues: UseChatComposerModuleResult (copy), UseRefResult11 (copy)
		local CurrentEntry = UseChatComposerModuleResult.composerResourceAttachmentsRef.current[p4]
		
		if CurrentEntry ~= nil and CurrentEntry.type == "resource" then
			UseRefResult11.current[CurrentEntry.resource.uri] = true
		end
		UseChatComposerModuleResult.removeComposerResourceAttachmentAtIndex(p4)
	end, {
		UseChatComposerModuleResult.composerResourceAttachmentsRef,
		UseChatComposerModuleResult.removeComposerResourceAttachmentAtIndex
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult13 (copy), Text (copy), UseResult3 (copy), UseStateResult2_7 (copy), UseRefResult8 (copy), UseStateResult2_8 (copy)
		if UseRefResult13.current ~= Text then
			UseResult3({})
			UseStateResult2_7({})
			UseRefResult8.current = false
			UseStateResult2_8("default")
		end
		UseRefResult13.current = Text
	end, { Text, UseResult3 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult12 (copy), UseRefResult10 (copy)
		UseRefResult12.current = true
		
		return function()
			-- upvalues: UseRefResult12 (upval), UseRefResult10 (upval)
			UseRefResult12.current = false
			
			for i, value in UseRefResult10.current do
				UseRefResult10.current[i] = nil
				
				if value.cancel ~= nil then
					value.cancel()
				end
			end
		end
	end, {})
	local AttachmentHost = UseChatHostResult.attachmentHost
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: AttachmentHost (copy), IconName (upval), ChatStringKeys (upval), ChatHostModule (upval), UseRefResult9 (copy), UseChatComposerModuleResult (copy), translate (upval), UseRefResult12 (copy), UseResult6 (copy), UseResult9 (copy)
		if AttachmentHost == nil then
			return {}
		end
		local List = {}
		
		if AttachmentHost.pickPhotos ~= nil then
			local PickPhotos = AttachmentHost.pickPhotos
			table.insert(List, {
				id = "photos",
				icon = IconName.Image,
				text = ChatHostModule.Translator:FormatByKey(ChatStringKeys.CHAT_ATTACHMENT_MENU_PHOTOS),
				onActivated = function()
					-- upvalues: UseRefResult9 (upval), UseChatComposerModuleResult (upval), translate (upval), ChatStringKeys (upval), PickPhotos (copy), UseRefResult12 (upval), UseResult6 (upval)
					local Largest = math.max(0, 5 - #UseRefResult9.current)
					
					if Largest == 0 then
						UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENT_MAX_IMAGES))
						
						return
					else
						task.spawn(function()
							-- upvalues: PickPhotos (upval), Largest (copy), UseRefResult12 (upval), UseChatComposerModuleResult (upval), translate (upval), ChatStringKeys (upval), UseResult6 (upval)
							local Success, Result = pcall(PickPhotos, Largest)
							
							if not UseRefResult12.current then return end
							if not Success then
								UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENTS_LOAD_FAILED))
								
								return
							end
							if Result ~= nil and #Result > 0 then
								UseResult6(Result)
							end
						end)
					end
				end
			})
		end
		if AttachmentHost.pickTextFiles ~= nil then
			local PickTextFiles = AttachmentHost.pickTextFiles
			table.insert(List, {
				id = "files",
				icon = IconName.Document,
				text = ChatHostModule.Translator:FormatByKey(ChatStringKeys.CHAT_ATTACHMENT_MENU_FILES),
				onActivated = function()
					-- upvalues: UseChatComposerModuleResult (upval), translate (upval), ChatStringKeys (upval), PickTextFiles (copy), UseRefResult12 (upval), UseResult9 (upval)
					local Largest = math.max(0, 10 - #UseChatComposerModuleResult.composerResourceAttachmentsRef.current)
					
					if Largest == 0 then
						UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENT_MAX_FILES))
						
						return
					else
						task.spawn(function()
							-- upvalues: PickTextFiles (upval), Largest (copy), UseRefResult12 (upval), UseChatComposerModuleResult (upval), translate (upval), ChatStringKeys (upval), UseResult9 (upval)
							local Success, Result = pcall(PickTextFiles, Largest)
							
							if not UseRefResult12.current then return end
							if not Success then
								UseChatComposerModuleResult.setComposerErrorText(translate(ChatStringKeys.CHAT_ATTACHMENTS_LOAD_FAILED))
								
								return
							end
							if Result ~= nil and #Result > 0 then
								UseResult9(Result)
							end
						end)
					end
				end
			})
		end
		if AttachmentHost.customMenuItems ~= nil then
			for _, customMenuItem in AttachmentHost.customMenuItems do
				table.insert(List, customMenuItem)
			end
		end
		return List
	end, {
		AttachmentHost,
		UseResult6,
		UseResult9,
		UseChatComposerModuleResult.composerResourceAttachmentsRef,
		UseChatComposerModuleResult.setComposerErrorText
	})
	local Flag = false
	local FormatByKeyResult1 = nil
	
	for _, value in UseStateResult12 do
		if value.uploadStatus == "uploading" then
			Flag = true
		elseif value.uploadStatus == "failed" then
			Flag = true
			
			if FormatByKeyResult1 == nil then
				local LoadError = value.loadError or "UploadFailed"
				FormatByKeyResult1 = ChatHostModule.Translator:FormatByKey(if LoadError == "ModerationRejected" then ChatStringKeys.CHAT_IMAGE_MOD_REJECTED elseif LoadError == "NotSupported" then ChatStringKeys.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED elseif LoadError == "TooLarge" then ChatStringKeys.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT elseif LoadError == "UploadFailed" or LoadError == "ModerationTimedOut" then ChatStringKeys.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY else ChatStringKeys.CHAT_ATTACHMENTS_LOAD_FAILED)
			end
		end
	end
	for _, composerResourceAttachment in UseChatComposerModuleResult.composerResourceAttachments do
		if composerResourceAttachment.type == "resource" then
			if composerResourceAttachment.loadStatus == "Loading" then
				Flag = true
			elseif composerResourceAttachment.loadStatus == "Error" then
				Flag = true
				
				if FormatByKeyResult1 == nil then
					local LoadError = composerResourceAttachment.loadError or "LoadFailed"
					FormatByKeyResult1 = ChatHostModule.Translator:FormatByKey(if LoadError == "ModerationRejected" then ChatStringKeys.CHAT_IMAGE_MOD_REJECTED elseif LoadError == "NotSupported" then ChatStringKeys.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED elseif LoadError == "TooLarge" then ChatStringKeys.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT elseif LoadError == "UploadFailed" or LoadError == "ModerationTimedOut" then ChatStringKeys.CHAT_IMAGE_UPLOAD_FAILED_CLICK_RETRY else ChatStringKeys.CHAT_ATTACHMENTS_LOAD_FAILED)
				end
			end
		end
	end
	local NoFlag = #UseStateResult12 > 0 and not Flag or hasSendableResourceAttachments(UseChatComposerModuleResult.composerResourceAttachments)
	local SelectionSource = UseChatHostResult.selectionSource
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(if SelectionSource == nil then Signal3 else SelectionSource.getSelection)
	local UseMemoResult5 = ReactModule.useMemo(function(): string
		-- upvalues: UseSignalStateResult4 (copy), ChatTypesModule (upval)
		if #UseSignalStateResult4 == 0 then
			return ""
		end
		local List = {}
		
		for i = 1, math.min(#UseSignalStateResult4, 10) do
			table.insert(List, ChatTypesModule.getResourceAttachmentUri(UseSignalStateResult4[i]))
		end
		return table.concat(List, "\0")
	end, { UseSignalStateResult4 })
	local UseStateResult13, UseStateResult2_10 = ReactModule.useState(function()
		return { signature = "", uris = {} }
	end)
	local UseResult12 = ReactModule.useCallback(function(p4)
		-- upvalues: UseStateResult2_10 (copy), UseMemoResult5 (copy)
		UseStateResult2_10(function(p5)
			-- upvalues: UseMemoResult5 (upval), p4 (copy)
			local Copy = if p5.signature == UseMemoResult5 then table.clone(p5.uris) else {}
			Copy[p4] = true
			
			return { signature = UseMemoResult5, uris = Copy }
		end)
	end, { UseMemoResult5 })
	local UseMemoResult6 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult4 (copy), UseStateResult13 (copy), UseMemoResult5 (copy), UseChatComposerModuleResult (copy), ChatTypesModule (upval)
		if #UseSignalStateResult4 == 0 then
			return {}
		end
		local Uris = if UseStateResult13.signature == UseMemoResult5 then UseStateResult13.uris else nil
		local t = {}
		
		for _, composerResourceAttachment in UseChatComposerModuleResult.composerResourceAttachments do
			t[ChatTypesModule.getResourceAttachmentUri(composerResourceAttachment)] = true
		end
		local List = {}
		local t1 = {}
		
		for i = 1, math.min(#UseSignalStateResult4, 10) do
			local UseSignalStateResultEntry = UseSignalStateResult4[i]
			local ResourceAttachmentUri = ChatTypesModule.getResourceAttachmentUri(UseSignalStateResultEntry)
			
			if ResourceAttachmentUri ~= "" and not t1[ResourceAttachmentUri] and not t[ResourceAttachmentUri] and (Uris == nil or not Uris[ResourceAttachmentUri]) then
				t1[ResourceAttachmentUri] = true
				table.insert(List, UseSignalStateResultEntry)
			end
		end
		return List
	end, {
		UseSignalStateResult4,
		UseStateResult13,
		UseMemoResult5,
		UseChatComposerModuleResult.composerResourceAttachments
	})
	local UseRefResult14 = ReactModule.useRef(UseMemoResult6)
	UseRefResult14.current = UseMemoResult6
	local OnFocusInstance = if SelectionSource == nil then nil else SelectionSource.onFocusInstance
	local UseChatScrollModuleResult = UseChatScrollModule(p1.preserveScrollBottomOnResize)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseResult13 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
		local function v212()
			-- upvalues: Callback (copy)
			return Callback ~= nil and Callback()
		end
		
		UseChatScrollModuleResult.captureDistanceFromBottom()
		
		if UseMemoResult ~= nil then
			UseMemoResult.requestOlderHistoryWhile(v212, function()
				-- upvalues: UseChatScrollModuleResult (upval)
				return UseChatScrollModuleResult.isNearTopRef.current
			end)
			
			return
		end
	end, { UseMemoResult, UseChatScrollModuleResult })
	local UseResult14 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult13 (copy)
		task.delay(0.1, function()
			-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult13 (upval)
			if Callback() or UseMemoResult == nil or UseMemoResult.getNextHistoryPageToken() == nil then return end
			if UseChatScrollModuleResult.isNearTopRef.current then
				UseResult13(Callback)
				
				return
			end
		end)
	end, { UseResult13, UseChatScrollModuleResult, UseMemoResult })
	local UseResult15 = ReactModule.useCallback(function(p4)
		-- upvalues: UseMemoResult (copy), UseResult14 (copy)
		if UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil then
			UseResult14(p4)
			
			return
		end
	end, { UseResult14, UseMemoResult })
	local UseRefResult15 = ReactModule.useRef(UseResult15)
	UseRefResult15.current = UseResult15
	ReactModule.useEffect(function()
		-- upvalues: UseChatScrollModuleResult (copy), UseResult13 (copy)
		UseChatScrollModuleResult.setOnScrolledToTop(function()
			-- upvalues: UseResult13 (upval)
			UseResult13(nil)
		end)
		
		return function()
			-- upvalues: UseChatScrollModuleResult (upval)
			UseChatScrollModuleResult.setOnScrolledToTop(nil)
		end
	end, {
		UseChatScrollModuleResult.setOnScrolledToTop,
		UseResult13
	})
	local UseResult16 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult15 (copy)
		if UseMemoResult == nil then return end
		local CasSessionId = UseMemoResult.getCasSessionId()
		
		if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
			CasSessionId = SessionId
		end
		if CasSessionId ~= nil and CasSessionId ~= "" then
			task.spawn(function()
				-- upvalues: UseMemoResult (upval), UseRefResult15 (upval)
				if UseMemoResult.refreshSession(function(): boolean
					return false
				end, true) then
					UseRefResult15.current(function(): boolean
						return false
					end)
				end
			end)
			
			return
		end
	end, { UseMemoResult, SessionId })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), SessionId (ref), UniverseId (copy), UseStateResult2_2 (copy), UseRefResult15 (copy), Store (copy), UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), PlaceId (copy), p1 (copy)
		if not NoHydrateHistoryWhen or UseMemoResult == nil then
			UseStateResult2_2({
				isLoading = false,
				session = UseMemoResult,
				sessionId = SessionId,
				universeId = UniverseId,
				hydrateHistoryWhen = NoHydrateHistoryWhen
			})
			
			return
		end
		local Flag = false
		
		local function _(IsLoading)
			-- upvalues: Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval)
			if not Flag then
				UseStateResult2_2({
					session = UseMemoResult,
					sessionId = SessionId,
					universeId = UniverseId,
					hydrateHistoryWhen = NoHydrateHistoryWhen,
					isLoading = IsLoading
				})
				
				return
			end
		end
		
		local Inverted = not (UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0)
		
		if not Flag then
			UseStateResult2_2({
				session = UseMemoResult,
				sessionId = SessionId,
				universeId = UniverseId,
				hydrateHistoryWhen = NoHydrateHistoryWhen,
				isLoading = Inverted
			})
		end
		local CasSessionId = SessionId
		
		local function isHydrateCancelled(): boolean
			-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval)
			return if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId
		end
		
		local function hydrateKnownSession(SessionId1)
			-- upvalues: UseMemoResult (upval), Flag (ref), CasSessionId (copy), UseRefResult15 (upval), isHydrateCancelled (copy), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval)
			UseMemoResult.setCasSessionId(SessionId1)
			
			if UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0 then
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult15.current(isHydrateCancelled)
				end
				if not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				end
				return
			else
				if UseMemoResult.refreshSession(isHydrateCancelled, true) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult15.current(isHydrateCancelled)
				end
				if not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				end
			end
		end
		
		task.spawn(function()
			-- upvalues: SessionId (upval), hydrateKnownSession (copy), UniverseId (upval), UseMemoResult (upval), Flag (ref), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval), Store (upval), CasSessionId (copy), UseRefResult2 (upval), UseRefResult (upval), UseStateResult2 (upval), PlaceId (upval), p1 (upval)
			if SessionId ~= nil and SessionId ~= "" then
				hydrateKnownSession(SessionId)
				
				return
			end
			if UniverseId ~= nil and UniverseId ~= 0 and (not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0) then
				local SessionFindByUniverseResult = Store.sessionFindByUniverse({ sort = "desc", universeId = UniverseId })
				while SessionFindByUniverseResult.state(false).status == "pending" and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) do
					task.wait()
				end
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and SessionFindByUniverseResult.state(false).status == "succeeded" then
					local Result = SessionFindByUniverseResult.state(false).result
					local Sessions = if Result == nil then nil else Result.sessions
					local Session = if typeof(Sessions) == "table" then Sessions[1] else nil
					local SessionId1 = if typeof(Session) == "table" then Session.sessionId else nil
					
					if typeof(SessionId1) == "string" and SessionId1 ~= "" then
						local CasSessionId1 = UseMemoResult.getCasSessionId()
						
						if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and UseRefResult2.current == nil and not UseRefResult.current and (CasSessionId1 == nil or CasSessionId1 == SessionId1) then
							UseStateResult2({
								universeId = UniverseId,
								placeId = PlaceId,
								sessionId = SessionId1
							})
							
							if p1.onSessionDiscovered ~= nil then
								p1.onSessionDiscovered(SessionId1)
							end
							return
						elseif not Flag then
							UseStateResult2_2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
							
							return
						else
							return
						end
					else
						UseMemoResult.markHistoryLoaded()
						
						if not Flag then
							UseStateResult2_2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
							
							return
						end
						return
					end
				elseif not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				else
					return
				end
			elseif not Flag then
				UseStateResult2_2({
					isLoading = false,
					session = UseMemoResult,
					sessionId = SessionId,
					universeId = UniverseId,
					hydrateHistoryWhen = NoHydrateHistoryWhen
				})
				
				return
			else
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, {
		UseMemoResult, SessionId, UniverseId, PlaceId, Store, NoHydrateHistoryWhen,
		p1.onSessionDiscovered
	})
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseChatScrollModuleResult (copy)
		if NoHydrateHistoryWhen then
			UseChatScrollModuleResult.lockToBottom()
			
			return
		end
	end, {
		NoHydrateHistoryWhen,
		UseMemoResult,
		SessionId,
		UseChatScrollModuleResult
	})
	local UseResult17 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult4 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), UseChatComposerModuleResult (copy), CreateAssistantTurnModule (upval), translate (upval)
		return function(p4, p5)
			-- upvalues: UseRefResult4 (upval), Current (copy), UseRefResult3 (upval), UseMemoResult (upval), SessionId (upval), UseRefResult2 (upval), UseChatComposerModuleResult (upval), CreateAssistantTurnModule (upval), translate (upval)
			if UseRefResult4.current == Current then
				local Current1 = UseRefResult3.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					local HasNextEntry = false
					local Current2 = UseRefResult2.current
					
					if Current2 ~= nil then
						HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
					end
					if p4 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and not HasNextEntry then
						UseChatComposerModuleResult.setComposerText(p4)
					end
					UseChatComposerModuleResult.setComposerErrorText(translate((CreateAssistantTurnModule.getToolResultFailureErrorKey(p5))))
					
					return
				end
			end
		end
	end, {
		UseMemoResult,
		SessionId,
		UseChatComposerModuleResult.setComposerText,
		UseChatComposerModuleResult.setComposerErrorText,
		translate
	})
	local UseResult18 = ReactModule.useCallback(function(Current, p4, p5, p6, p7, p8)
		-- upvalues: UseRefResult4 (copy), UseResult (copy), UseRefResult6 (copy), UseRefResult5 (copy), UseStateResult2_3 (copy), p1 (copy), UseChatComposerModuleResult (copy), UseRefResult9 (copy), UseResult3 (copy), CreateAssistantTurnModule (upval), translate (upval), UseChatScrollModuleResult (copy)
		if UseRefResult4.current ~= Current then return end
		UseResult(nil, nil)
		UseRefResult6.current = nil
		UseRefResult5.current = nil
		UseStateResult2_3(nil)
		
		if p4 == nil then
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			local CasSessionId = p8.getCasSessionId()
			
			if CasSessionId ~= nil and CasSessionId ~= "" then
				task.spawn(function()
					-- upvalues: p8 (copy), UseRefResult4 (upval), Current (copy)
					p8.refreshSession(function(): boolean
						-- upvalues: UseRefResult4 (upval), Current (upval)
						return UseRefResult4.current ~= Current
					end)
				end)
			end
			return
		else
			if p1.onPromptFailure ~= nil then
				p1.onPromptFailure(p4.errorCode, p4.outOfCreditsReason)
			end
			if p6 ~= nil and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
				UseChatComposerModuleResult.setComposerResourceAttachments(p6)
			end
			if p7 ~= nil and #p7 > 0 and #UseRefResult9.current == 0 then
				UseResult3(p7)
			end
			if p5 ~= nil then
				if UseChatComposerModuleResult.composerTextRef.current == "" then
					UseChatComposerModuleResult.setComposerText(p5)
				end
				UseChatComposerModuleResult.setComposerErrorText(translate((CreateAssistantTurnModule.getPromptFailureErrorKey(p4))))
			end
			task.spawn(function()
				-- upvalues: p8 (copy), UseRefResult4 (upval), Current (copy)
				p8.refreshSession(function(): boolean
					-- upvalues: UseRefResult4 (upval), Current (upval)
					return UseRefResult4.current ~= Current
				end)
			end)
		end
	end, {
		p1.onPromptFailure,
		UseChatComposerModuleResult.setComposerResourceAttachments,
		UseChatComposerModuleResult.setComposerText,
		UseChatComposerModuleResult.setComposerErrorText, UseResult3, translate,
		UseChatScrollModuleResult, UseResult, UseStateResult2_3
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult4 (copy), UseRefResult5 (copy), CreateAssistantTurnModule (upval), UseChatHostResult (copy), UseResult18 (copy), UseResult17 (copy), UseResult (copy), UseChatScrollModuleResult (copy), UseStateResult7 (copy), CancelledTurnResumeModule (upval), UseMemoResult2 (copy), UseStateResult2_4 (copy), UseStateResult9 (copy), Store (copy)
		if UseRefResult2.current ~= nil then
			local Current = UseRefResult3.current
			local SessionId1 = SessionId
			
			if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then return end
		end
		if UseMemoResult == nil then return end
		local CasSessionId = UseMemoResult.getCasSessionId()
		local Text = nil
		
		if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
			Text = CasSessionId
		else
			local UniverseId = UseMemoResult.universeId
			local PlaceId = UseMemoResult.placeId
			Text = if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
		end
		if Text == nil then return end
		local function attachResumedTurn(ActiveTurnHandle, Current: number)
			-- upvalues: UseRefResult4 (upval), UseRefResult5 (upval), CreateAssistantTurnModule (upval), UseChatHostResult (upval), UseMemoResult (upval), UseResult18 (upval), UseResult17 (upval), UseResult (upval), UseChatScrollModuleResult (upval)
			UseRefResult4.current += 1
			local Current1 = UseRefResult4.current
			UseRefResult5.current = Current
			local ResumedAssistantTurn = CreateAssistantTurnModule.createResumedAssistantTurn(UseChatHostResult, UseMemoResult, ActiveTurnHandle, {
				onTerminal = function(p4)
					-- upvalues: UseResult18 (upval), Current1 (copy), UseMemoResult (upval)
					UseResult18(Current1, p4, nil, nil, nil, UseMemoResult)
				end,
				onToolResultFailure = UseResult17(Current1)
			}, if Current == nil then nil else Current - 1)
			UseResult(ResumedAssistantTurn, UseMemoResult)
			ResumedAssistantTurn.start()
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
		end
		
		local UseStateResult = UseStateResult7
		
		if UseStateResult ~= nil and CancelledTurnResumeModule.isCancelConfirmed(UseStateResult, UseMemoResult2) then
			UseStateResult2_4(nil)
			UseStateResult = nil
		end
		local NoIsDone: boolean = UseMemoResult2.activeTurnState ~= nil and (UseMemoResult2.activeTurnItemIndex ~= nil and not UseMemoResult2.activeTurnState.isDone)
		local NoIsDone1: boolean = not NoIsDone and (UseMemoResult2.openTurnState ~= nil and not UseMemoResult2.openTurnState.isDone)
		
		if NoIsDone or NoIsDone1 then
			local ActiveTurnState = if NoIsDone then UseMemoResult2.activeTurnState else UseMemoResult2.openTurnState
			local ActiveTurnStartSequenceId = if NoIsDone then UseMemoResult2.activeTurnStartSequenceId else UseMemoResult2.openTurnStartSequenceId
			local ActiveTurnSequenceIds = if NoIsDone then UseMemoResult2.activeTurnSequenceIds else UseMemoResult2.openTurnSequenceIds
			
			if UseStateResult ~= nil then
				local StartSequenceId = UseStateResult.startSequenceId
				local BaselineSequenceId = UseStateResult.baselineSequenceId
				
				if if StartSequenceId == nil then if BaselineSequenceId == nil or ActiveTurnStartSequenceId == nil then ActiveTurnStartSequenceId == nil else ActiveTurnStartSequenceId <= BaselineSequenceId else ActiveTurnStartSequenceId == StartSequenceId then return end
				UseStateResult2_4(nil)
			end
			if UseRefResult5.current == ActiveTurnStartSequenceId and UseStateResult9 ~= nil then return end
			local ResumeTurnFromHistoryResult = Store.resumeTurnFromHistory(Text, ActiveTurnState, ActiveTurnSequenceIds)
			
			if ResumeTurnFromHistoryResult ~= nil then
				attachResumedTurn(ResumeTurnFromHistoryResult, ActiveTurnStartSequenceId)
			end
			return
		else
			UseRefResult5.current = nil
			
			if UseStateResult ~= nil then return end
			local ActiveTurnHandle = Store.getActiveTurnHandle(Text)
			local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
			
			if ActiveTurnHandle ~= nil and StateResult ~= nil and not StateResult.isDone then
				attachResumedTurn(ActiveTurnHandle, nil)
			end
		end
	end, {
		UseChatHostResult, UseMemoResult2, UseMemoResult, SessionId, Store,
		UseStateResult9, UseResult18, UseChatScrollModuleResult, UseResult,
		UseStateResult7, UseResult17
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), UseStateResult1 (copy), UseStateResult2_1 (copy), UseRefResult (copy), UseRefResult4 (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult8 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult5 (copy), UseRefResult6 (copy), UseResult (copy)
		local Current = UseRefResult1.current
		
		if Current.universeId ~= p1.universeId or (Current.placeId ~= p1.placeId or Current.sessionId ~= p1.sessionId) then
			local function _(p4, p5): boolean
				return p4 ~= nil and (p4 ~= "" and p4 ~= p5)
			end
			
			local UniverseId = Current.universeId
			local UniverseId1 = p1.universeId
			local IsNotUniverseIdMatch: boolean = UniverseId ~= nil and (UniverseId ~= "" and UniverseId ~= UniverseId1)
			
			if not IsNotUniverseIdMatch then
				local PlaceId = Current.placeId
				local PlaceId1 = p1.placeId
				IsNotUniverseIdMatch = PlaceId ~= nil and (PlaceId ~= "" and PlaceId ~= PlaceId1)
				
				if not IsNotUniverseIdMatch then
					local SessionId1 = Current.sessionId
					local SessionId2 = p1.sessionId
					IsNotUniverseIdMatch = SessionId1 ~= nil and (SessionId1 ~= "" and SessionId1 ~= SessionId2)
				end
			end
			UseRefResult1.current = {
				universeId = p1.universeId,
				placeId = p1.placeId,
				sessionId = p1.sessionId
			}
			
			if UseStateResult1 ~= nil then
				UseStateResult2_1(nil)
			end
			if IsNotUniverseIdMatch and UseRefResult.current then
				UseRefResult4.current += 1
				UseRefResult.current = false
				UseStateResult2_5(false)
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
			end
		end
		if UseStateResult8 ~= nil then
			local Current1 = UseRefResult3.current
			local SessionId3 = SessionId
			
			if Current1 == nil or Current1.session ~= UseMemoResult or SessionId3 ~= nil and SessionId3 ~= "" and (Current1.sessionId ~= SessionId3 and (Current1.sessionId ~= nil or Current1.session.getCasSessionId() ~= SessionId3)) then
				UseRefResult4.current += 1
				UseRefResult5.current = nil
				UseStateResult8.detach()
				
				if UseRefResult6.current ~= nil then
					UseRefResult6.current = nil
					UseRefResult6.current()
				end
				UseResult(nil, nil)
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
				
				return
			end
		end
	end, {
		p1.universeId, p1.placeId, p1.sessionId, UseStateResult1, UseMemoResult,
		SessionId, UseStateResult8, UseResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult6 (copy)
		return function()
			-- upvalues: UseRefResult4 (upval), UseRefResult (upval), UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult6 (upval)
			UseRefResult4.current += 1
			UseRefResult.current = false
			local Current = UseRefResult2.current
			
			if Current ~= nil then
				UseRefResult2.current = nil
				UseRefResult3.current = nil
				Current.detach()
			end
			if UseRefResult6.current ~= nil then
				UseRefResult6.current = nil
				UseRefResult6.current()
			end
		end
	end, {})
	local UseResult19 = ReactModule.useCallback(function(p4, Text, p5, p6, p7, p8, Current, AfterSequenceId, Callback, p9, Model)
		-- upvalues: UseStateResult2_7 (copy), UseStateResult2_3 (copy), CreateAssistantTurnModule (upval), UseChatHostResult (copy), UseResult18 (copy), UseResult17 (copy), UseRefResult7 (copy), UseChatComposerModuleResult (copy), SessionId (ref), UseRefResult6 (copy), UseResult (copy), UseChatScrollModuleResult (copy)
		local Flag = false
		
		local function _(p10)
			-- upvalues: Flag (ref), p9 (copy)
			if Flag or p9 == nil then return end
			Flag = true
			
			if p10 == "terminal" then
				if p9.onTerminal ~= nil then
					p9.onTerminal()
					
					return
				end
			elseif p9.onDetach ~= nil then
				p9.onDetach()
				
				return
			else
				if p9.onTerminal ~= nil then
					p9.onTerminal()
				end
			end
		end
		
		if #p8 > 0 then
			UseStateResult2_7(function(Tbl)
				-- upvalues: p8 (copy)
				local v1 = nil
				
				for _, value in p8 do
					if value.uri ~= nil and (value.previewContent ~= nil or value.capture ~= nil) then
						if v1 == nil then
							v1 = table.clone(Tbl)
						end
						v1[value.uri] = value
					end
				end
				return v1 or Tbl
			end)
		end
		UseStateResult2_3({
			text = Text,
			images = if #p8 > 0 then p8 else nil,
			resourceAttachments = if #p6 > 0 then p6 else nil,
			pinnedResourceAttachments = if #p7 > 0 then p7 else nil,
			afterSequenceId = AfterSequenceId
		})
		local LiveAssistantTurn = CreateAssistantTurnModule.createLiveAssistantTurn(UseChatHostResult, p4, p5, {
			onTerminal = function(p10)
				-- upvalues: UseResult18 (upval), Current (copy), Text (copy), p7 (copy), p8 (copy), p4 (copy), Flag (ref), p9 (copy)
				UseResult18(Current, p10, Text, p7, p8, p4)
				
				if not Flag then
					if p9 == nil then return end
					Flag = true
					
					if p9.onTerminal ~= nil then
						p9.onTerminal()
					end
				end
			end,
			onToolResultFailure = UseResult17(Current),
			onReceived = function(_)
				-- upvalues: UseRefResult7 (upval), Current (copy), UseChatComposerModuleResult (upval), Text (copy), p4 (copy), SessionId (upval)
				UseRefResult7.current = Current
				UseChatComposerModuleResult.clearSentDraft(Text, p4.getCasSessionId() or SessionId)
			end,
			onAccepted = if Callback == nil then nil else function()
				-- upvalues: UseChatComposerModuleResult (upval), Text (copy), p4 (copy), SessionId (upval), Callback (copy)
				UseChatComposerModuleResult.clearSentDraft(Text, p4.getCasSessionId() or SessionId)
				Callback(p4.getCasSessionId())
			end
		}, if p9 == nil then if Model == nil then nil else { model = Model } else {
			model = if p9.sendConfiguration == nil then Model else nil,
			sendConfiguration = p9.sendConfiguration,
			expectedSessionId = p9.expectedSessionId,
			isCancelled = p9.isCancelled
		})
		UseRefResult6.current = if p9 == nil then nil else function()
			-- upvalues: Flag (ref), p9 (copy)
			if not Flag then
				if p9 == nil then return end
				Flag = true
				
				if p9.onDetach ~= nil then
					p9.onDetach()
					
					return
				end
				if p9.onTerminal ~= nil then
					p9.onTerminal()
				end
			end
		end
		UseResult(LiveAssistantTurn, p4)
		UseChatScrollModuleResult.scrollToBottomAfterSend()
		LiveAssistantTurn.start()
	end, {
		UseChatHostResult, SessionId, UseResult18, UseResult17,
		UseChatComposerModuleResult.clearSentDraft, UseResult,
		UseChatScrollModuleResult
	})
	local UseMemoResult7 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult11 (copy), UseChatComposerModuleResult (copy)
		local OnAnswerSelectedByToolCallId = {}
		
		for i, value in UseSignalStateResult11.onAnswerSelectedByToolCallId do
			OnAnswerSelectedByToolCallId[i] = function(p10, p11, p12)
				-- upvalues: UseChatComposerModuleResult (upval), value (copy)
				UseChatComposerModuleResult.setComposerErrorText(nil)
				value(p10, p11, p12)
			end
		end
		local OnAnswerConfirmedByToolCallId = {}
		
		for i1, value1 in UseSignalStateResult11.onAnswerConfirmedByToolCallId do
			OnAnswerConfirmedByToolCallId[i1] = function()
				-- upvalues: UseChatComposerModuleResult (upval), value1 (copy)
				UseChatComposerModuleResult.setComposerErrorText(nil)
				value1()
			end
		end
		local OnAnswerBackByToolCallId = nil
		
		if UseSignalStateResult11.onAnswerBackByToolCallId ~= nil then
			local t = {}
			
			for i2, value2 in UseSignalStateResult11.onAnswerBackByToolCallId do
				t[i2] = function()
					-- upvalues: UseChatComposerModuleResult (upval), value2 (copy)
					UseChatComposerModuleResult.setComposerErrorText(nil)
					value2()
				end
			end
			OnAnswerBackByToolCallId = t
		end
		return {
			onAnswerSelectedByToolCallId = OnAnswerSelectedByToolCallId,
			onAnswerConfirmedByToolCallId = OnAnswerConfirmedByToolCallId,
			onAnswerBackByToolCallId = OnAnswerBackByToolCallId,
			onPlanAcceptedByToolCallId = UseSignalStateResult11.onPlanAcceptedByToolCallId
		}
	end, {
		UseSignalStateResult11,
		UseChatComposerModuleResult.setComposerErrorText
	})
	
	return {
		session = UseMemoResult,
		currentSessionId = CasSessionId,
		chatOpenId = UseChatOpenTelemetryModuleResult,
		messages = Messages,
		localToolActions = UseMemoResult7,
		answerForm = ReactModule.useMemo(function()
			-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult1 (copy), UseMemoResult7 (copy)
			return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult1, UseMemoResult7)
		end, { ActiveTurnState, UseSignalStateResult1, UseMemoResult7 }),
		submitAnswerText = ReactModule.useCallback(function(p10, p11, p12)
			-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseChatComposerModuleResult (copy)
			local Current = UseRefResult2.current
			
			if Current ~= nil then
				local Current1 = UseRefResult3.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					UseChatComposerModuleResult.setComposerErrorText(nil)
					
					return Current.trySubmitAnswerText(p10, p11, p12)
				end
			end
			return false
		end, {
			UseMemoResult,
			SessionId,
			UseChatComposerModuleResult.setComposerErrorText
		}),
		composerText = UseChatComposerModuleResult.composerText,
		composerErrorText = UseChatComposerModuleResult.composerErrorText or FormatByKeyResult1,
		setComposerText = UseChatComposerModuleResult.setComposerText,
		setPrefilledComposerText = UseChatComposerModuleResult.setPrefilledComposerText,
		composerResourceAttachments = UseChatComposerModuleResult.composerResourceAttachments,
		ambientResourceAttachments = UseMemoResult6,
		dismissAmbientResourceAttachmentByUri = UseResult12,
		focusResourceAttachmentByUri = OnFocusInstance,
		findComposerResourceAttachmentIndexByUri = UseChatComposerModuleResult.findComposerResourceAttachmentIndexByUri,
		addComposerResourceAttachment = UseChatComposerModuleResult.addComposerResourceAttachment,
		addComposerPickedTextFiles = UseResult9,
		addComposerPastedText = UseResult10,
		removeComposerResourceAttachmentAtIndex = UseResult11,
		clearComposerResourceAttachments = UseChatComposerModuleResult.clearComposerResourceAttachments,
		composerImages = UseStateResult12,
		setComposerImages = UseResult3,
		addComposerPickedImages = UseResult6,
		removeComposerImageAtIndex = UseResult7,
		retryComposerImage = UseResult8,
		hasSendableAttachments = NoFlag,
		attachmentMenuItems = UseMemoResult4,
		modelPicker = UseMemoResult3,
		selectedModelTier = Advanced,
		setSelectedModelTier = UseResult1,
		isComposerSendBlocked = UseStateResult6 or (Flag or UseChatComposerModuleResult.composerErrorText ~= nil and not UseChatComposerModuleResult.isRetryableComposerError),
		isAssistantResponding = HasUseStateResult,
		canStopAssistantResponse = UseStateResult9 ~= nil or UseStateResult6,
		canSendWhileResponding = HasPendingLocalToolResponseModule1,
		sendMessage = ReactModule.useCallback(function(p10): boolean
			-- upvalues: NoSendMessageWhen (copy), UseStateResult6 (copy), UseChatComposerModuleResult (copy), UseRefResult9 (copy), DataModelPathModule (upval), UseRefResult14 (copy), hasSendableResourceAttachments (upval), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), HasUseStateResult (copy), UseChatScrollModuleResult (copy), UseChatHostResult (copy), UseRefResult4 (copy), UseMemoResult2 (copy), UseStateResult2_4 (copy), UseResult3 (copy), buildPromptPayload (upval), UseRefResult8 (copy), Default (copy), UseResult19 (copy), UseChatOpenTelemetryModuleResult (copy), CASDataHydrationModule (upval), UniverseId (copy), UseRefResult (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), PlaceId (copy), ChatStringKeys (upval), ChatHostModule (upval), ChatConstantsModule (upval), translate (upval), p1 (copy), UseStateResult2_1 (copy)
			if not NoSendMessageWhen or UseStateResult6 then
				return false
			end
			local Replaced = string.gsub(UseChatComposerModuleResult.composerTextRef.current, "^%s*(.-)%s*$", "%1")
			local Current = UseChatComposerModuleResult.composerResourceAttachmentsRef.current
			local Current1 = UseRefResult9.current
			
			for _, value in Current1 do
				if value.uploadStatus == "uploading" or value.uploadStatus == "failed" then
					return false
				end
			end
			for _, value1 in Current do
				if value1.type == "resource" and value1.loadStatus ~= nil then
					return false
				end
			end
			local MergeResourceAttachmentsResult = DataModelPathModule.mergeResourceAttachments(Current, UseRefResult14.current)
			local v1 = #Current1 > 0
			local HasSendableResourceAttachments = hasSendableResourceAttachments(Current)
			
			if Replaced == "" and not v1 and not HasSendableResourceAttachments then
				UseChatComposerModuleResult.setComposerText("")
				
				return false
			end
			local Current2 = UseRefResult3.current
			local SessionId1 = SessionId
			local NoSessionId: boolean = Current2 ~= nil and Current2.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current2.sessionId == SessionId1 or Current2.sessionId == nil and Current2.session.getCasSessionId() == SessionId1))
			local Current3 = if NoSessionId then UseRefResult2.current else nil
			
			if HasUseStateResult then
				if #Current > 0 or v1 then
					return false
				end
				if Current3 == nil or not Current3.trySubmitComposerText(Replaced) then
					return false
				end
				UseChatComposerModuleResult.setComposerText("")
				
				if UseChatComposerModuleResult.textBoxRef.current ~= nil then
					UseChatComposerModuleResult.textBoxRef.current.releaseFocus()
				end
				UseChatScrollModuleResult.scrollToBottomAfterSend()
				
				return true
			else
				if UseMemoResult == nil and UseChatHostResult.prepareSend == nil then
					return false
				end
				UseChatScrollModuleResult.captureStickToBottomForSend()
				UseRefResult4.current += 1
				local Current4 = UseRefResult4.current
				local LatestSequenceId = UseMemoResult2.latestSequenceId
				UseStateResult2_4(nil)
				UseChatComposerModuleResult.flushDraft(Replaced)
				UseChatComposerModuleResult.updateComposerTextWithoutPersist("")
				UseChatComposerModuleResult.setComposerResourceAttachments({})
				UseResult3({})
				
				if UseChatComposerModuleResult.textBoxRef.current ~= nil then
					UseChatComposerModuleResult.textBoxRef.current.releaseFocus()
				end
				local PromptPayload = buildPromptPayload(Replaced, MergeResourceAttachmentsResult, Current1)
				local Advanced = if UseRefResult8.current then if Default.current == "advanced" then "advanced" else "default" else nil
				
				if UseChatHostResult.prepareSend == nil then
					UseResult19(UseMemoResult, Replaced, PromptPayload, MergeResourceAttachmentsResult, Current, Current1, Current4, LatestSequenceId, p10, nil, Advanced)
					
					return true
				else
					local PrepareSend = UseChatHostResult.prepareSend
					local ClockTime = os.clock()
					local UseChatOpenTelemetryModuleResult1 = UseChatOpenTelemetryModuleResult or CASDataHydrationModule.chatOpenTelemetry.getChatOpenIdForUniverse(UniverseId)
					UseRefResult.current = true
					UseStateResult2_5(true)
					UseStateResult2_3({
						text = Replaced,
						images = if #Current1 > 0 then Current1 else nil,
						resourceAttachments = if #MergeResourceAttachmentsResult > 0 then MergeResourceAttachmentsResult else nil,
						pinnedResourceAttachments = if #Current > 0 then Current else nil,
						afterSequenceId = LatestSequenceId
					})
					task.spawn(function()
						-- upvalues: PrepareSend (copy), UseMemoResult (upval), UniverseId (upval), PlaceId (upval), SessionId (upval), Replaced (copy), PromptPayload (copy), UseRefResult4 (upval), Current4 (copy), UseRefResult (upval), UseStateResult2_5 (upval), UseStateResult2_3 (upval), UseChatComposerModuleResult (upval), Replaced (copy), Current (copy), UseRefResult9 (upval), Current1 (copy), UseResult3 (upval), ChatStringKeys (upval), ChatHostModule (upval), ClockTime (copy), UseChatHostResult (upval), UseChatOpenTelemetryModuleResult1 (copy), ChatConstantsModule (upval), translate (upval), p1 (upval), UseStateResult2_1 (upval), UseResult19 (upval), MergeResourceAttachmentsResult (copy), LatestSequenceId (copy), p10 (copy), Advanced (copy)
						local Success, Result, Result3 = pcall(PrepareSend, {
							session = UseMemoResult,
							universeId = UniverseId,
							placeId = PlaceId,
							sessionId = SessionId,
							text = Replaced,
							prompt = PromptPayload
						})
						
						if UseRefResult4.current == Current4 then
							if Success and Result ~= nil then
								UseRefResult.current = false
								UseStateResult2_5(false)
								
								if UseMemoResult == nil then
									UseStateResult2_1(Result.session)
								end
								UseResult19(Result.session, Replaced, PromptPayload, MergeResourceAttachmentsResult, Current, Current1, Current4, LatestSequenceId, p10, Result, Advanced)
								
								return
							else
								UseRefResult.current = false
								UseStateResult2_5(false)
								UseStateResult2_3(nil)
								
								if UseChatComposerModuleResult.composerTextRef.current == "" then
									UseChatComposerModuleResult.setComposerText(Replaced)
								end
								if #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 and #Current > 0 then
									UseChatComposerModuleResult.setComposerResourceAttachments(Current)
								end
								if #UseRefResult9.current == 0 and #Current1 > 0 then
									UseResult3(Current1)
								end
								local ErrorKey = if Success and Result3 ~= nil and Result3.errorKey ~= nil then Result3.errorKey else ChatStringKeys.CHAT_DEFAULT_FAILURE
								local Observer = ChatHostModule.chatTelemetry.getObserver()
								local Largest = math.max(0, (math.round((os.clock() - ClockTime) * 1000)))
								local config = {
									application = UseChatHostResult.application,
									universeId = UniverseId,
									placeId = PlaceId,
									sessionId = SessionId,
									chatOpenId = UseChatOpenTelemetryModuleResult1
								}
								local config1 = {
									isContentPolicy = false,
									errorCode = if Success and Result3 ~= nil then Result3.errorCode else nil,
									outOfCreditsReason = if Success and Result3 ~= nil then Result3.outOfCreditsReason else nil,
									setupStage = if Success and Result3 ~= nil then Result3.setupStage else nil,
									requestFailure = if Success and Result3 ~= nil then Result3.requestFailure else nil,
									errorCopyKey = ErrorKey
								}
								local config2 = {
									receivedResponse = "false",
									elapsedMs = tostring(Largest),
									stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= Largest)
								}
								
								if Observer.onPromptStart ~= nil then
									Observer.onPromptStart(config)
								end
								if Observer.onPromptFailed ~= nil then
									Observer.onPromptFailed(config, config1, config2)
								end
								if Success and Result3 ~= nil and Result3.retryable then
									UseChatComposerModuleResult.setRetryableComposerErrorText(translate(ErrorKey))
								else
									UseChatComposerModuleResult.setComposerErrorText(translate(ErrorKey))
								end
								if Success and Result3 ~= nil and p1.onPromptFailure ~= nil then
									p1.onPromptFailure(Result3.errorCode, Result3.outOfCreditsReason)
								end
								return
							end
						elseif Success and Result ~= nil then
							if Result.onDetach ~= nil then
								Result.onDetach()
								
								return
							end
							if Result.onTerminal ~= nil then
								Result.onTerminal()
							end
						end
					end)
					
					return true
				end
			end
		end, {
			NoSendMessageWhen, UseStateResult6, UseChatComposerModuleResult, UseResult3,
			UseMemoResult, SessionId, UniverseId, PlaceId, HasUseStateResult,
			UseChatHostResult.application, UseChatHostResult.prepareSend,
			UseChatOpenTelemetryModuleResult, UseChatScrollModuleResult,
			UseMemoResult2.latestSequenceId, UseResult19, translate, p1.onPromptFailure
		}),
		stopAssistantResponse = ReactModule.useCallback(function()
			-- upvalues: UseStateResult6 (copy), UseRefResult (copy), UseRefResult4 (copy), UseStateResult2_5 (copy), UseStateResult4 (copy), UseChatComposerModuleResult (copy), UseRefResult9 (copy), UseResult3 (copy), UseStateResult2_3 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), UseResult (copy), UseRefResult6 (copy), UseRefResult5 (copy), UseRefResult7 (copy), UseMemoResult2 (copy), UseStateResult2_4 (copy)
			if UseStateResult6 or UseRefResult.current then
				UseRefResult4.current += 1
				UseRefResult.current = false
				UseStateResult2_5(false)
				
				if UseStateResult4 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 and #UseRefResult9.current == 0 then
					UseChatComposerModuleResult.setComposerText(UseStateResult4.text)
					
					if UseStateResult4.pinnedResourceAttachments ~= nil then
						UseChatComposerModuleResult.setComposerResourceAttachments(UseStateResult4.pinnedResourceAttachments)
					end
					if UseStateResult4.images ~= nil and #UseStateResult4.images > 0 then
						UseResult3(UseStateResult4.images)
					end
				end
				UseStateResult2_3(nil)
				
				return
			else
				local Current = UseRefResult3.current
				local SessionId1 = SessionId
				local NoSessionId: boolean = Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1))
				local Current1 = if NoSessionId then UseRefResult2.current else nil
				
				if Current1 == nil then return end
				local Current11 = UseRefResult4.current
				UseRefResult4.current += 1
				
				if Current1.reportUserStop ~= nil then
					Current1.reportUserStop()
				end
				Current1.stop()
				UseResult(nil, nil)
				
				if UseRefResult6.current ~= nil then
					UseRefResult6.current = nil
					UseRefResult6.current()
				end
				UseRefResult5.current = nil
				
				if UseRefResult7.current ~= Current11 and UseStateResult4 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and UseMemoResult2.isAwaitingUserMessageEcho then
					UseChatComposerModuleResult.setComposerText(UseStateResult4.text)
					
					if UseStateResult4.pinnedResourceAttachments ~= nil and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
						UseChatComposerModuleResult.setComposerResourceAttachments(UseStateResult4.pinnedResourceAttachments)
					end
					if UseStateResult4.images ~= nil and #UseStateResult4.images > 0 and #UseRefResult9.current == 0 then
						UseResult3(UseStateResult4.images)
					end
				end
				UseStateResult2_3(nil)
				
				if UseMemoResult ~= nil then
					UseStateResult2_4({
						session = UseMemoResult,
						sessionId = UseMemoResult.getCasSessionId(),
						startSequenceId = UseMemoResult2.activeTurnStartSequenceId or UseMemoResult2.openTurnStartSequenceId,
						baselineSequenceId = UseMemoResult2.latestSequenceId
					})
				end
			end
		end, {
			UseStateResult6, UseStateResult4, UseChatComposerModuleResult, UseMemoResult,
			SessionId, UseMemoResult2.isAwaitingUserMessageEcho,
			UseMemoResult2.activeTurnStartSequenceId,
			UseMemoResult2.openTurnStartSequenceId, UseMemoResult2.latestSequenceId,
			UseResult
		}),
		refreshSession = UseResult16,
		setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
		anchorScrollToInstance = UseChatScrollModuleResult.anchorToInstance,
		textBoxRef = UseChatComposerModuleResult.textBoxRef,
		clockBinding = UseClockResult,
		hasPublishedTurn = UseMemoResult2.includesPublishTool,
		subagentTaskState = UseMemoResult2.subagentTaskState,
		isHistoryHydrationComplete = NoIsLoading,
		isHistoryLoading = NoNoIsLoading,
		isHistoryExhausted = NoHasNextHistoryPageToken,
		latestSequenceId = UseMemoResult2.latestSequenceId
	}
end