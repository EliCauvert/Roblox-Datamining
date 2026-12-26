-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 20.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceDevProductRecoveryModule = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)
local FFlagBuildExperienceMonetizationFailureCausesModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)
local _ = require(script.Parent.localToolOverlay)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local MonetizationFailureCausesModule = require(BuildExperience.utils.monetizationFailureCauses)
local Debug = CreatorAgentChatModule.debug
local Config = {
	outcome = "unverified",
	errorMessage = "The request timed out and its outcome is unknown. List again before retrying."
}

local function describeRejection(p1) --[[ Line: 86 | Recovered 5 calls inlined by the compiler ]]
	return if typeof(p1) == "table" and typeof(p1.errorMessage) == "string" then p1.errorMessage else tostring(p1)
end

local function awaitPromise(p1, p2)
	-- upvalues: ChatConstantsModule (copy), Config (copy), describeRejection (copy)
	local v1, v2 = p1:timeout(p2 or ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS, Config):await()
	
	if v1 then
		if v2 == nil then
			return nil, "The request returned no result.", nil
		else
			return v2, nil, nil
		end
	elseif v2 == nil then
		return nil, "The request returned no result.", nil
	else
		return nil, describeRejection(v2), v2
	end
end

local function detailCodeForFailure(Action, p1): string --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	return if typeof(p1) == "table" and p1.outcome == "unverified" then "outcome_unknown" else Action .. "_failed"
end

local function isRetryableFailure(p1, p2, p3): boolean
	if p2 ~= nil or typeof(p3) ~= "table" then
		return false
	elseif p3.retryable == true then
		return true
	else
		local Cause = p3.cause
		
		return p1 == "create" and (p3.outcome == "failed" and typeof(Cause) == "table") and Cause.responseCode == 429
	end
end

