local BuildUI = script:FindFirstAncestor("BuildUI")
local CreateSignalFunction = require(BuildUI.Parent.Signals).createSignal
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local TurnStateModule = require(script.Parent.turnState)
local _ = require(script.Parent.types)
local DecodeFundingErrorModule = require(script.Parent.decodeFundingError)
local FFlagDataHydrationAccountReset = require(BuildUI.CASDataHydration.Flags).FFlagDataHydrationAccountReset
local FFlagBuildExperiencePromptFailureTelemetry = require(BuildUI.CASDataHydration.Flags).FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = require(BuildUI.CASDataHydration.Flags).FFlagBuildExperienceLibrary
local FFlagCreatorAgentChatUseSessionSync = require(BuildUI.CASDataHydration.Flags).FFlagCreatorAgentChatUseSessionSync

return function(p1, RequestId, Cancel, p2, List)
	-- upvalues: CreateSignalFunction (copy), TurnStateModule (copy), FFlagCreatorAgentChatUseSessionSync (copy), FFlagDataHydrationAccountReset (copy), DecodeFundingErrorModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), AcpProtocolModule (copy), FFlagBuildExperienceLibrary (copy)
	local Signal, Signal2 = CreateSignalFunction(p2 or TurnStateModule.createEmptyTurnState(p1, RequestId))
	local ExtractTurnIdResult = nil
	local t = {}
	local t1 = {}
	local Count = 1
	local t2 = {}
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local Total = 0
	local v4 = nil
	local Flag = false
	local Tbl = {}
	
	if FFlagCreatorAgentChatUseSessionSync and p2 ~= nil and p2.toolCalls ~= nil then
		for i, toolCall in p2.toolCalls do
			if toolCall.status == "pending" then
				Tbl[i] = true
			end
		end
	end
	local function noteProcessedSequenceNumber(SequenceId): boolean
		-- upvalues: t2 (copy), v1 (ref), v2 (ref), v3 (ref), Total (ref)
		if t2[SequenceId] == true then
			return false
		end
		t2[SequenceId] = true
		
		if v1 == nil then
			v1 = SequenceId
			v2 = SequenceId
			v3 = SequenceId
		elseif v1 < SequenceId then
			Total += SequenceId - v1 - 1
			v1 = SequenceId
		elseif SequenceId < v2 then
			Total += v2 - SequenceId - 1
			v2 = SequenceId
			v3 = SequenceId
		else
			Total -= 1
		end
		if v3 ~= nil then
			local Count: number = v3
			while t2[Count + 1] == true do
				Count += 1
			end
			v3 = Count
		end
		return true
	end
	
	local function hasSequenceGap(): boolean
		-- upvalues: Total (ref)
		return Total > 0
	end
	
	local function updateWaitingOnClientState(Update)
		-- upvalues: Flag (ref), Tbl (copy)
		if Update.sessionUpdate == "state_change" then
			if Update.state == "requires_action" then
				Flag = true
				
				return
			end
			if Update.state == "running" then
				Flag = false
				
				return
			end
			if Update.state == "idle" then
				Flag = false
				table.clear(Tbl)
				
				return
			end
		elseif Update.sessionUpdate == "tool_call_update" then
			local ToolCallId = Update.toolCallId
			
			if typeof(ToolCallId) == "string" and ToolCallId ~= "" then
				if Update.status == "pending" then
					Tbl[ToolCallId] = true
					
					return
				end
				if Update.status == "completed" or Update.status == "failed" or Update.status == "cancelled" or Update.status == "in_progress" then
					Tbl[ToolCallId] = nil
				end
			end
		end
	end
	
	if List ~= nil then
		for _, value in List do
			if typeof(value) == "number" then
				noteProcessedSequenceNumber(value)
			end
		end
	end
	local function onNotification(p3)
		-- upvalues: Count (ref), t (copy)
		local Count1: number = Count
		Count += 1
		t[Count1] = p3
		
		return function()
			-- upvalues: t (upval), Count1 (copy)
			t[Count1] = nil
		end
	end
	
	local function onUpdate(p3)
		-- upvalues: Count (ref), t1 (copy)
		local Count1: number = Count
		Count += 1
		t1[Count1] = p3
		
		return function()
			-- upvalues: t1 (upval), Count1 (copy)
			t1[Count1] = nil
		end
	end
	
	local function fireUpdateHandlers(Update, SequenceId)
		-- upvalues: t1 (copy)
		for _, value in t1 do
			local Success, Result = pcall(function()
				-- upvalues: value (copy), Update (copy), SequenceId (copy)
				value(Update, SequenceId)
			end)
			
			if not Success then
				warn(("CreatorAgentClient onUpdate handler errored: %s"):format((tostring(Result))))
			end
		end
	end
	
	local function _(p3)
		-- upvalues: Signal2 (copy)
		Signal2(function(Tbl)
			-- upvalues: p3 (copy)
			if Tbl.isDone then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				p3(Copy)
				
				return Copy
			end
		end)
	end
	
	local function fireHandlers(Notification)
		-- upvalues: t (copy)
		for _, value in t do
			local Success, Result = pcall(function()
				-- upvalues: value (copy), Notification (copy)
				value(Notification)
			end)
			
			if not Success then
				warn(("CreatorAgentClient onNotification handler errored: %s"):format((tostring(Result))))
			end
		end
	end
	
	local _ = function(p3)
		-- upvalues: FFlagDataHydrationAccountReset (upval), DecodeFundingErrorModule (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), Signal2 (copy)
		if p3.error then
			local Error = p3.error
			
			local function v51(p4)
				-- upvalues: Error (copy), FFlagDataHydrationAccountReset (upval), DecodeFundingErrorModule (upval), FFlagBuildExperiencePromptFailureTelemetry (upval)
				p4.error = tostring(Error.message or "JSON-RPC error")
				p4.errorCode = tonumber(Error.code)
				
				if FFlagDataHydrationAccountReset then
					p4.fundingReason, p4.fundingDetails = DecodeFundingErrorModule(Error)
				end
				if FFlagBuildExperiencePromptFailureTelemetry then
					p4.requestFailure = { kind = "rpc_error" }
				end
				p4.status = "failed"
				p4.isDone = true
			end
			
			Signal2(function(Tbl)
				-- upvalues: v51 (copy)
				if Tbl.isDone then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					v51(Copy)
					
					return Copy
				end
			end)
		end
	end
	
	local _ = function(p3, p4)
		local SequenceId = p3.sequenceId
		
		if typeof(SequenceId) == "number" then
			return SequenceId
		else
			local SequenceNumber = if p4 == nil then nil else p4.sequenceNumber
			
			return if typeof(SequenceNumber) == "number" then SequenceNumber else nil
		end
	end
	
	local _ = function(p3)
		-- upvalues: Signal (copy), Signal2 (copy)
		local IsIdle: boolean = p3.sessionUpdate == "state_change" and p3.state == "idle"
		
		if IsIdle or Signal(false).status == "queued" then
			local function v55(p4)
				-- upvalues: IsIdle (copy), p3 (copy)
				if p4.status == "queued" then
					p4.status = "streaming"
				end
				if IsIdle then
					local StopReason = if typeof(p3.stop_reason) == "string" then p3.stop_reason else "end_turn"
					p4.stopReason = StopReason
					p4.status = if StopReason == "cancelled" then "cancelled" else "succeeded"
					p4.isDone = true
				end
			end
			
			Signal2(function(Tbl)
				-- upvalues: v55 (copy)
				if Tbl.isDone then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					v55(Copy)
					
					return Copy
				end
			end)
			
			return
		end
	end
	
	local function dispatchFrame(p3, p4, Enabled): boolean
		-- upvalues: Signal (copy), AcpProtocolModule (upval), FFlagDataHydrationAccountReset (upval), v4 (ref), noteProcessedSequenceNumber (copy), ExtractTurnIdResult (ref), TurnStateModule (upval), FFlagCreatorAgentChatUseSessionSync (upval), updateWaitingOnClientState (copy), Signal2 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), fireUpdateHandlers (copy), fireHandlers (copy), DecodeFundingErrorModule (upval)
		if Signal(false).isDone then
			return false
		end
		local HasError = false
		
		if p3.kind == "notification" then
			if p3.notification.method == AcpProtocolModule.Notifications.SessionUpdate then
				local Update = p3.notification.params and p3.notification.params.update
				
				if Update ~= nil then
					local SequenceId = Update.sequenceId
					local SequenceId1 = nil
					
					if typeof(SequenceId) == "number" then
						SequenceId1 = SequenceId
					else
						local SequenceNumber = if p4 == nil then nil else p4.sequenceNumber
						SequenceId1 = if typeof(SequenceNumber) == "number" then SequenceNumber else nil
					end
					if FFlagDataHydrationAccountReset and SequenceId1 ~= nil and v4 ~= nil and SequenceId1 <= v4 then
						return false
					end
					local NoSequenceId = SequenceId1 == nil or noteProcessedSequenceNumber(SequenceId1)
					
					if FFlagDataHydrationAccountReset and not NoSequenceId then
						return false
					end
					if ExtractTurnIdResult == nil then
						ExtractTurnIdResult = TurnStateModule.extractTurnId(Update)
					end
					if FFlagCreatorAgentChatUseSessionSync then
						updateWaitingOnClientState(Update)
					end
					local IsIdle: boolean = Update.sessionUpdate == "state_change" and Update.state == "idle"
					
					if IsIdle or Signal(false).status == "queued" then
						local function v64(p5)
							-- upvalues: IsIdle (copy), Update (copy)
							if p5.status == "queued" then
								p5.status = "streaming"
							end
							if IsIdle then
								local StopReason = if typeof(Update.stop_reason) == "string" then Update.stop_reason else "end_turn"
								p5.stopReason = StopReason
								p5.status = if StopReason == "cancelled" then "cancelled" else "succeeded"
								p5.isDone = true
							end
						end
						
						Signal2(function(Tbl)
							-- upvalues: v64 (copy)
							if Tbl.isDone then
								return Tbl
							else
								local Copy = table.clone(Tbl)
								v64(Copy)
								
								return Copy
							end
						end)
					end
					HasError = NoSequenceId
					
					if FFlagBuildExperiencePromptFailureTelemetry and NoSequenceId then
						fireUpdateHandlers(Update, SequenceId1)
					end
				end
			end
			if Enabled ~= false then
				fireHandlers(p3.notification)
				
				return HasError
			end
		elseif p3.kind == "response" then
			local Response = p3.response
			
			if Response.error then
				local Error = Response.error
				
				local function v67(p5)
					-- upvalues: Error (copy), FFlagDataHydrationAccountReset (upval), DecodeFundingErrorModule (upval), FFlagBuildExperiencePromptFailureTelemetry (upval)
					p5.error = tostring(Error.message or "JSON-RPC error")
					p5.errorCode = tonumber(Error.code)
					
					if FFlagDataHydrationAccountReset then
						p5.fundingReason, p5.fundingDetails = DecodeFundingErrorModule(Error)
					end
					if FFlagBuildExperiencePromptFailureTelemetry then
						p5.requestFailure = { kind = "rpc_error" }
					end
					p5.status = "failed"
					p5.isDone = true
				end
				
				Signal2(function(Tbl)
					-- upvalues: v67 (copy)
					if Tbl.isDone then
						return Tbl
					else
						local Copy = table.clone(Tbl)
						v67(Copy)
						
						return Copy
					end
				end)
			end
			HasError = p3.response.error ~= nil
		end
		return HasError
	end
	
	local function fail(p3, ErrorCode, RequestFailure, FundingReason, FundingDetails)
		-- upvalues: FFlagDataHydrationAccountReset (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), Signal2 (copy)
		local function v68(p4)
			-- upvalues: p3 (copy), ErrorCode (copy), FFlagDataHydrationAccountReset (upval), FundingReason (copy), FundingDetails (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), RequestFailure (copy)
			p4.error = p3
			p4.errorCode = ErrorCode
			
			if FFlagDataHydrationAccountReset then
				p4.fundingReason = FundingReason
				p4.fundingDetails = FundingDetails
			end
			if FFlagBuildExperiencePromptFailureTelemetry then
				p4.requestFailure = RequestFailure
			end
			p4.status = "failed"
			p4.isDone = true
		end
		
		Signal2(function(Tbl)
			-- upvalues: v68 (copy)
			if Tbl.isDone then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				v68(Copy)
				
				return Copy
			end
		end)
	end
	
	local function markCancelled()
		-- upvalues: Signal2 (copy)
		local function v69(p3)
			p3.status = "cancelled"
			p3.stopReason = "cancelled"
			p3.isDone = true
		end
		
		Signal2(function(Tbl)
			-- upvalues: v69 (copy)
			if Tbl.isDone then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				v69(Copy)
				
				return Copy
			end
		end)
	end
	
	local IsAccepted = nil
	local MarkAccepted: (() -> ())? = nil
	
	if FFlagBuildExperienceLibrary then
		local Signal2_1 = nil
		IsAccepted, Signal2_1 = CreateSignalFunction(false)
		
		MarkAccepted = function()
			-- upvalues: Signal2_1 (ref)
			Signal2_1(true)
		end
	end
	return {
		state = Signal,
		getTurnId = function()
			-- upvalues: ExtractTurnIdResult (ref)
			return ExtractTurnIdResult
		end,
		onNotification = onNotification,
		onUpdate = onUpdate,
		getLatestProcessedSequenceNumber = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		getContiguousProcessedSequenceNumber = if FFlagCreatorAgentChatUseSessionSync then function()
			-- upvalues: v3 (ref)
			return v3
		end else nil,
		hasSequenceGap = hasSequenceGap,
		isWaitingOnClient = if FFlagCreatorAgentChatUseSessionSync then function()
			-- upvalues: Flag (ref), Tbl (copy)
			return Flag or next(Tbl) ~= nil
		end else nil,
		clearWaitingOnClient = if FFlagCreatorAgentChatUseSessionSync then function()
			-- upvalues: Flag (ref), Tbl (copy)
			Flag = false
			table.clear(Tbl)
		end else nil,
		noteProcessedSequenceNumber = function(p3)
			-- upvalues: noteProcessedSequenceNumber (copy)
			noteProcessedSequenceNumber(p3)
		end,
		setHistoryBoundary = if FFlagDataHydrationAccountReset then function(p3)
			-- upvalues: v4 (ref)
			if v4 == nil then
				v4 = p3
			end
		end else nil,
		cancel = Cancel,
		isAccepted = IsAccepted
	}, {
		dispatchFrame = dispatchFrame,
		noteProcessedSequenceNumber = noteProcessedSequenceNumber,
		fail = fail,
		markCancelled = markCancelled,
		markAccepted = MarkAccepted,
		isDone = function()
			-- upvalues: Signal (copy)
			return Signal(false).isDone
		end,
		requestId = RequestId
	}
end