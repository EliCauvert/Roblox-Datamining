-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local CreatorAgentChatModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local ChatConstantsModule = require(script.Parent.chatConstants)
local ClientDataModelCollectorModule = require(script.Parent.clientDataModelCollector)
local ToolControllerUtilsModule = require(script.Parent.toolControllerUtils)
local StudioClientDataModelTools = CreatorAgentChatModule.StudioClientDataModelTools
local Debug = CreatorAgentChatModule.debug

return function(p1, p2, p3)
	-- upvalues: StudioClientDataModelTools (copy), ClientDataModelCollectorModule (copy), Debug (copy), ToolControllerUtilsModule (copy), ChatConstantsModule (copy)
	local Callback = p3 or function(): boolean
		return true
	end
	local T = {}
	
	local function clearPending(ToolCallId) --[[ Line: 40 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: T (copy), p2 (copy)
		T[ToolCallId] = nil
		p2[ToolCallId] = nil
	end
	
	local function collectResult(p4)
		-- upvalues: StudioClientDataModelTools (upval), ClientDataModelCollectorModule (upval)
		if p4.toolName == StudioClientDataModelTools.SEARCH_TOOL_NAME then
			return ClientDataModelCollectorModule.searchClientDataModel(p4.rawInput)
		else
			return ClientDataModelCollectorModule.inspectClientInstance(p4.rawInput)
		end
	end
	
	local function submitResult(p4)
		-- upvalues: Callback (copy), T (copy), p2 (copy), Debug (upval), collectResult (copy), StudioClientDataModelTools (upval), p1 (copy), ToolControllerUtilsModule (upval), ChatConstantsModule (upval), clearPending (copy)
		if not Callback() then
			local ToolCallId = p4.toolCallId
			clearPending(ToolCallId)
			
			return
		end
		Debug.log("info", `{p4.toolName} tool_result collecting`, {
			sessionId = p4.sessionId,
			toolCallId = p4.toolCallId,
			turnId = p4.turnId,
			referenceId = p4.referenceId
		})
		local ClockTime = os.clock()
		local Success, Result = pcall(collectResult, p4)
		
		if not Success then
			Result = {
				status = "collection_failed",
				message = "The client DataModel could not be inspected."
			}
		end
		local FormatResultContentResult = StudioClientDataModelTools.formatResultContent(Result)
		local FlooredClockTime = math.floor((os.clock() - ClockTime) * 1000 + 0.5)
		
		if not Callback() then
			local ToolCallId = p4.toolCallId
			clearPending(ToolCallId)
			
			return
		end
		local SubmitActiveToolResultResult = p1.submitActiveToolResult(FormatResultContentResult, false, p4.turnId, p4.referenceId)
		
		if SubmitActiveToolResultResult == nil then
			local ToolCallId = p4.toolCallId
			clearPending(ToolCallId)
			Debug.log("warn", `{p4.toolName} tool_result submit aborted (no active session)`, {
				toolCallId = p4.toolCallId,
				collectDurationMs = FlooredClockTime
			})
			
			return
		end
		local ClockTime1 = os.clock()
		local AwaitRequestStateResult = ToolControllerUtilsModule.awaitRequestState(SubmitActiveToolResultResult.state, os.clock() + ChatConstantsModule.CAS_RPC_TIMEOUT_SECONDS)
		local FlooredClockTime1 = math.floor((os.clock() - ClockTime1) * 1000 + 0.5)
		T[p4.toolCallId] = nil
		
		if AwaitRequestStateResult.status == "succeeded" then
			Debug.log("info", `{p4.toolName} tool_result submitted`, {
				sessionId = p4.sessionId,
				toolCallId = p4.toolCallId,
				turnId = p4.turnId,
				referenceId = p4.referenceId,
				collectDurationMs = FlooredClockTime,
				submitDurationMs = FlooredClockTime1
			})
			
			return
		end
		if AwaitRequestStateResult.status == "pending" then
			SubmitActiveToolResultResult.dispose()
		else
			p2[p4.toolCallId] = nil
		end
		Debug.log("warn", `{p4.toolName} tool_result submit failed`, {
			sessionId = p4.sessionId,
			toolCallId = p4.toolCallId,
			turnId = p4.turnId,
			referenceId = p4.referenceId,
			collectDurationMs = FlooredClockTime,
			submitDurationMs = FlooredClockTime1,
			state = Debug.formatRequestState(AwaitRequestStateResult)
		})
	end
	
	local function syncRequest(p4, ToolName, Callback1): boolean
		-- upvalues: Callback (copy), p2 (copy), T (copy), Debug (upval), submitResult (copy)
		if not Callback() then
			return false
		end
		local CallbackResult, CallbackResult2, CallbackResult3, CallbackResult4 = Callback1(p4, p2)
		
		if CallbackResult == nil then
			return false
		else
			p2[CallbackResult] = true
			T[CallbackResult] = true
			local Data = {
				sessionId = p4.sessionId,
				toolCallId = CallbackResult,
				toolName = ToolName,
				rawInput = CallbackResult2,
				turnId = CallbackResult3,
				referenceId = CallbackResult4
			}
			Debug.log("info", "runtime client tool call accepted", {
				sessionId = Data.sessionId,
				toolCallId = Data.toolCallId,
				toolName = Data.toolName,
				turnId = Data.turnId,
				referenceId = Data.referenceId,
				gameId = game.GameId,
				path = if typeof(CallbackResult2) == "table" then CallbackResult2.path else nil
			})
			task.spawn(function()
				-- upvalues: submitResult (upval), Data (copy)
				submitResult(Data)
			end)
			
			return true
		end
	end
	
	return {
		revokePending = function()
			-- upvalues: T (copy), p2 (copy), clearPending (copy)
			for i in T do
				clearPending(i)
			end
		end,
		syncClientDataModelRequests = function(p4)
			-- upvalues: syncRequest (copy), StudioClientDataModelTools (upval)
			local SyncRequestResult = syncRequest(p4, StudioClientDataModelTools.SEARCH_TOOL_NAME, StudioClientDataModelTools.findSearchRequestInTurnState)
			local SyncRequestResult1 = syncRequest(p4, StudioClientDataModelTools.INSPECT_TOOL_NAME, StudioClientDataModelTools.findInspectRequestInTurnState)
			
			return SyncRequestResult or SyncRequestResult1
		end
	}
end