local BuildUI = script:FindFirstAncestor("BuildUI")
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local _ = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)
local _ = require(script.Parent.localToolOverlay)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local StudioProposePlanTool = CASDataHydrationModule.StudioProposePlanTool
local AwaitRequestStateFunction = ToolControllerUtilsModule.awaitRequestState
local GetToolCallOrderFunction = ToolControllerUtilsModule.getToolCallOrder

local function _(p1)
	return {
		toolCallId = p1.toolCallId,
		callOrder = p1.proposal.callOrder or 0,
		isAccepted = p1.proposal.isAccepted,
		feedbackText = p1.proposal.feedbackText
	}
end

return function(p1)
	-- upvalues: AwaitRequestStateFunction (copy), ChatConstantsModule (copy), StudioProposePlanTool (copy), GetToolCallOrderFunction (copy)
	local Session = p1.session
	local SubmittedToolCallIds = p1.submittedToolCallIds
	local Overlay = p1.overlay
	local OnToolResultFailureFunction = p1.onToolResultFailure
	local v1 = nil
	local ToolCallId = nil
	local v2 = nil
	
	local function recoverFailedSubmission(p2, p3, ErrorCode)
		-- upvalues: Overlay (copy), OnToolResultFailureFunction (copy)
		p2.submitted = false
		p2.proposal = {
			isAccepted = false,
			feedbackText = nil,
			title = p2.proposal.title,
			textContent = p2.proposal.textContent,
			summary = p2.proposal.summary,
			toolCallId = p2.proposal.toolCallId,
			callOrder = p2.proposal.callOrder
		}
		Overlay.setPlanTool({
			toolCallId = p2.toolCallId,
			callOrder = p2.proposal.callOrder or 0,
			isAccepted = p2.proposal.isAccepted,
			feedbackText = p2.proposal.feedbackText
		})
		
		if OnToolResultFailureFunction ~= nil then
			OnToolResultFailureFunction(p3, ErrorCode)
		end
	end
	
	local function submitPlanResult(p2, FormatAcceptedContentResult, FeedbackText)
		-- upvalues: Session (copy), recoverFailedSubmission (copy), AwaitRequestStateFunction (upval), ChatConstantsModule (upval), SubmittedToolCallIds (copy), Overlay (copy), v1 (ref)
		local SubmitActiveToolResultResult = Session.submitActiveToolResult(FormatAcceptedContentResult, false, p2.turnId, p2.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			recoverFailedSubmission(p2, FeedbackText, nil)
			
			return
		end
		local AwaitRequestStateResult = AwaitRequestStateFunction(SubmitActiveToolResultResult.state, os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
		
		if AwaitRequestStateResult.status ~= "succeeded" then
			recoverFailedSubmission(p2, FeedbackText, AwaitRequestStateResult.errorCode)
			
			return
		end
		SubmittedToolCallIds[p2.toolCallId] = true
		Overlay.markSubmitted(p2.toolCallId)
		Overlay.removePlanAction(p2.toolCallId)
		
		if v1 == p2 then
			v1 = nil
		end
	end
	
	local function onPlanAccepted()
		-- upvalues: v1 (ref), Overlay (copy), submitPlanResult (copy), StudioProposePlanTool (upval)
		local v3 = v1
		
		if v3 ~= nil and not v3.submitted then
			v3.submitted = true
			v3.proposal = {
				isAccepted = true,
				feedbackText = nil,
				title = v3.proposal.title,
				textContent = v3.proposal.textContent,
				summary = v3.proposal.summary,
				toolCallId = v3.proposal.toolCallId,
				callOrder = v3.proposal.callOrder
			}
			Overlay.setPlanTool({
				toolCallId = v3.toolCallId,
				callOrder = v3.proposal.callOrder or 0,
				isAccepted = v3.proposal.isAccepted,
				feedbackText = v3.proposal.feedbackText
			})
			task.spawn(function()
				-- upvalues: submitPlanResult (upval), v3 (copy), StudioProposePlanTool (upval)
				submitPlanResult(v3, StudioProposePlanTool.formatAcceptedContent(), nil)
			end)
			
			return
		end
	end
	
	return {
		definitions = { StudioProposePlanTool.LOCAL_TOOL_DEFINITION },
		syncFromTurnState = function(p2)
			-- upvalues: StudioProposePlanTool (upval), SubmittedToolCallIds (copy), v1 (ref), Overlay (copy), ToolCallId (ref), v2 (ref), GetToolCallOrderFunction (upval), onPlanAccepted (copy)
			local PlanInTurnState, PlanInTurnState2, PlanInTurnState3, PlanInTurnState4, PlanInTurnState5 = StudioProposePlanTool.findPlanInTurnState(p2, SubmittedToolCallIds)
			
			if PlanInTurnState == nil or PlanInTurnState2 == nil then
				if v1 ~= nil then
					Overlay.removePlanTool(v1.toolCallId)
					Overlay.removePlanAction(v1.toolCallId)
					v1 = nil
					ToolCallId = nil
					v2 = nil
				end
				return
			elseif PlanInTurnState2 ~= ToolCallId or PlanInTurnState3 ~= v2 then
				ToolCallId = PlanInTurnState2
				v2 = PlanInTurnState3
				local config = {
					submitted = false,
					sessionId = p2.sessionId,
					toolCallId = PlanInTurnState2,
					turnId = PlanInTurnState4,
					referenceId = PlanInTurnState5,
					proposal = {
						isAccepted = false,
						title = PlanInTurnState.title,
						textContent = PlanInTurnState.textContent,
						summary = PlanInTurnState.summary,
						toolCallId = PlanInTurnState2,
						callOrder = GetToolCallOrderFunction(p2, PlanInTurnState2)
					}
				}
				v1 = config
				Overlay.setPlanTool({
					toolCallId = config.toolCallId,
					callOrder = config.proposal.callOrder or 0,
					isAccepted = config.proposal.isAccepted,
					feedbackText = config.proposal.feedbackText
				})
				Overlay.setPlanAction(PlanInTurnState2, onPlanAccepted)
			end
		end,
		trySubmitComposerText = function(FeedbackText): boolean
			-- upvalues: v1 (ref), Overlay (copy), submitPlanResult (copy), StudioProposePlanTool (upval)
			local v3 = v1
			
			if v3 == nil or v3.submitted then
				return false
			else
				v3.submitted = true
				v3.proposal = {
					isAccepted = false,
					title = v3.proposal.title,
					textContent = v3.proposal.textContent,
					summary = v3.proposal.summary,
					toolCallId = v3.proposal.toolCallId,
					callOrder = v3.proposal.callOrder,
					feedbackText = FeedbackText
				}
				Overlay.setPlanTool({
					toolCallId = v3.toolCallId,
					callOrder = v3.proposal.callOrder or 0,
					isAccepted = v3.proposal.isAccepted,
					feedbackText = v3.proposal.feedbackText
				})
				task.spawn(function()
					-- upvalues: submitPlanResult (upval), v3 (copy), StudioProposePlanTool (upval), FeedbackText (copy)
					submitPlanResult(v3, StudioProposePlanTool.formatFeedbackContent(FeedbackText), FeedbackText)
				end)
				
				return true
			end
		end,
		isWaitingOnUserInput = function(p2): boolean
			-- upvalues: StudioProposePlanTool (upval), SubmittedToolCallIds (copy)
			local _, PlanInTurnState2 = StudioProposePlanTool.findPlanInTurnState(p2, SubmittedToolCallIds)
			
			return PlanInTurnState2 ~= nil
		end,
		stopPending = function()
			-- upvalues: v1 (ref), Overlay (copy)
			local v3 = v1
			
			if v3 ~= nil then
				v1 = nil
				Overlay.removePlanTool(v3.toolCallId)
				Overlay.removePlanAction(v3.toolCallId)
				
				return
			end
		end
	}
end