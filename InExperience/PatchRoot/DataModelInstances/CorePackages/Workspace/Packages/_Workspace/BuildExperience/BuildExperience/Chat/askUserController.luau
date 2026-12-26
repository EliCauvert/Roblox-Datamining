-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.4ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local SignalsModule = require(Parent.Signals)
local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)
local _ = require(script.Parent.localToolOverlay)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local StudioAskUserTool = CreatorAgentChatModule.StudioAskUserTool
local Debug = CreatorAgentChatModule.debug
local AwaitRequestStateFunction = ToolControllerUtilsModule.awaitRequestState
local GetToolCallOrderFunction = ToolControllerUtilsModule.getToolCallOrder

local function getSelectedOptionId(GgleOptionInSelection)
	if GgleOptionInSelection == nil then
		return nil
	end
	if GgleOptionInSelection.options == nil then
		return if GgleOptionInSelection.option == nil then nil else GgleOptionInSelection.option.id
	end
	local Ids = {}
	
	for _, Option in GgleOptionInSelection.options do
		table.insert(Ids, Option.id)
	end
	return Ids
end

local function makeAnswerStackPrompt(OptimisticAskUserTool, p1)
	-- upvalues: getSelectedOptionId (copy)
	return {
		question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex],
		selectedOptionId = getSelectedOptionId(p1),
		customResponseText = if p1 == nil then nil else p1.customResponseText,
		toolCallId = OptimisticAskUserTool.toolCallId,
		callOrder = OptimisticAskUserTool.callOrder,
		isLastQuestion = #OptimisticAskUserTool.questions <= OptimisticAskUserTool.currentIndex
	}
end

local function buildOptimisticAskUserTool(AnswerFlow, p1)
	-- upvalues: getSelectedOptionId (copy)
	local Selections = {}
	
	for i, Selection in AnswerFlow.selections do
		Selections[i] = {
			selectedOptionId = getSelectedOptionId(Selection),
			customResponseText = Selection.customResponseText
		}
	end
	return {
		toolCallId = AnswerFlow.toolCallId,
		callOrder = AnswerFlow.callOrder,
		currentIndex = AnswerFlow.currentIndex,
		isSubmitting = if p1 == nil then AnswerFlow.submitted else p1,
		selections = Selections,
		drafts = AnswerFlow.drafts
	}
end

local function toggleOptionInSelection(Selection, Option)
	local List = {}
	local Flag = false
	
	for _, Value in if Selection == nil or Selection.options == nil then {} else Selection.options do
		if Value.id == Option.id then
			Flag = true
		else
			table.insert(List, Value)
		end
	end
	if not Flag then
		table.insert(List, Option)
	end
	return { option = nil, customResponseText = nil, options = List }
end

local function createAnswerStackSync(p2, p3, GetSubmittedToolCallIds)
	-- upvalues: StudioAskUserTool (copy), Debug (copy), GetToolCallOrderFunction (copy), SignalsModule (copy)
	local SessionId = nil
	local v1 = nil
	local Enabled = false
	
	return function(p4): boolean
		-- upvalues: StudioAskUserTool (upval), GetSubmittedToolCallIds (copy), Enabled (ref), Debug (upval), SessionId (ref), v1 (ref), p2 (copy), p3 (copy), GetToolCallOrderFunction (upval), SignalsModule (upval)
		local QuestionsInTurnState, QuestionsInTurnState2, _, QuestionsInTurnState4, QuestionsInTurnState5 = StudioAskUserTool.findQuestionsInTurnState(p4, GetSubmittedToolCallIds())
		
		if QuestionsInTurnState == nil or QuestionsInTurnState2 == nil then
			if Enabled then
				Debug.log("info", "ask_user answer stack cleared", { turn = Debug.formatTurnState(p4) })
				Enabled = false
				SessionId = nil
				v1 = nil
				p2(nil)
				p3(nil)
			end
			return false
		else
			Enabled = true
			
			if p4.sessionId ~= SessionId or QuestionsInTurnState2 ~= v1 then
				SessionId = p4.sessionId
				v1 = QuestionsInTurnState2
				local Data = {
					currentIndex = 1,
					submitted = false,
					sessionId = p4.sessionId,
					toolCallId = QuestionsInTurnState2,
					callOrder = GetToolCallOrderFunction(p4, QuestionsInTurnState2),
					turnId = QuestionsInTurnState4,
					referenceId = QuestionsInTurnState5,
					questions = QuestionsInTurnState,
					selections = {}
				}
				local Drafts = {}
				
				for _, Question in Data.questions do
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					Drafts[Question.id] = { getText = Signal, setText = Signal2 }
				end
				Data.drafts = Drafts
				p3(Data)
				p2({
					customResponseText = nil,
					question = Data.questions[Data.currentIndex],
					selectedOptionId = nil,
					toolCallId = Data.toolCallId,
					callOrder = Data.callOrder,
					isLastQuestion = #Data.questions <= Data.currentIndex
				})
				Debug.log("info", "ask_user answer stack displayed", {
					toolCallId = QuestionsInTurnState2,
					turnId = QuestionsInTurnState4,
					referenceId = QuestionsInTurnState5,
					questions = Debug.formatStudioAskUserQuestions(QuestionsInTurnState),
					turn = Debug.formatTurnState(p4)
				})
			end
			return true
		end
	end
