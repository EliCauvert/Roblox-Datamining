local BuildUI = script:FindFirstAncestor("BuildUI")
local SignalsModule = require(BuildUI.Parent.Signals)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local _ = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)
local _ = require(script.Parent.localToolOverlay)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local StudioAskUserTool = CASDataHydrationModule.StudioAskUserTool
local AwaitRequestStateFunction = ToolControllerUtilsModule.awaitRequestState
local GetToolCallOrderFunction = ToolControllerUtilsModule.getToolCallOrder

local function getSelectedOptionId(p1)
	if p1 == nil then
		return nil
	end
	if p1.options == nil then
		return if p1.option == nil then nil else p1.option.id
	end
	local Ids = {}
	
	for _, option in p1.options do
		table.insert(Ids, option.id)
	end
	return Ids
end

local function buildOptimisticAskUserTool(OptimisticAskUserTool, p2)
	-- upvalues: getSelectedOptionId (copy)
	local Selections = {}
	
	for i, selection in OptimisticAskUserTool.selections do
		Selections[i] = {
			selectedOptionId = getSelectedOptionId(selection),
			customResponseText = selection.customResponseText
		}
	end
	return {
		toolCallId = OptimisticAskUserTool.toolCallId,
		callOrder = OptimisticAskUserTool.callOrder,
		currentIndex = OptimisticAskUserTool.currentIndex,
		isSubmitting = if p2 == nil then OptimisticAskUserTool.submitted else p2,
		selections = Selections,
		drafts = OptimisticAskUserTool.drafts
	}
end

local function toggleOption(Selection, Option)
	local List = {}
	local Flag = false
	
	for _, value in if Selection == nil or Selection.options == nil then {} else Selection.options do
		if value.id == Option.id then
			Flag = true
		else
			table.insert(List, value)
		end
	end
	if not Flag then
		table.insert(List, Option)
	end
	return { options = List }
end

