local GetRuntimeHostFunction = require(script:FindFirstAncestor("PageRuntime").Parent.Host.RuntimeHost).getRuntimeHost
local Frozen = table.freeze({
	UiRequestQueued = "UiRequestQueued",
	UiRequestSent = "UiRequestSent",
	UiResponseReceived = "UiResponseReceived",
	ResponseDecodeBegin = "ResponseDecodeBegin",
	ResponseDecodeEnd = "ResponseDecodeEnd",
	ResponseDataUpdateBegin = "ResponseDataUpdateBegin",
	ResponseDataUpdateEnd = "ResponseDataUpdateEnd"
})
local config = {
	[Frozen.UiRequestQueued] = true,
	[Frozen.UiRequestSent] = true
}

return {
	Milestone = Frozen,
	create = function(p1)
		-- upvalues: GetRuntimeHostFunction (copy), config (copy)
		local P0 = p1 or GetRuntimeHostFunction().clock
		local v1 = "NotStarted"
		local NowResult = nil
		local v2 = nil
		local NowResults = {}
		local NetTiming = nil
		local RequestStatus = nil
		local Tbl = nil
		local Outcome = "success"
		local v3 = nil
		local v4 = nil
		
		local function _(Callback: (any) -> ())
			-- upvalues: v3 (ref), v4 (ref)
			if v3 == nil then return end
			Callback(v3)
			
			if v4 then
				for _, value in v4 do
					Callback(value)
				end
			end
		end
		
		local function finishWith(Finished, Outcome)
			-- upvalues: v1 (ref), P0 (copy), v2 (ref), NowResult (ref), NowResults (copy), Tbl (ref), NetTiming (ref), RequestStatus (ref), v3 (ref), v4 (ref)
			v1 = "Ended"
			local NowResult1 = P0.now()
			local Copy = if Tbl then table.clone(Tbl) else {}
			Copy.netTiming = NetTiming
			Copy.requestStatus = RequestStatus
			local config = {
				startSource = v2 or "unknown",
				startTime = NowResult or NowResult1,
				endTime = NowResult1,
				milestones = table.clone(NowResults),
				values = Copy,
				outcome = Outcome,
				finished = Finished
			}
			
			local function _(p2)
				-- upvalues: config (copy)
				p2.done(config)
			end
			
			if v3 == nil then return end
			v3.done(config)
			
			if v4 then
				for _, value in v4 do
					value.done(config)
				end
			end
		end
		
		return {
			start = function(p2, p3)
				-- upvalues: v1 (ref), NowResult (ref), P0 (copy), v2 (ref)
				if v1 ~= "Ended" then
					NowResult = p3 or P0.now()
					v2 = p2
					v1 = "Running"
					
					return
				end
			end,
			mark = function(Key)
				-- upvalues: v1 (ref), config (upval), NowResult (ref), P0 (copy), v2 (ref), NowResults (copy), v3 (ref), v4 (ref)
				if v1 == "Ended" then return end
				if v1 == "NotStarted" and config[Key] and v1 ~= "Ended" then
					NowResult = P0.now()
					v2 = Key
					v1 = "Running"
				end
				NowResults[Key] = P0.now()
				
				if v1 == "Running" then
					local function _(p2)
						-- upvalues: Key (copy)
						if p2.mark then
							p2.mark(Key)
						end
					end
					
					if v3 == nil then return end
					local v5 = v3
					
					if v5.mark then
						v5.mark(Key)
					end
					if v4 then
						for _, value in v4 do
							if value.mark then
								value.mark(Key)
							end
						end
					end
				end
			end,
			markedAt = function(p2)
				-- upvalues: NowResults (copy)
				return NowResults[p2]
			end,
			set = function(Key, p2)
				-- upvalues: v1 (ref), NetTiming (ref), RequestStatus (ref), Tbl (ref)
				if v1 == "Ended" then return end
				if Key == "netTiming" then
					NetTiming = p2
					
					return
				end
				if Key == "requestStatus" then
					RequestStatus = p2
					
					return
				else
					local Tbl1 = Tbl or {}
					Tbl = Tbl1
					Tbl1[Key] = p2
				end
			end,
			get = function(p2)
				-- upvalues: NetTiming (ref), RequestStatus (ref), Tbl (ref)
				return if p2 == "netTiming" then NetTiming elseif p2 == "requestStatus" then RequestStatus elseif Tbl then Tbl[p2] else nil
			end,
			values = function()
				-- upvalues: Tbl (ref), NetTiming (ref), RequestStatus (ref)
				local Copy = if Tbl then table.clone(Tbl) else {}
				Copy.netTiming = NetTiming
				Copy.requestStatus = RequestStatus
				
				return Copy
			end,
			setOutcome = function(Value)
				-- upvalues: v1 (ref), Outcome (ref)
				if v1 ~= "Ended" then
					Outcome = Value
				end
			end,
			addSink = function(p2)
				-- upvalues: v1 (ref), v3 (ref), v4 (ref)
				if v1 == "Ended" then return end
				if v3 == nil then
					v3 = p2
					
					return
				else
					local V11 = v4 or {}
					v4 = V11
					table.insert(V11, p2)
				end
			end,
			finish = function()
				-- upvalues: v1 (ref), finishWith (copy), Outcome (ref)
				if v1 == "Running" then
					finishWith(Outcome ~= "cancelled", Outcome)
				end
			end,
			stop = function(Outcome)
				-- upvalues: v1 (ref), finishWith (copy)
				if v1 ~= "Ended" then
					finishWith(false, Outcome)
				end
			end
		}
	end
}