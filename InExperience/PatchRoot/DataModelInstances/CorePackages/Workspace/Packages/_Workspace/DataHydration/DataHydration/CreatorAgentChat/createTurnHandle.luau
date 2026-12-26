-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.1ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local CreateSignalFunction = require(Parent.Signals).createSignal
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local TurnStateModule = require(script.Parent.turnState)
local _ = require(script.Parent.types)
local DecodeFundingErrorModule = require(script.Parent.decodeFundingError)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagBuildExperiencePromptFailureTelemetry = require(Parent.SharedFlags).FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary

return function(p1, RequestId, Cancel, p2, List)
	-- upvalues: CreateSignalFunction (copy), TurnStateModule (copy), FFlagDataHydrationAccountReset (copy), DecodeFundingErrorModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), AcpProtocolModule (copy), FFlagBuildExperienceLibrary (copy)
	local Signal, Signal2 = CreateSignalFunction(p2 or TurnStateModule.createEmptyTurnState(p1, RequestId))
	local ExtractTurnIdResult = nil
	local T = {}
	local T1 = {}
	local Count = 1
	local T2 = {}
	local v1 = nil
	local v2 = nil
	local Total = 0
	local v3 = nil
	
	local function noteProcessedSequenceNumber(Key): boolean --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T2 (copy), v1 (ref), v2 (ref), Total (ref)
		if T2[Key] == true then
			return false
		end
		T2[Key] = true
		
		if v1 == nil then
			v1 = Key
			v2 = Key
		elseif v1 < Key then
			Total += Key - v1 - 1
			v1 = Key
		elseif Key < v2 then
			Total += v2 - Key - 1
			v2 = Key
		else
			Total -= 1
		end
		return true
	end
	
	local function hasSequenceGap(): boolean
		-- upvalues: Total (ref)
		return Total > 0
	end
	
	if List ~= nil then
		for _, Value in List do
			if typeof(Value) == "number" and T2[Value] ~= true then
				T2[Value] = true
				
				if v1 == nil then
					v1 = Value
					v2 = Value
				elseif v1 < Value then
					Total += Value - v1 - 1
					v1 = Value
				elseif Value < v2 then
					Total += v2 - Value - 1
					v2 = Value
				else
					Total -= 1
				end
			end
		end
	end
	local function onNotification(p3)
		-- upvalues: Count (ref), T (copy)
		local Count1: number = Count
		Count += 1
		T[Count1] = p3
		
		return function()
			-- upvalues: T (upval), Count1 (copy)
			T[Count1] = nil
		end
	end
	
	local function onUpdate(p3)
		-- upvalues: Count (ref), T1 (copy)
		local Count1: number = Count
		Count += 1
		T1[Count1] = p3
		
		return function()
			-- upvalues: T1 (upval), Count1 (copy)
			T1[Count1] = nil
		end
	end
	
	local function fireUpdateHandlers(Update, p3)
		-- upvalues: T1 (copy)
		for _, Value in T1 do
			local Success, Result = pcall(function()
				-- upvalues: Value (copy), Update (copy), p3 (copy)
				Value(Update, p3)
			end)
			
			if not Success then
				warn(("CreatorAgentClient onUpdate handler errored: %s"):format((tostring(Result))))
			end
		end
	end
	
	local function mutate(p4)
		-- upvalues: Signal2 (copy)
		Signal2(function(Tbl)
			-- upvalues: p4 (copy)
			if Tbl.isDone then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				p4(Copy)
				
				return Copy
			end
		end)
	end
	
	local function fireHandlers(Notification)
		-- upvalues: T (copy)
		for _, Value in T do
			local Success, Result = pcall(function()
				-- upvalues: Value (copy), Notification (copy)
				Value(Notification)
			end)
			
			if not Success then
				warn(("CreatorAgentClient onNotification handler errored: %s"):format((tostring(Result))))
			end
		end
	end
	
	local function completeFromResponse(Response) --[[ Line: 152 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FFlagDataHydrationAccountReset (upval), DecodeFundingErrorModule (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), Signal2 (copy)
		if Response.error then
			local Error = Response.error
			
			local function v44(p4)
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
				-- upvalues: v44 (copy)
				if Tbl.isDone then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					v44(Copy)
					
					return Copy
				end
			end)
		end
	end
	
	local function getEventSequenceId(Update, p4) --[[ Line: 170 | Recovered 1 call inlined by the compiler ]]
		local SequenceId = Update.sequenceId
		
		if typeof(SequenceId) == "number" then
			return SequenceId
		else
			local SequenceNumber = if p4 == nil then nil else p4.sequenceNumber
			
			return if typeof(SequenceNumber) == "number" then SequenceNumber else nil
		end
	end
	
	local function applyTerminalUpdate(Update) --[[ Line: 184 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal (copy), Signal2 (copy)
		local IsIdle: boolean = Update.sessionUpdate == "state_change" and Update.state == "idle"
		
		if IsIdle or Signal(false).status == "queued" then
			local function v48(p4)
				-- upvalues: IsIdle (copy), Update (copy)
				if p4.status == "queued" then
					p4.status = "streaming"
				end
				if IsIdle then
					local StopReason = if typeof(Update.stop_reason) == "string" then Update.stop_reason else "end_turn"
					p4.stopReason = StopReason
					p4.status = if StopReason == "cancelled" then "cancelled" else "succeeded"
					p4.isDone = true
				end
			end
			
			Signal2(function(Tbl)
				-- upvalues: v48 (copy)
				if Tbl.isDone then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					v48(Copy)
					
					return Copy
				end
			end)
		end
	end
	
	local function dispatchFrame(p4, p5, Enabled): boolean
		-- upvalues: Signal (copy), AcpProtocolModule (upval), FFlagDataHydrationAccountReset (upval), v3 (ref), T2 (copy), v1 (ref), v2 (ref), Total (ref), ExtractTurnIdResult (ref), TurnStateModule (upval), Signal2 (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), fireUpdateHandlers (copy), fireHandlers (copy), DecodeFundingErrorModule (upval), noteProcessedSequenceNumber (copy), completeFromResponse (copy), getEventSequenceId (copy), applyTerminalUpdate (copy)
		if Signal(false).isDone then
			return false
		end
		local HasError = false
		
		if p4.kind == "notification" then
			if p4.notification.method == AcpProtocolModule.Notifications.SessionUpdate then
				local Update = p4.notification.params and p4.notification.params.update
				
				if Update ~= nil then
					local EventSequenceId = getEventSequenceId(Update, p5)
					if FFlagDataHydrationAccountReset and EventSequenceId ~= nil and v3 ~= nil and EventSequenceId <= v3 then
						return false
					end
					local Enabled1 = true
					
					if EventSequenceId ~= nil then
						Enabled1 = noteProcessedSequenceNumber(EventSequenceId)
					end
					if FFlagDataHydrationAccountReset and not Enabled1 then
						return false
					end
					if ExtractTurnIdResult == nil then
						ExtractTurnIdResult = TurnStateModule.extractTurnId(Update)
					end
					applyTerminalUpdate(Update)
					HasError = Enabled1
					
					if FFlagBuildExperiencePromptFailureTelemetry and Enabled1 then
						fireUpdateHandlers(Update, EventSequenceId)
					end
				end
			end
			if Enabled ~= false then
				fireHandlers(p4.notification)
				
				return HasError
			end
		elseif p4.kind == "response" then
			local Response = p4.response
			completeFromResponse(Response)
			HasError = p4.response.error ~= nil
		end
		return HasError
	end
	
	local function fail(p4, ErrorCode, RequestFailure, FundingReason, FundingDetails)
		-- upvalues: FFlagDataHydrationAccountReset (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), Signal2 (copy)
		local function v55(p5)
			-- upvalues: p4 (copy), ErrorCode (copy), FFlagDataHydrationAccountReset (upval), FundingReason (copy), FundingDetails (copy), FFlagBuildExperiencePromptFailureTelemetry (upval), RequestFailure (copy)
			p5.error = p4
			p5.errorCode = ErrorCode
			
			if FFlagDataHydrationAccountReset then
				p5.fundingReason = FundingReason
				p5.fundingDetails = FundingDetails
			end
			if FFlagBuildExperiencePromptFailureTelemetry then
				p5.requestFailure = RequestFailure
			end
			p5.status = "failed"
			p5.isDone = true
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
	end
	
	local function markCancelled()
		-- upvalues: Signal2 (copy)
		local function v56(p4)
			p4.status = "cancelled"
			p4.stopReason = "cancelled"
			p4.isDone = true
		end
		
		Signal2(function(Tbl)
			-- upvalues: v56 (copy)
			if Tbl.isDone then
				return Tbl
			else
				local Copy = table.clone(Tbl)
				v56(Copy)
				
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
		hasSequenceGap = hasSequenceGap,
		noteProcessedSequenceNumber = function(Key)
			-- upvalues: T2 (copy), v1 (ref), v2 (ref), Total (ref)
			if T2[Key] == true then return end
			T2[Key] = true
			
			if v1 == nil then
				v1 = Key
				v2 = Key
				
				return
			end
			if v1 < Key then
				Total += Key - v1 - 1
				v1 = Key
				
				return
			end
			if Key < v2 then
				Total += v2 - Key - 1
				v2 = Key
			else
				Total -= 1
			end
		end,
		setHistoryBoundary = if FFlagDataHydrationAccountReset then function(p4)
			-- upvalues: v3 (ref)
			if v3 == nil then
				v3 = p4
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