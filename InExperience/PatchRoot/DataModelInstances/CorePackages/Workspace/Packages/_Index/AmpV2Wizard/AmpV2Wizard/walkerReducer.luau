-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local _ = require(AmpV2Wizard.Types)
local FFlagAmpV2WizardRateLimitedOutcomeModule = require(AmpV2Wizard.FFlagAmpV2WizardRateLimitedOutcome)
local FFlagAmpV2WizardTerminalOutcomeModule = require(AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome)

local function appendStep(Tbl, p1) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	table.insert(Copy, p1)
	
	return Copy
end

local function errorExit(p1, History, Outcome)
	return {
		isLoading = false,
		presentingError = false,
		exited = true,
		flowId = p1.flowId,
		analyticsSessionId = p1.analyticsSessionId,
		chosenFlow = p1.chosenFlow,
		nodes = p1.nodes,
		currentNodeId = p1.currentNodeId,
		history = History,
		flowInputs = p1.flowInputs,
		flowState = p1.flowState,
		analyticsStrings = p1.analyticsStrings,
		exitResult = { reason = "Error", flowId = p1.flowId, outcome = Outcome }
	}
end

local function mergeAnalytics(Tbl, Analytics) --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	if Analytics == nil then
		return Tbl
	end
	if Tbl == nil then
		return Analytics
	end
	local Copy = table.clone(Tbl)
	
	for i, Analytic in Analytics do
		Copy[i] = Analytic
	end
	return Copy
end