return function(p1, p2, p3, p4, Callback)
	-- upvalues: HttpClientModule (copy), ChatConstantsModule (copy), FFlagBuildExperienceDevProductRecoveryModule (copy), FFlagBuildExperienceMonetizationFailureCausesModule (copy), MonetizationFailureCausesModule (copy), PromiseModule (copy), Debug (copy), Config (copy), ToolControllerUtilsModule (copy), describeRejection (copy), detailCodeForFailure (copy)
	local Tool = p1.tool
	local ToolName = Tool.TOOL_NAME
	local v1 = nil
	local Tbl = {}
	local Generation = 0
	local Tbl1 = {}
	local Count = 0
	
	local function isGenerationCurrent(Generation1): boolean
		-- upvalues: Generation (ref)
		return Generation == Generation1
	end
	
	local function isFlowCurrent(p5): boolean
		-- upvalues: v1 (ref), Generation (ref)
		return v1 == p5 and Generation == p5.generation
	end
	
	local function isAutomaticWorkCurrent(Generation1, Count1): boolean
		-- upvalues: Generation (ref), Count (ref)
		return Generation == Generation1 and Count == Count1
	end
	
	local function awaitReply(p5, p6)
		-- upvalues: HttpClientModule (upval), ChatConstantsModule (upval), Tbl1 (copy)
		local TimeoutResult = HttpClientModule.asPromise(p5):timeout(ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
		Tbl1[TimeoutResult] = p6
		local AwaitStatusResult, AwaitStatusResult2 = TimeoutResult:awaitStatus()
		Tbl1[TimeoutResult] = nil
		
		return AwaitStatusResult, AwaitStatusResult2
	end
	
	local function cancelReplies(Str)
		-- upvalues: Tbl1 (copy)
		for i, Value in table.clone(Tbl1) do
			if Str == nil or Value == Str then
				Tbl1[i] = nil
				i:cancel()
			end
		end
	end
	
	local function invalidateAutomaticWork() --[[ Line: 179 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Count (ref), Tbl (copy), p3 (copy), cancelReplies (copy)
		Count += 1
		
		for i in Tbl do
			p3[i] = nil
		end
		table.clear(Tbl)
		cancelReplies("automatic")
	end
	
	local function invalidateAsyncWork() --[[ Line: 188 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Generation (ref), Count (ref), Tbl (copy), p3 (copy), cancelReplies (copy), invalidateAutomaticWork (copy)
		Generation += 1
		invalidateAutomaticWork()
		cancelReplies("afterDecision")
	end
	
	local function proposalFromFlow(p5, IsApproved, IsRejected)
		-- upvalues: p1 (copy), FFlagBuildExperienceDevProductRecoveryModule (upval), FFlagBuildExperienceMonetizationFailureCausesModule (upval), MonetizationFailureCausesModule (upval)
		local Input = p5.input
		local Data = {
			toolCallId = p5.toolCallId,
			callOrder = p5.callOrder,
			action = Input.action,
			name = Input.name,
			description = Input.description,
			priceInRobux = Input.priceInRobux,
			itemKind = p1.itemKind,
			itemId = p1.itemIdOf(Input),
			isApproved = IsApproved,
			isRejected = IsRejected,
			isPending = if FFlagBuildExperienceDevProductRecoveryModule then p5.isPending else nil,
			hasError = if FFlagBuildExperienceDevProductRecoveryModule then p5.resultError ~= nil and not IsRejected else nil,
			errorCause = if FFlagBuildExperienceDevProductRecoveryModule and FFlagBuildExperienceMonetizationFailureCausesModule and p5.resultError ~= nil and not IsRejected then MonetizationFailureCausesModule.classify(p5.resultError) or (if p5.canRetry == true then "rateLimited" else nil) else nil,
			canRetry = if FFlagBuildExperienceDevProductRecoveryModule then p5.canRetry == true and not IsRejected else nil
		}
		
		if p1.cardFields ~= nil then
			for i, Value in p1.cardFields(Input) do
				Data[i] = Value
			end
		end
		return Data
	end
	
	local function submitAutomaticResult(Key, p6, FormatResultContentResult, p7, Generation1, Count1)
		-- upvalues: Generation (ref), Count (ref), p2 (copy), Tbl (copy), p3 (copy), HttpClientModule (upval), ChatConstantsModule (upval), Tbl1 (copy), PromiseModule (upval), Debug (upval), ToolName (copy), describeRejection (upval)
		if Generation ~= Generation1 or Count ~= Count1 then return end
		local SubmitActiveToolResultResult = p2.submitActiveToolResult(FormatResultContentResult, p7, p6.turnId, p6.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			Tbl[Key] = nil
			
			if Generation == Generation1 then
				p3[Key] = nil
			end
		else
			local TimeoutResult = HttpClientModule.asPromise(SubmitActiveToolResultResult):timeout(ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
			Tbl1[TimeoutResult] = "automatic"
			local AwaitStatusResult, AwaitStatusResult2 = TimeoutResult:awaitStatus()
			Tbl1[TimeoutResult] = nil
			
			if Generation ~= Generation1 or Count ~= Count1 then return end
			Tbl[Key] = nil
			
			if AwaitStatusResult == PromiseModule.Status.Resolved then
				p3[Key] = true
			else
				p3[Key] = nil
				Debug.log("warn", ToolName .. " automatic submit failed", {
					toolCallId = Key,
					status = AwaitStatusResult,
					reason = describeRejection(AwaitStatusResult2)
				})
			end
		end
	end
	
	local function runList(Key, p6, Generation1, Count1)
		-- upvalues: Generation (ref), Count (ref), p2 (copy), MonetizationFailureCausesModule (upval), p1 (copy), ChatConstantsModule (upval), Config (upval), Tool (copy), submitAutomaticResult (copy), describeRejection (upval)
		if Generation ~= Generation1 or Count ~= Count1 then return end
		local v2 = nil
		local NoUniverse = nil
		
		if p2.universeId == nil then
			NoUniverse = MonetizationFailureCausesModule.MESSAGES.noUniverse
		else
			local ListResult, ListResult2 = p1.list(p2.universeId)
			local v3, v4 = ListResult:timeout(ListResult2 or ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS, Config):await()
			local v5 = nil
			local v6 = nil
			
			if v3 then
				if v4 == nil then
					v6 = nil
					v5 = "The request returned no result."
				else
					v6 = v4
					v5 = nil
				end
			elseif v4 == nil then
				v6 = nil
				v5 = "The request returned no result."
			else
				v6 = nil
				v5 = describeRejection(v4)
			end
			v2 = v6
			NoUniverse = v5
		end
		if Generation ~= Generation1 or Count ~= Count1 then return end
		local Config1 = { status = "ok", action = "list" }
		
		if v2 == nil then
			Config1 = {
				status = "error",
				action = "list",
				detailCode = "list_failed",
				message = NoUniverse or "The list request failed."
			}
		else
			for i, Value in v2 do
				Config1[i] = Value
			end
		end
		local FormatResultContentResult, FormatResultContentResult2 = Tool.formatResultContent(Config1)
		submitAutomaticResult(Key, p6, FormatResultContentResult, FormatResultContentResult2 or v2 == nil, Generation1, Count1)
	end
	
	local function recoverFailedSubmission(p7, p8, ResponseCode)
		-- upvalues: v1 (ref), Generation (ref), p4 (copy), FFlagBuildExperienceDevProductRecoveryModule (upval), FFlagBuildExperienceMonetizationFailureCausesModule (upval), ToolControllerUtilsModule (upval), p3 (copy), proposalFromFlow (copy), Callback (copy)
		if v1 ~= p7 or Generation ~= p7.generation then
			p4.removeDevProductAction(p7.toolCallId)
			
			return
		end
		if not p7.toolCallPresent then
			p4.removeDevProductTool(p7.toolCallId)
			p4.removeDevProductAction(p7.toolCallId)
			v1 = nil
			
			return
		end
		if FFlagBuildExperienceDevProductRecoveryModule and FFlagBuildExperienceMonetizationFailureCausesModule and p7.attempted and ToolControllerUtilsModule.isConversationGone(ResponseCode) then
			p7.isPending = false
			p7.canRetry = false
			p3[p7.toolCallId] = true
			p4.markSubmitted(p7.toolCallId)
			p4.setDevProductTool((proposalFromFlow(p7, true, false)))
			p4.removeDevProductAction(p7.toolCallId)
			v1 = nil
			
			if Callback ~= nil then
				Callback(p8, ResponseCode)
			end
		else
			p7.submitted = false
			
			if Callback ~= nil then
				p4.setDevProductTool((proposalFromFlow(p7, false, false)))
				Callback(p8, ResponseCode)
			end
		end
	end
	
	local function submitResult(p7, FormatRejectionContentResult, p8, p9)
		-- upvalues: v1 (ref), Generation (ref), p2 (copy), HttpClientModule (upval), ChatConstantsModule (upval), Tbl1 (copy), PromiseModule (upval), recoverFailedSubmission (copy), Debug (upval), ToolName (copy), p3 (copy), p4 (copy), describeRejection (upval)
		if v1 ~= p7 or Generation ~= p7.generation then return end
		local SubmitActiveToolResultResult = p2.submitActiveToolResult(FormatRejectionContentResult, p8, p7.turnId, p7.referenceId)
		local Status = "no session"
		local v7 = nil
		
		if SubmitActiveToolResultResult ~= nil then
			local TimeoutResult = HttpClientModule.asPromise(SubmitActiveToolResultResult):timeout(ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
			Tbl1[TimeoutResult] = "afterDecision"
			local AwaitStatusResult, AwaitStatusResult2 = TimeoutResult:awaitStatus()
			Tbl1[TimeoutResult] = nil
			Status = AwaitStatusResult
			v7 = AwaitStatusResult2
		end
		if v1 ~= p7 or Generation ~= p7.generation then return end
		if Status ~= PromiseModule.Status.Resolved then
			recoverFailedSubmission(p7, p9, if typeof(v7) == "table" then v7.responseCode else nil)
			Debug.log("warn", ToolName .. " tool_result submit failed", {
				sessionId = p7.sessionId,
				toolCallId = p7.toolCallId,
				action = p7.input.action,
				status = Status,
				reason = describeRejection(v7)
			})
			
			return
		end
		p3[p7.toolCallId] = true
		p4.markSubmitted(p7.toolCallId)
		p4.removeDevProductAction(p7.toolCallId)
		
		if v1 == p7 then
			v1 = nil
		end
	end
	
	local function submitApproval(p7)
		-- upvalues: v1 (ref), Generation (ref), MonetizationFailureCausesModule (upval), p1 (copy), ChatConstantsModule (upval), Config (upval), FFlagBuildExperienceDevProductRecoveryModule (upval), FFlagBuildExperienceMonetizationFailureCausesModule (upval), p4 (copy), proposalFromFlow (copy), Tool (copy), submitResult (copy), describeRejection (upval), detailCodeForFailure (upval)
		if v1 ~= p7 or Generation ~= p7.generation then return end
		if not p7.attempted then
			p7.attempted = true
			local Result = nil
			local v7 = nil
			local ResultDetailCode: string? = nil
			local NoUniverse = nil
			
			if p7.universeId == nil then
				NoUniverse = MonetizationFailureCausesModule.MESSAGES.noUniverse
			else
				local MutateResult = p1.mutate(p7.universeId, p7.input)
				
				if MutateResult == nil then
					NoUniverse = "The write was not sent."
				else
					local HasImageAssetId = p7.input.imageAssetId ~= nil
					local v8, v9 = MutateResult:timeout((if HasImageAssetId then ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS * 2 else nil) or ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS, Config):await()
					local v10 = nil
					local v11 = nil
					local v12 = nil
					
					if v8 then
						if v9 == nil then
							v10 = nil
							v11 = "The request returned no result."
							v12 = nil
						else
							v10 = v9
							v11 = nil
							v12 = nil
						end
					elseif v9 == nil then
						v10 = nil
						v11 = "The request returned no result."
						v12 = nil
					else
						v10 = nil
						v11 = describeRejection(v9)
						v12 = v9
					end
					Result = v10
					NoUniverse = v11
					v7 = v12
				end
			end
			if v1 ~= p7 or Generation ~= p7.generation then return end
			if Result == nil and typeof(v7) == "table" then
				Result = v7[p1.resultKey]
			end
			if NoUniverse ~= nil then
				local Action = p7.input.action
				ResultDetailCode = detailCodeForFailure(Action, v7)
			end
			p7.result = Result
			p7.resultError = NoUniverse
			p7.resultDetailCode = ResultDetailCode
			
			if FFlagBuildExperienceDevProductRecoveryModule and FFlagBuildExperienceMonetizationFailureCausesModule and NoUniverse ~= nil then
				local Action = p7.input.action
				local IsResponseCodeMatch = nil
				
				if Result == nil and typeof(v7) == "table" then
					if v7.retryable == true then
						IsResponseCodeMatch = true
					else
						local Cause = v7.cause
						IsResponseCodeMatch = Action == "create" and (v7.outcome == "failed" and (typeof(Cause) == "table" and Cause.responseCode == 429))
					end
				else
					IsResponseCodeMatch = false
				end
				if IsResponseCodeMatch then
					p7.attempted = false
					p7.submitted = false
					p7.isPending = false
					p7.canRetry = true
					p4.setDevProductTool((proposalFromFlow(p7, false, false)))
					
					return
				end
			end
		end
		if FFlagBuildExperienceDevProductRecoveryModule then
			p7.isPending = false
			
			if p4.getOptimisticLocalTools(false).devProductByToolCallId[p7.toolCallId] ~= nil then
				p4.setDevProductTool((proposalFromFlow(p7, true, false)))
			end
		end
		local Map = { action = p7.input.action, [p1.resultKey] = p7.result }
		
		if p7.resultError == nil then
			Map.status = "ok"
		else
			Map.status = "error"
			Map.detailCode = p7.resultDetailCode
			Map.message = p7.resultError
		end
		local FormatResultContentResult, FormatResultContentResult2 = Tool.formatResultContent(Map)
		submitResult(p7, FormatResultContentResult, FormatResultContentResult2 or p7.resultError ~= nil, nil)
	end
	
	local function submitRejection(p7, p8)
		-- upvalues: v1 (ref), Generation (ref), p4 (copy), proposalFromFlow (copy), submitApproval (copy), submitResult (copy), Tool (copy)
		if v1 ~= p7 or Generation ~= p7.generation then return end
		if p7.attempted then
			p4.setDevProductTool((proposalFromFlow(p7, true, false)))
			submitApproval(p7)
		else
			submitResult(p7, Tool.formatRejectionContent(p7.input.action, p8), false, p8)
		end
	end
	
	local function settle(p7, IsPending, p8): boolean
		-- upvalues: v1 (ref), Generation (ref), FFlagBuildExperienceDevProductRecoveryModule (upval), p4 (copy), proposalFromFlow (copy), submitApproval (copy), submitRejection (copy)
		if v1 ~= p7 or Generation ~= p7.generation or p7.submitted then
			return false
		end
		p7.submitted = true
		
		if FFlagBuildExperienceDevProductRecoveryModule then
			p7.isPending = IsPending
			p7.canRetry = false
		end
		p4.setDevProductTool((proposalFromFlow(p7, IsPending, not IsPending)))
		task.spawn(function()
			-- upvalues: IsPending (copy), submitApproval (upval), p7 (copy), submitRejection (upval), p8 (copy)
			if IsPending then
				submitApproval(p7)
			else
				submitRejection(p7, p8)
			end
		end)
		
		return true
	end
	
	local function clearMutationFlow() --[[ Line: 484 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), p4 (copy)
		local v7 = v1
		
		if v7 ~= nil then
			p4.removeDevProductTool(v7.toolCallId)
			p4.removeDevProductAction(v7.toolCallId)
		end
		v1 = nil
	end
	
	return {
		syncRequests = function(p7): boolean
			-- upvalues: v1 (ref), Tbl (copy), Count (ref), p3 (copy), cancelReplies (copy), Tool (copy), Generation (ref), p4 (copy), submitAutomaticResult (copy), runList (copy), ToolControllerUtilsModule (upval), p2 (copy), proposalFromFlow (copy), settle (copy), Debug (upval), ToolName (copy), invalidateAutomaticWork (copy), clearMutationFlow (copy), invalidateAsyncWork (copy)
			if v1 ~= nil then
				v1.toolCallPresent = p7.toolCalls[v1.toolCallId] ~= nil
			end
			for i in Tbl do
				if p7.toolCalls[i] == nil then
					invalidateAutomaticWork()
					break
				end
			end
			local RequestInTurnState, RequestInTurnState2, RequestInTurnState3, RequestInTurnState4 = Tool.findRequestInTurnState(p7, p3)
			
			if RequestInTurnState == nil then
				if v1 ~= nil and not v1.submitted and not v1.attempted then
					invalidateAsyncWork()
					clearMutationFlow()
				end
				return false
			else
				if Tbl[RequestInTurnState] then
					return true
				end
				local Data = {
					turnId = RequestInTurnState3,
					referenceId = RequestInTurnState4
				}
				local ParseInputResult, ParseInputResult2 = Tool.parseInput(RequestInTurnState2)
				
				if ParseInputResult ~= nil and ParseInputResult.createAndGoLive == true then
					ParseInputResult = nil
					ParseInputResult2 = "createAndGoLive is not supported yet. Create without it and ask the creator to activate the product separately."
				end
				if ParseInputResult == nil then
					Tbl[RequestInTurnState] = true
					local Generation1: number = Generation
					local Count1: number = Count
					task.spawn(function()
						-- upvalues: Tool (upval), ParseInputResult2 (ref), submitAutomaticResult (upval), RequestInTurnState (copy), Data (copy), Generation1 (copy), Count1 (copy)
						submitAutomaticResult(RequestInTurnState, Data, Tool.formatResultContent({
							status = "error",
							action = "unknown",
							detailCode = "invalid_arguments",
							message = ParseInputResult2
						}), true, Generation1, Count1)
					end)
					
					return true
				end
				if Tool.getActionKind(ParseInputResult.action) == "read" then
					p3[RequestInTurnState] = true
					Tbl[RequestInTurnState] = true
					task.spawn(runList, RequestInTurnState, Data, Generation, Count)
					
					return true
				end
				if v1 ~= nil and (v1.submitted or v1.attempted) then
					return true
				end
				if v1 == nil or RequestInTurnState ~= v1.toolCallId then
					if v1 ~= nil then
						invalidateAsyncWork()
						clearMutationFlow()
					end
					local Data1 = {
						submitted = false,
						attempted = false,
						toolCallPresent = true,
						isPending = false,
						sessionId = p7.sessionId,
						toolCallId = RequestInTurnState,
						callOrder = ToolControllerUtilsModule.getToolCallOrder(p7, RequestInTurnState),
						turnId = RequestInTurnState3,
						referenceId = RequestInTurnState4,
						universeId = p2.universeId,
						input = ParseInputResult,
						generation = Generation
					}
					v1 = Data1
					p4.setDevProductTool((proposalFromFlow(Data1, false, false)))
					p4.setDevProductAction(RequestInTurnState, function()
						-- upvalues: settle (upval), Data1 (copy)
						settle(Data1, true, nil)
					end, function()
						-- upvalues: settle (upval), Data1 (copy)
						settle(Data1, false, nil)
					end)
					Debug.log("info", ToolName .. " proposal displayed", {
						toolCallId = RequestInTurnState,
						turnId = RequestInTurnState3,
						action = ParseInputResult.action
					})
				end
				return true
			end
		end,
		stopPending = function(): boolean
			-- upvalues: v1 (ref), Tbl (copy), Count (ref), p3 (copy), cancelReplies (copy), Tbl1 (copy), Generation (ref), p4 (copy), invalidateAutomaticWork (copy), clearMutationFlow (copy), invalidateAsyncWork (copy)
			local v7 = v1
			
			if v7 == nil or not v7.submitted and not v7.attempted then
				local Enabled: boolean = v1 ~= nil or (next(Tbl) ~= nil or next(Tbl1) ~= nil)
				
				if Enabled then
					invalidateAsyncWork()
				end
				if v7 ~= nil then
					v7.submitted = true
					p3[v7.toolCallId] = nil
					clearMutationFlow()
				end
				return Enabled
			else
				local HasNextEntry = next(Tbl) ~= nil
				
				if HasNextEntry then
					invalidateAutomaticWork()
				end
				return HasNextEntry
			end
		end,
		trySubmitComposerText = function(p8)
			-- upvalues: v1 (ref), settle (copy)
			local v7 = v1
			
			return v7 ~= nil and settle(v7, false, p8)
		end
	}
end