return function(p3)
	-- upvalues: SignalsModule (copy), StudioAskUserTool (copy), buildOptimisticAskUserTool (copy), AwaitRequestStateFunction (copy), ChatConstantsModule (copy), toggleOption (copy), GetToolCallOrderFunction (copy)
	local Session = p3.session
	local SubmittedToolCallIds = p3.submittedToolCallIds
	local Overlay = p3.overlay
	local OnToolResultFailureFunction = p3.onToolResultFailure
	local v1 = nil
	local ToolCallId = nil
	local v2 = nil
	
	local function createDrafts(Questions)
		-- upvalues: SignalsModule (upval)
		local t = {}
		
		for _, question in Questions do
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			t[question.id] = { getText = Signal, setText = Signal2 }
		end
		return t
	end
	
	local function submitAnswers(p4, p5)
		-- upvalues: StudioAskUserTool (upval), Session (copy), Overlay (copy), buildOptimisticAskUserTool (upval), OnToolResultFailureFunction (copy), AwaitRequestStateFunction (upval), ChatConstantsModule (upval), SubmittedToolCallIds (copy), v1 (ref)
		local List = {}
		
		for i, question in p4.questions do
			local Selection = p4.selections[i]
			
			if Selection ~= nil then
				table.insert(List, {
					question = question,
					option = Selection.option,
					options = Selection.options,
					customResponseText = Selection.customResponseText
				})
			end
		end
		local SubmitActiveToolResultResult = Session.submitActiveToolResult(StudioAskUserTool.formatToolResultContent(List), false, p4.turnId, p4.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			p4.submitted = false
			Overlay.setAskUserTool((buildOptimisticAskUserTool(p4, false)))
			
			if OnToolResultFailureFunction ~= nil then
				OnToolResultFailureFunction(p5, nil)
			end
			return
		else
			local AwaitRequestStateResult = AwaitRequestStateFunction(SubmitActiveToolResultResult.state, os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
			
			if AwaitRequestStateResult.status == "succeeded" then
				SubmittedToolCallIds[p4.toolCallId] = true
				Overlay.markSubmitted(p4.toolCallId)
				Overlay.setAskUserTool((buildOptimisticAskUserTool(p4, false)))
				Overlay.removeAnswerAction(p4.toolCallId)
				
				if v1 == p4 then
					v1 = nil
				end
				return
			else
				p4.submitted = false
				Overlay.setAskUserTool((buildOptimisticAskUserTool(p4, false)))
				
				if OnToolResultFailureFunction ~= nil then
					OnToolResultFailureFunction(p5, AwaitRequestStateResult.errorCode)
				end
			end
		end
	end
	
	local function advanceOrSubmit(p6, CustomResponseText)
		-- upvalues: Overlay (copy), buildOptimisticAskUserTool (upval), submitAnswers (copy)
		if p6.currentIndex < #p6.questions then
			p6.currentIndex += 1
			Overlay.setAskUserTool((buildOptimisticAskUserTool(p6)))
			
			return
		else
			p6.submitted = true
			Overlay.setAskUserTool((buildOptimisticAskUserTool(p6, true)))
			task.spawn(function()
				-- upvalues: submitAnswers (upval), p6 (copy), CustomResponseText (copy)
				submitAnswers(p6, CustomResponseText)
			end)
		end
	end
	
	local function onAnswerSelected(p6, Option, p7)
		-- upvalues: v1 (ref), toggleOption (upval), Overlay (copy), buildOptimisticAskUserTool (upval), advanceOrSubmit (copy)
		local OptimisticAskUserTool = v1
		
		if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted then return end
		local Question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex]
		
		if Question == nil or Question.id ~= p6.id then return end
		if Question.responseType ~= "multi_select" then
			OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = { option = Option }
			advanceOrSubmit(OptimisticAskUserTool, nil)
			
			return
		end
		if p7 then
			OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = nil
		end
		OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = toggleOption(OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex], Option)
		Overlay.setAskUserTool((buildOptimisticAskUserTool(OptimisticAskUserTool)))
	end
	
	local function onAnswerConfirmed()
		-- upvalues: v1 (ref), advanceOrSubmit (copy)
		local OptimisticAskUserTool = v1
		
		if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted then return end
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
		if CountOptions ~= 0 then
			advanceOrSubmit(OptimisticAskUserTool, nil)
			
			return
		end
	end
	
	local function onAnswerBack()
		-- upvalues: v1 (ref), Overlay (copy), buildOptimisticAskUserTool (upval)
		local v3 = v1
		
		if v3 ~= nil and not v3.submitted and v3.currentIndex > 1 then
			v3.currentIndex -= 1
			Overlay.setAskUserTool((buildOptimisticAskUserTool(v3)))
			
			return
		end
	end
	
	return {
		definitions = { StudioAskUserTool.LOCAL_TOOL_DEFINITION },
		syncFromTurnState = function(p6)
			-- upvalues: StudioAskUserTool (upval), SubmittedToolCallIds (copy), v1 (ref), Overlay (copy), ToolCallId (ref), v2 (ref), createDrafts (copy), GetToolCallOrderFunction (upval), buildOptimisticAskUserTool (upval), onAnswerSelected (copy), onAnswerConfirmed (copy), onAnswerBack (copy)
			local QuestionsInTurnState, QuestionsInTurnState2, QuestionsInTurnState3, QuestionsInTurnState4, QuestionsInTurnState5 = StudioAskUserTool.findQuestionsInTurnState(p6, SubmittedToolCallIds)
			
			if QuestionsInTurnState == nil or QuestionsInTurnState2 == nil then
				if v1 ~= nil then
					Overlay.removeAskUserTool(v1.toolCallId)
					Overlay.removeAnswerAction(v1.toolCallId)
					v1 = nil
					ToolCallId = nil
					v2 = nil
				end
				return
			elseif QuestionsInTurnState2 ~= ToolCallId or QuestionsInTurnState3 ~= v2 then
				ToolCallId = QuestionsInTurnState2
				v2 = QuestionsInTurnState3
				local config = {
					currentIndex = 1,
					submitted = false,
					drafts = createDrafts(QuestionsInTurnState),
					sessionId = p6.sessionId,
					toolCallId = QuestionsInTurnState2,
					callOrder = GetToolCallOrderFunction(p6, QuestionsInTurnState2),
					turnId = QuestionsInTurnState4,
					referenceId = QuestionsInTurnState5,
					questions = QuestionsInTurnState,
					selections = {}
				}
				v1 = config
				Overlay.setAskUserTool((buildOptimisticAskUserTool(config)))
				Overlay.setAnswerAction(QuestionsInTurnState2, onAnswerSelected, onAnswerConfirmed, onAnswerBack)
			end
		end,
		trySubmitComposerText = function(CustomResponseText): boolean
			-- upvalues: v1 (ref), advanceOrSubmit (copy)
			local OptimisticAskUserTool = v1
			
			if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted then
				return false
			else
				OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = { customResponseText = CustomResponseText }
				advanceOrSubmit(OptimisticAskUserTool, CustomResponseText)
				
				return true
			end
		end,
		trySubmitAnswerText = function(ToolCallId, Id, CustomResponseText): boolean
			-- upvalues: v1 (ref), advanceOrSubmit (copy)
			local OptimisticAskUserTool = v1
			
			if OptimisticAskUserTool == nil or OptimisticAskUserTool.submitted or OptimisticAskUserTool.toolCallId ~= ToolCallId then
				return false
			end
			local Question = OptimisticAskUserTool.questions[OptimisticAskUserTool.currentIndex]
			
			if Question == nil or Question.id ~= Id then
				return false
			else
				OptimisticAskUserTool.selections[OptimisticAskUserTool.currentIndex] = { customResponseText = CustomResponseText }
				advanceOrSubmit(OptimisticAskUserTool, CustomResponseText)
				
				return true
			end
		end,
		isWaitingOnUserInput = function(p6): boolean
			-- upvalues: StudioAskUserTool (upval), SubmittedToolCallIds (copy)
			local _, QuestionsInTurnState2 = StudioAskUserTool.findQuestionsInTurnState(p6, SubmittedToolCallIds)
			
			return QuestionsInTurnState2 ~= nil
		end,
		stopPending = function()
			-- upvalues: v1 (ref), ToolCallId (ref), v2 (ref), Overlay (copy), SubmittedToolCallIds (copy), Session (copy), StudioAskUserTool (upval)
			local v3 = v1
			
			if v3 == nil then return end
			local v4 = v1
			
			if v4 ~= nil then
				v1 = nil
				ToolCallId = nil
				v2 = nil
				Overlay.removeAskUserTool(v4.toolCallId)
				Overlay.removeAnswerAction(v4.toolCallId)
			end
			if not v3.submitted then
				SubmittedToolCallIds[v3.toolCallId] = true
				Session.submitActiveToolResult(StudioAskUserTool.formatCancellationContent(), true, v3.turnId, v3.referenceId)
			end
		end,
		detachPending = function()
			-- upvalues: v1 (ref), ToolCallId (ref), v2 (ref), Overlay (copy)
			local v3 = v1
			
			if v3 ~= nil then
				v1 = nil
				ToolCallId = nil
				v2 = nil
				Overlay.removeAskUserTool(v3.toolCallId)
				Overlay.removeAnswerAction(v3.toolCallId)
				
				return
			end
		end
	}
end