local function enterFragment(p1, History, FlowId, AnalyticsSessionId, ChosenFlow, FlowInputs, FlowState, AnalyticsStrings)
	-- upvalues: FFlagAmpV2WizardRateLimitedOutcomeModule (copy), FFlagAmpV2WizardTerminalOutcomeModule (copy), mergeAnalytics (copy)
	local IsNotEntryMatch: boolean = p1.entry ~= nil and p1.entry ~= ""
	local HasNode: boolean = IsNotEntryMatch and p1.nodes[p1.entry] ~= nil
	local IsRateLimited: boolean = if not IsNotEntryMatch then FFlagAmpV2WizardRateLimitedOutcomeModule and not IsNotEntryMatch and p1.outcome == "RateLimited" or p1.outcome == "Error" else FFlagAmpV2WizardRateLimitedOutcomeModule and not IsNotEntryMatch and p1.outcome == "RateLimited" or not IsNotEntryMatch
	local ExitResult = nil
	
	if IsNotEntryMatch then
		if not HasNode then
			ExitResult = { reason = "Error", flowId = FlowId }
		end
	else
		local HistoryEntry = History[#History]
		local Outcome = if FFlagAmpV2WizardTerminalOutcomeModule then if HistoryEntry == nil then p1.outcome else HistoryEntry.outcome else nil
		ExitResult = if IsRateLimited then { reason = "Error", flowId = FlowId, outcome = p1.outcome } else { reason = "Completed", flowId = FlowId, outcome = Outcome }
	end
	local Data = {
		isLoading = false,
		flowId = FlowId,
		analyticsSessionId = AnalyticsSessionId,
		chosenFlow = ChosenFlow,
		nodes = p1.nodes,
		currentNodeId = if HasNode then p1.entry else nil,
		history = History,
		flowInputs = p1.flowInputs or FlowInputs,
		flowState = p1.state or FlowState
	}
	local Analytics = p1.analytics
	local MergeAnalyticsResult = mergeAnalytics(AnalyticsStrings, Analytics)
	Data.analyticsStrings = MergeAnalyticsResult
	Data.presentingError = IsRateLimited
	Data.exited = not HasNode and not IsRateLimited
	Data.exitResult = ExitResult
	
	return Data
end

local function reduceReport(p1, p2)
	-- upvalues: errorExit (copy), appendStep (copy)
	assert(p2.type == "ReportOutcome", "reduceReport called with wrong action")
	local CurrentNodeId = p1.currentNodeId
	
	if CurrentNodeId == nil then
		return p1
	end
	local Node = p1.nodes[CurrentNodeId]
	local Transition = if Node then Node.transitions[p2.outcome] else nil
	local Data = {
		flow = p1.chosenFlow,
		node = CurrentNodeId,
		outcome = p2.outcome,
		data = p2.data
	}
	local AppendStepResult = appendStep(p1.history, Data)
	
	if Transition == nil then
		return (errorExit(p1, AppendStepResult, p2.outcome))
	elseif Transition.kind == "Goto" then
		local Node1 = Transition.node
		
		return if Node1 == nil or p1.nodes[Node1] == nil then errorExit(p1, AppendStepResult, p2.outcome) else {
			isLoading = false,
			presentingError = false,
			exited = false,
			exitResult = nil,
			flowId = p1.flowId,
			analyticsSessionId = p1.analyticsSessionId,
			chosenFlow = p1.chosenFlow,
			nodes = p1.nodes,
			currentNodeId = Node1,
			history = AppendStepResult,
			flowInputs = p1.flowInputs,
			flowState = p1.flowState,
			analyticsStrings = p1.analyticsStrings
		}
	else
		return if Transition.kind == "Continue" then {
			isLoading = true,
			presentingError = false,
			exited = false,
			exitResult = nil,
			flowId = p1.flowId,
			analyticsSessionId = p1.analyticsSessionId,
			chosenFlow = p1.chosenFlow,
			nodes = p1.nodes,
			currentNodeId = p1.currentNodeId,
			history = AppendStepResult,
			flowInputs = p1.flowInputs,
			flowState = p1.flowState,
			analyticsStrings = p1.analyticsStrings
		} else {
			isLoading = false,
			presentingError = false,
			exited = true,
			flowId = p1.flowId,
			analyticsSessionId = p1.analyticsSessionId,
			chosenFlow = p1.chosenFlow,
			nodes = p1.nodes,
			currentNodeId = p1.currentNodeId,
			history = AppendStepResult,
			flowInputs = p1.flowInputs,
			flowState = p1.flowState,
			analyticsStrings = p1.analyticsStrings,
			exitResult = {
				reason = "Completed",
				flowId = p1.flowId,
				outcome = p2.outcome
			}
		}
	end
end

local function reduceFragmentLoaded(p1, Response)
	-- upvalues: enterFragment (copy)
	local AnalyticsSessionId = Response.analyticsSessionId
	
	return (enterFragment(Response, p1.history, if Response.flowId == "" then p1.flowId else Response.flowId, if AnalyticsSessionId == nil or AnalyticsSessionId == "" then p1.analyticsSessionId else AnalyticsSessionId, if Response.chosenFlow == "" then p1.chosenFlow else Response.chosenFlow, p1.flowInputs, p1.flowState, p1.analyticsStrings))
end

return {
	init = function(p1)
		-- upvalues: enterFragment (copy)
		return (enterFragment(p1, {}, p1.flowId, p1.analyticsSessionId or "", p1.chosenFlow, nil, nil, nil))
	end,
	reduce = function(Tbl, p1)
		-- upvalues: reduceReport (copy), reduceFragmentLoaded (copy), appendStep (copy)
		if p1.type == "DismissPresentation" then
			local Copy = table.clone(Tbl)
			Copy.isLoading = false
			Copy.presentingError = false
			Copy.exited = false
			Copy.exitResult = nil
			
			if Tbl.currentNodeId ~= nil then
				local Data = {
					outcome = "Cancel",
					flow = Tbl.chosenFlow,
					node = Tbl.currentNodeId
				}
				Copy.history = appendStep(Tbl.history, Data)
			end
			if p1.nodeId == nil or p1.node == nil then
				Copy.exited = true
				Copy.exitResult = {
					reason = "Cancelled",
					outcome = "Cancel",
					flowId = Tbl.flowId
				}
				
				return Copy
			else
				Copy.nodes = table.clone(Tbl.nodes)
				Copy.nodes[p1.nodeId] = p1.node
				Copy.currentNodeId = p1.nodeId
				
				return Copy
			end
		elseif p1.type == "ReportOutcome" then
			return (reduceReport(Tbl, p1))
		elseif p1.type == "FragmentLoaded" then
			return (reduceFragmentLoaded(Tbl, p1.response))
		elseif p1.type == "ContinueFailed" then
			return {
				isLoading = false,
				presentingError = false,
				exited = true,
				flowId = Tbl.flowId,
				analyticsSessionId = Tbl.analyticsSessionId,
				chosenFlow = Tbl.chosenFlow,
				nodes = Tbl.nodes,
				currentNodeId = Tbl.currentNodeId,
				history = Tbl.history,
				flowInputs = Tbl.flowInputs,
				flowState = Tbl.flowState,
				analyticsStrings = Tbl.analyticsStrings,
				exitResult = { reason = "Error", flowId = Tbl.flowId }
			}
		elseif p1.type ~= "AcknowledgeError" then
			return Tbl
		elseif Tbl.presentingError then
			local Copy = table.clone(Tbl)
			Copy.presentingError = false
			Copy.exited = true
			
			return Copy
		else
			return Tbl
		end
	end
}