end

return function(p4, p5, p6, Callback)
	-- upvalues: buildOptimisticAskUserTool (copy), StudioAskUserTool (copy), Debug (copy), GetToolCallOrderFunction (copy), SignalsModule (copy), AwaitRequestStateFunction (copy), ChatConstantsModule (copy), toggleOptionInSelection (copy)
	local AnswerFlow = nil
	local OnAnswerSelectedImpl = nil
	local OnAnswerConfirmedImpl = nil
	local OnAnswerBackImpl = nil
	
	local function setAnswerFlow(Value)
		-- upvalues: AnswerFlow (ref)
		if Value == nil and AnswerFlow ~= nil then
			local Drafts = AnswerFlow.drafts
			
			if Drafts ~= nil then
				for _, Draft in Drafts do
					Draft.setText(nil)
				end
			end
		end
		AnswerFlow = Value
	end
	
	local function setCurrentAnswerStackPrompt(p7)
		-- upvalues: AnswerFlow (ref), p6 (copy), buildOptimisticAskUserTool (upval), OnAnswerSelectedImpl (ref), OnAnswerConfirmedImpl (ref), OnAnswerBackImpl (ref)
		local AnswerFlow1 = AnswerFlow
		
		if p7 == nil then
			if AnswerFlow1 ~= nil then
				p6.removeAskUserTool(AnswerFlow1.toolCallId)
				p6.removeAnswerAction(AnswerFlow1.toolCallId)
			end
		elseif AnswerFlow1 ~= nil then
			p6.setAskUserTool((buildOptimisticAskUserTool(AnswerFlow1)))
			p6.setAnswerAction(AnswerFlow1.toolCallId, OnAnswerSelectedImpl, OnAnswerConfirmedImpl, OnAnswerBackImpl)
		end
	end
	
	local function getSubmittedToolCallIds()
		-- upvalues: p5 (copy)
		return p5
	end
	
	local function resetFailedSubmission(p7) --[[ Line: 232 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p6 (copy), buildOptimisticAskUserTool (upval)
		p7.submitted = false
		p6.setAskUserTool((buildOptimisticAskUserTool(p7)))
		p6.clearSubmitted(p7.toolCallId)
	end
	
	local function recoverFailedSubmission(OptimisticAskUserTool, ErrorCode)
		-- upvalues: p6 (copy), buildOptimisticAskUserTool (upval), Callback (copy), resetFailedSubmission (copy)
		resetFailedSubmission(OptimisticAskUserTool)
		
		if Callback ~= nil then
			local Selection = OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex]
			local CustomResponseText = if Selection == nil then nil else Selection.customResponseText
			OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = nil
			p6.setAskUserTool((buildOptimisticAskUserTool(OptimisticAskUserTool)))
			Callback(CustomResponseText, ErrorCode)
		end
	end
	
	local SessionId = nil
	local ToolCallId = nil
	local Enabled = false
	
	local function v42(p7): boolean
		-- upvalues: StudioAskUserTool (upval), getSubmittedToolCallIds (copy), Enabled (ref), Debug (upval), SessionId (ref), ToolCallId (ref), setCurrentAnswerStackPrompt (copy), setAnswerFlow (copy), GetToolCallOrderFunction (upval), SignalsModule (upval)
		local QuestionsInTurnState, QuestionsInTurnState2, _, QuestionsInTurnState4, QuestionsInTurnState5 = StudioAskUserTool.findQuestionsInTurnState(p7, getSubmittedToolCallIds())
		
		if QuestionsInTurnState == nil or QuestionsInTurnState2 == nil then
			if Enabled then
				Debug.log("info", "ask_user answer stack cleared", { turn = Debug.formatTurnState(p7) })
				Enabled = false
				SessionId = nil
				ToolCallId = nil
				setCurrentAnswerStackPrompt(nil)
				setAnswerFlow(nil)
			end
			return false
		else
			Enabled = true
			
			if p7.sessionId ~= SessionId or QuestionsInTurnState2 ~= ToolCallId then
				SessionId = p7.sessionId
				ToolCallId = QuestionsInTurnState2
				local Data = {
					currentIndex = 1,
					submitted = false,
					sessionId = p7.sessionId,
					toolCallId = QuestionsInTurnState2,
					callOrder = GetToolCallOrderFunction(p7, QuestionsInTurnState2),
					turnId = QuestionsInTurnState4,
					referenceId = QuestionsInTurnState5,
					questions = QuestionsInTurnState,
					selections = {}
				}
				local Drafts = {}
				
				for _, Question in Data.questions do
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					Drafts[Question.id] = { getText = Signal, setText = Signal2 }
				end
				Data.drafts = Drafts
				setAnswerFlow(Data)
				setCurrentAnswerStackPrompt({
					customResponseText = nil,
					question = Data.questions[Data.currentIndex],
					selectedOptionId = nil,
					toolCallId = Data.toolCallId,
					callOrder = Data.callOrder,
					isLastQuestion = #Data.questions <= Data.currentIndex
				})
				Debug.log("info", "ask_user answer stack displayed", {
					toolCallId = QuestionsInTurnState2,
					turnId = QuestionsInTurnState4,
					referenceId = QuestionsInTurnState5,
					questions = Debug.formatStudioAskUserQuestions(QuestionsInTurnState),
					turn = Debug.formatTurnState(p7)
				})
			end
			return true
		end
	end
	
	local Flag = false
	
	local function submitAskUserResponses(p8)
		-- upvalues: StudioAskUserTool (upval), Debug (upval), p4 (copy), recoverFailedSubmission (copy), AwaitRequestStateFunction (upval), ChatConstantsModule (upval), p5 (copy), p6 (copy), buildOptimisticAskUserTool (upval), AnswerFlow (ref)
		local List = {}
		
		for i, Question in p8.questions do
			local Selection = p8.selections[i]
			
			if Selection == nil then return end
			table.insert(List, {
				question = Question,
				option = Selection.option,
				options = Selection.options,
				customResponseText = Selection.customResponseText
			})
		end
		local FormatToolResultContentResult = StudioAskUserTool.formatToolResultContent(List)
		Debug.log("info", "ask_user tool_result submitting", {
			sessionId = p8.sessionId,
			toolCallId = p8.toolCallId,
			turnId = p8.turnId,
			referenceId = p8.referenceId,
			questionCount = #p8.questions
		})
		local ClockTime = os.clock()
		local SubmitActiveToolResultResult = p4.submitActiveToolResult(FormatToolResultContentResult, false, p8.turnId, p8.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			Debug.log("warn", "ask_user tool_result submit aborted (no active session)", { toolCallId = p8.toolCallId })
			recoverFailedSubmission(p8, nil)
			
			return
		end
		local AwaitRequestStateResult = AwaitRequestStateFunction(SubmitActiveToolResultResult.state, os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
		local FlooredClockTime = math.floor((os.clock() - ClockTime) * 1000 + 0.5)
		
		if AwaitRequestStateResult.status ~= "succeeded" then
			recoverFailedSubmission(p8, AwaitRequestStateResult.errorCode)
			Debug.log("warn", "ask_user tool_result submit failed", {
				sessionId = p8.sessionId,
				toolCallId = p8.toolCallId,
				turnId = p8.turnId,
				referenceId = p8.referenceId,
				durationMs = FlooredClockTime,
				state = Debug.formatRequestState(AwaitRequestStateResult)
			})
			
			return
		end
		Debug.log("info", "ask_user tool_result submitted", {
			sessionId = p8.sessionId,
			toolCallId = p8.toolCallId,
			turnId = p8.turnId,
			referenceId = p8.referenceId,
			questionCount = #p8.questions,
			durationMs = FlooredClockTime
		})
		p5[p8.toolCallId] = true
		p6.markSubmitted(p8.toolCallId)
		p6.removeAnswerAction(p8.toolCallId)
		p6.setAskUserTool((buildOptimisticAskUserTool(p8, false)))
		
		if AnswerFlow ~= nil then
			local Drafts = AnswerFlow.drafts
			
			if Drafts ~= nil then
				for _, Draft in Drafts do
					Draft.setText(nil)
				end
			end
		end
		AnswerFlow = nil
	end
	
	local function submitAskUserCancellation(AnswerFlow1)
		-- upvalues: StudioAskUserTool (upval), p5 (copy), p6 (copy), AnswerFlow (ref), p4 (copy), Debug (upval), AwaitRequestStateFunction (upval), ChatConstantsModule (upval)
		local FormatCancellationContentResult = StudioAskUserTool.formatCancellationContent()
		p5[AnswerFlow1.toolCallId] = true
		p6.markSubmitted(AnswerFlow1.toolCallId)
		p6.removeAnswerAction(AnswerFlow1.toolCallId)
		local AnswerFlow2 = AnswerFlow
		
		if AnswerFlow2 ~= nil then
			p6.removeAskUserTool(AnswerFlow2.toolCallId)
			p6.removeAnswerAction(AnswerFlow2.toolCallId)
		end
		if AnswerFlow ~= nil then
			local Drafts = AnswerFlow.drafts
			
			if Drafts ~= nil then
				for _, Draft in Drafts do
					Draft.setText(nil)
				end
			end
		end
		AnswerFlow = nil
		local SubmitActiveToolResultResult = p4.submitActiveToolResult(FormatCancellationContentResult, false, AnswerFlow1.turnId, AnswerFlow1.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			Debug.log("warn", "ask_user cancel aborted (no active session)", { toolCallId = AnswerFlow1.toolCallId })
		else
			AwaitRequestStateFunction(SubmitActiveToolResultResult.state, os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
		end
	end
	
	local function advanceToNextQuestion(p9): boolean --[[ Line: 338 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p6 (copy), buildOptimisticAskUserTool (upval)
		if #p9.questions <= p9.currentIndex then
			return false
		else
			p9.currentIndex += 1
			p6.setAskUserTool((buildOptimisticAskUserTool(p9)))
			
			return true
		end
	end
	
	OnAnswerBackImpl = function()
		-- upvalues: AnswerFlow (ref), p6 (copy), buildOptimisticAskUserTool (upval), Debug (upval)
		local OptimisticAskUserTool = AnswerFlow
		
		if not (OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted or OptimisticAskUserTool.currentIndex <= 1) then
			OptimisticAskUserTool.currentIndex -= 1
			p6.setAskUserTool((buildOptimisticAskUserTool(OptimisticAskUserTool)))
			Debug.log("info", "ask_user went back to previous question", {
				toolCallId = OptimisticAskUserTool.toolCallId,
				questionIndex = OptimisticAskUserTool.currentIndex
			})
		end
	end
	
	local function commitCurrentSelectionAndAdvance(AnswerFlow)
		-- upvalues: p6 (copy), buildOptimisticAskUserTool (upval), submitAskUserResponses (copy), advanceToNextQuestion (copy)
		local AdvanceToNextQuestionResult: boolean = advanceToNextQuestion(AnswerFlow)
		if not AdvanceToNextQuestionResult then
			AnswerFlow.submitted = true
			p6.setAskUserTool((buildOptimisticAskUserTool(AnswerFlow)))
			p6.markSubmitted(AnswerFlow.toolCallId)
			task.spawn(function()
				-- upvalues: submitAskUserResponses (upval), AnswerFlow (copy)
				submitAskUserResponses(AnswerFlow)
			end)
		end
	end
	
	OnAnswerSelectedImpl = function(p9, Option, p10)
		-- upvalues: AnswerFlow (ref), toggleOptionInSelection (upval), p6 (copy), buildOptimisticAskUserTool (upval), Debug (upval), commitCurrentSelectionAndAdvance (copy)
		local OptimisticAskUserTool = AnswerFlow
		
		if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted then return end
		local Question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex]
		
		if Question == nil or Question.id ~= p9.id then return end
		if Question.responseType ~= "multi_select" then
			Debug.log("info", "ask_user answer selected", {
				toolCallId = OptimisticAskUserTool.toolCallId,
				questionId = p9.id,
				questionIndex = OptimisticAskUserTool.currentIndex,
				optionId = Option.id,
				optionTitle = Option.title
			})
			OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = { options = nil, customResponseText = nil, option = Option }
			p6.setAskUserTool((buildOptimisticAskUserTool(OptimisticAskUserTool)))
			commitCurrentSelectionAndAdvance(OptimisticAskUserTool)
			
			return
		end
		if p10 then
			OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = nil
		end
		OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = toggleOptionInSelection(OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex], Option)
		p6.setAskUserTool((buildOptimisticAskUserTool(OptimisticAskUserTool)))
		Debug.log("info", "ask_user multi-select toggled", {
			toolCallId = OptimisticAskUserTool.toolCallId,
			questionId = p9.id,
			questionIndex = OptimisticAskUserTool.currentIndex,
			optionId = Option.id,
			optionTitle = Option.title
		})
	end
	
	OnAnswerConfirmedImpl = function()
		-- upvalues: AnswerFlow (ref), Debug (upval), commitCurrentSelectionAndAdvance (copy)
		local OptimisticAskUserTool = AnswerFlow
		
		if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted then return end
		local Question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex]
		local Selection = OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex]
		local CountOptions = 0
		
		if Selection ~= nil then
			if Selection.options == nil then
				if Selection.option ~= nil then
					CountOptions = 1
				end
			else
				CountOptions = #Selection.options
			end
		end
		if Question ~= nil and CountOptions ~= 0 then
			Debug.log("info", "ask_user selection confirmed", {
				toolCallId = OptimisticAskUserTool.toolCallId,
				questionId = Question.id,
				questionIndex = OptimisticAskUserTool.currentIndex,
				selectedCount = CountOptions
			})
			commitCurrentSelectionAndAdvance(OptimisticAskUserTool)
		end
	end
	
	local function submitCustomAnswer(AnswerFlow, Question, Text: string): boolean
		-- upvalues: Debug (upval), p6 (copy), buildOptimisticAskUserTool (upval), submitAskUserResponses (copy), advanceToNextQuestion (copy)
		local Match: string = string.match(Text, "^%s*(.-)%s*$") or ""
		
		if Match == "" then
			return false
		end
		Debug.log("info", "ask_user custom answer submitted", {
			toolCallId = AnswerFlow.toolCallId,
			questionId = Question.id,
			questionIndex = AnswerFlow.currentIndex
		})
		AnswerFlow.selections[AnswerFlow.currentIndex] = { option = nil, options = nil, customResponseText = Match }
		p6.setAskUserTool((buildOptimisticAskUserTool(AnswerFlow)))
		local AdvanceToNextQuestionResult: boolean = advanceToNextQuestion(AnswerFlow)
		if AdvanceToNextQuestionResult then
			return true
		else
			AnswerFlow.submitted = true
			p6.setAskUserTool((buildOptimisticAskUserTool(AnswerFlow)))
			p6.markSubmitted(AnswerFlow.toolCallId)
			task.spawn(function()
				-- upvalues: submitAskUserResponses (upval), AnswerFlow (copy)
				submitAskUserResponses(AnswerFlow)
			end)
			
			return true
		end
	end
	
	return {
		syncAnswerStack = function(p9): boolean
			-- upvalues: v42 (copy), Flag (ref)
			if v42(p9) then
				Flag = true
				
				return true
			else
				return false
			end
		end,
		getSubmittedToolCallIds = getSubmittedToolCallIds,
		hasDisplayedAnswerStack = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		stopPendingAnswer = function(): boolean
			-- upvalues: AnswerFlow (ref), submitAskUserCancellation (copy)
			local AnswerFlow1 = AnswerFlow
			
			if AnswerFlow1 == nil or AnswerFlow1.submitted then
				return false
			else
				AnswerFlow1.submitted = true
				task.spawn(function()
					-- upvalues: submitAskUserCancellation (upval), AnswerFlow1 (copy)
					submitAskUserCancellation(AnswerFlow1)
				end)
				
				return true
			end
		end,
		trySubmitComposerText = function(p9)
			-- upvalues: AnswerFlow (ref), submitCustomAnswer (copy)
			local AnswerFlow1 = AnswerFlow
			
			if AnswerFlow1 == nil or AnswerFlow1.submitted then
				return false
			else
				local Question = AnswerFlow1.questions[AnswerFlow1.currentIndex]
				
				return Question ~= nil and submitCustomAnswer(AnswerFlow1, Question, p9)
			end
		end,
		trySubmitAnswerText = function(ToolCallId, Id, p9)
			-- upvalues: AnswerFlow (ref), submitCustomAnswer (copy)
			local OptimisticAskUserTool = AnswerFlow
			
			if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted or OptimisticAskUserTool.toolCallId ~= ToolCallId then
				return false
			else
				local Question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex]
				
				return Question ~= nil and Question.id == Id and submitCustomAnswer(OptimisticAskUserTool, Question, p9)
			end
		end
	}
end