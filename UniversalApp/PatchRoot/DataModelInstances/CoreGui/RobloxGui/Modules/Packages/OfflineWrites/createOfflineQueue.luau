local Parent = script:FindFirstAncestor("OfflineWrites").Parent
local CallGuardedModule = require(Parent.Host.callGuarded)
local ObserveUserModule = require(Parent.Data.observeUser)
local BuildRequestModule = require(Parent.HttpClient.buildRequest)
local OfflineWritesTelemetryModule = require(script.Parent.Generated.OfflineWritesTelemetry)
local OfflineWritesErrorsModule = require(script.Parent.Generated.OfflineWritesErrors)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

local function _(p1): boolean
	return type(p1) == "table" and p1.response == nil and p1.responseCode == nil
end

return function(p1, Callback, p2)
	-- upvalues: SignalsModule (copy), OfflineWritesTelemetryModule (copy), CallGuardedModule (copy), OfflineWritesErrorsModule (copy), BuildRequestModule (copy), PromiseModule (copy), ObserveUserModule (copy)
	local List = {}
	local t = {}
	local Tbl = {}
	local v1 = "unknown"
	local UserId = nil
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Flag = false
	local Flag1 = false
	local Count = 0
	local Tbl1 = {}
	local Count1 = 0
	local t1 = {}
	
	local function _(p3, p4, p5): string
		return `{p3}\n{p4}\n{p5}`
	end
	
	local function pendingSignal(FullKey)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[FullKey]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local config = {
				get = Signal,
				set = function(p3)
					-- upvalues: Signal2 (copy)
					Signal2(p3)
				end
			}
			t[FullKey] = config
			
			return config
		else
			return Entry
		end
	end
	
	local _ = function(Value): boolean
		-- upvalues: List (copy), pendingSignal (copy)
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex == nil then
			return false
		else
			table.remove(List, FoundIndex)
			pendingSignal(Value.fullKey).set(nil)
			
			return true
		end
	end
	
	local _ = function(p3)
		-- upvalues: Count1 (ref), Flag (ref)
		local Replay = p3.replay
		
		if Replay ~= nil then
			p3.replay = nil
			Count1 += 1
			Flag = false
			Replay:cancel()
			
			return
		end
	end
	
	local function report(Stage, p3, Reason)
		-- upvalues: OfflineWritesTelemetryModule (upval), p1 (copy), List (copy)
		OfflineWritesTelemetryModule.sendLuaAppOfflineWrites_Queue("OfflineWrites", {
			stage = Stage,
			reason = Reason or "",
			request = p3.spec.name,
			ageSec = p1.clock.now() - p3.enqueuedAt,
			queueSize = #List
		})
	end
	
	local function settle(p3, Outcome, Reason)
		-- upvalues: report (copy), Tbl (copy), CallGuardedModule (upval), OfflineWritesErrorsModule (upval)
		report(Outcome, p3, Reason)
		local Entry = Tbl[p3.spec.name]
		
		if Entry == nil then return end
		local config = {
			name = p3.spec.name,
			key = p3.key,
			outcome = Outcome,
			reason = Reason
		}
		
		for _, value in table.clone(Entry) do
			CallGuardedModule(function(p4, p5)
				-- upvalues: OfflineWritesErrorsModule (upval)
				OfflineWritesErrorsModule.report("settledListener", p4, p5)
			end, "OfflineWrites.observeSettled", value, config)
		end
	end
	
	local _ = function(Value, Reason)
		-- upvalues: Count1 (ref), Flag (ref), List (copy), pendingSignal (copy), settle (copy)
		local Replay = Value.replay
		
		if Replay ~= nil then
			Value.replay = nil
			Count1 += 1
			Flag = false
			Replay:cancel()
		end
		local FoundIndex: number? = table.find(List, Value)
		local Flag1 = nil
		
		if FoundIndex == nil then
			Flag1 = false
		else
			table.remove(List, FoundIndex)
			pendingSignal(Value.fullKey).set(nil)
			Flag1 = true
		end
		if Flag1 then
			settle(Value, "dropped", Reason)
		end
	end
	
	local function nextEntry()
		-- upvalues: List (copy), UserId (ref), p1 (copy), Count1 (ref), Flag (ref), pendingSignal (copy), settle (copy)
		for _, value in table.clone(List) do
			if value.userId == UserId then
				if value.spec.timeToLiveSec >= p1.clock.now() - value.enqueuedAt then
					return value
				end
				local Replay = value.replay
				
				if Replay ~= nil then
					value.replay = nil
					Count1 += 1
					Flag = false
					Replay:cancel()
				end
				local FoundIndex: number? = table.find(List, value)
				local Flag1 = nil
				
				if FoundIndex == nil then
					Flag1 = false
				else
					table.remove(List, FoundIndex)
					pendingSignal(value.fullKey).set(nil)
					Flag1 = true
				end
				if Flag1 then
					settle(value, "dropped", "expired")
				end
			end
		end
		return nil
	end
	
	local function drain()
		-- upvalues: Flag (ref), Flag1 (ref), Callback (copy), UserId (ref), nextEntry (copy), Count1 (ref), List (copy), pendingSignal (copy), settle (copy)
		if not Flag and not Flag1 and Callback() and UserId ~= nil then
			Flag = true
			
			local function step()
				-- upvalues: nextEntry (upval), Flag1 (upval), Flag (upval), Count1 (upval), List (upval), pendingSignal (upval), settle (upval), step (copy)
				local Value = nextEntry()
				
				if Value == nil or Flag1 then
					Flag = false
					
					return
				else
					local Count = Count1
					local ResendResult = Value.resend()
					Value.replay = ResendResult
					ResendResult:andThen(function()
						-- upvalues: Count (copy), Count1 (upval), Value (copy), List (upval), pendingSignal (upval), settle (upval), step (upval)
						if Count ~= Count1 then return end
						Value.replay = nil
						local FoundIndex: number? = table.find(List, Value)
						local Flag = nil
						
						if FoundIndex == nil then
							Flag = false
						else
							table.remove(List, FoundIndex)
							pendingSignal(Value.fullKey).set(nil)
							Flag = true
						end
						if Flag then
							settle(Value, "sent", nil)
						end
						step()
					end, function(p4)
						-- upvalues: Count (copy), Count1 (upval), Value (copy), Flag (upval), List (upval), pendingSignal (upval), settle (upval), step (upval)
						if Count ~= Count1 then return end
						Value.replay = nil
						
						if type(p4) == "table" and (p4.response == nil and p4.responseCode == nil) then
							Flag = false
							
							return
						end
						local Replay = Value.replay
						
						if Replay ~= nil then
							Value.replay = nil
							Count1 += 1
							Flag = false
							Replay:cancel()
						end
						local FoundIndex: number? = table.find(List, Value)
						local Flag = nil
						
						if FoundIndex == nil then
							Flag = false
						else
							table.remove(List, FoundIndex)
							pendingSignal(Value.fullKey).set(nil)
							Flag = true
						end
						if Flag then
							settle(Value, "dropped", "rejected")
						end
						step()
					end)
				end
			end
			
			step()
			
			return
		end
	end
	
	local function enqueue(p4)
		-- upvalues: List (copy), Count1 (ref), Flag (ref), pendingSignal (copy), settle (copy), report (copy)
		local List1 = {}
		
		for _, value in List do
			if value.userId == p4.userId then
				table.insert(List1, value)
			end
		end
		for i = 1, #List1 - 50 + 1 do
			local Value = List1[i]
			local Replay = Value.replay
			
			if Replay ~= nil then
				Value.replay = nil
				Count1 += 1
				Flag = false
				Replay:cancel()
			end
			local FoundIndex: number? = table.find(List, Value)
			local Flag1 = nil
			
			if FoundIndex == nil then
				Flag1 = false
			else
				table.remove(List, FoundIndex)
				pendingSignal(Value.fullKey).set(nil)
				Flag1 = true
			end
			if Flag1 then
				settle(Value, "dropped", "overflow")
			end
		end
		table.insert(List, p4)
		pendingSignal(p4.fullKey).set({ body = p4.body, enqueuedAt = p4.enqueuedAt })
		report("queued", p4, nil)
	end
	
	local function send(Spec, Key, p5, p6, p7)
		-- upvalues: BuildRequestModule (upval), p1 (copy), UserId (ref), Callback (copy), List (copy), Count1 (ref), Flag (ref), pendingSignal (copy), Count (ref), Tbl1 (copy), Flag1 (ref), v1 (ref), enqueue (copy), PromiseModule (upval)
		local function fetchNow()
			-- upvalues: BuildRequestModule (upval), p5 (copy), p6 (copy), p7 (copy), p1 (upval)
			return BuildRequestModule.sendRequest(p5, p6, p7, p1)
		end
		
		local UserId1 = UserId
		
		if not Callback() or UserId1 == nil then
			return fetchNow()
		end
		local Text: string = `{UserId1}\n{Spec.name}\n{Key}`
		
		for _, value in table.clone(List) do
			if value.fullKey == Text then
				local Replay = value.replay
				
				if Replay ~= nil then
					value.replay = nil
					Count1 += 1
					Flag = false
					Replay:cancel()
				end
				local FoundIndex: number? = table.find(List, value)
				
				if FoundIndex ~= nil then
					table.remove(List, FoundIndex)
					pendingSignal(value.fullKey).set(nil)
				end
			end
		end
		Count += 1
		local Count2: number = Count
		Tbl1[Text] = Count2
		local SendRequestResult, SendRequestResult2 = BuildRequestModule.sendRequest(p5, p6, p7, p1)
		
		local function _()
			-- upvalues: Tbl1 (upval), Text (copy), Count2 (copy)
			if Tbl1[Text] == Count2 then
				Tbl1[Text] = nil
			end
		end
		
		return SendRequestResult:andThen(function(Result)
			-- upvalues: Tbl1 (upval), Text (copy), Count2 (copy)
			if Tbl1[Text] == Count2 then
				Tbl1[Text] = nil
			end
			return Result
		end):catch(function(Tbl)
			-- upvalues: Tbl1 (upval), Text (copy), Count2 (copy), UserId1 (copy), UserId (upval), Flag1 (upval), v1 (upval), enqueue (upval), Spec (copy), Key (copy), BuildRequestModule (upval), p5 (copy), p6 (copy), p7 (copy), p1 (upval), PromiseModule (upval)
			local IsEntryMatch = Tbl1[Text] == Count2
			
			if Tbl1[Text] == Count2 then
				Tbl1[Text] = nil
			end
			if UserId1 == UserId and not Flag1 and IsEntryMatch and v1 ~= "connected" and (type(Tbl) == "table" and (Tbl.response == nil and Tbl.responseCode == nil)) then
				enqueue({
					replay = nil,
					spec = Spec,
					key = Key,
					fullKey = Text,
					body = BuildRequestModule.buildFetchOptions(p5, p6, p7).body,
					enqueuedAt = p1.clock.now(),
					userId = UserId1,
					resend = function()
						-- upvalues: BuildRequestModule (upval), p5 (upval), p6 (upval), p7 (upval), p1 (upval)
						return (BuildRequestModule.sendRequest(p5, p6, p7, p1))
					end
				})
				local Copy = table.clone(Tbl)
				Copy.queued = true
				
				return PromiseModule.reject(Copy)
			else
				return PromiseModule.reject(Tbl)
			end
		end), SendRequestResult2
	end
	
	local List1 = {}
	table.insert(List1, ObserveUserModule(p1.identity, function(UserId1)
		-- upvalues: UserId (ref), Signal2 (copy), Flag1 (ref), List (copy), Count1 (ref), Flag (ref), pendingSignal (copy), settle (copy)
		UserId = UserId1
		Signal2(UserId1)
		
		return function()
			-- upvalues: UserId (upval), Signal2 (upval), Flag1 (upval), List (upval), UserId1 (copy), Count1 (upval), Flag (upval), pendingSignal (upval), settle (upval)
			UserId = nil
			Signal2(nil)
			
			if Flag1 then return end
			for _, value in table.clone(List) do
				if value.userId == UserId1 then
					local Replay = value.replay
					
					if Replay ~= nil then
						value.replay = nil
						Count1 += 1
						Flag = false
						Replay:cancel()
					end
					if value.spec.isKept ~= true then
						local Replay1 = value.replay
						
						if Replay1 ~= nil then
							value.replay = nil
							Count1 += 1
							Flag = false
							Replay1:cancel()
						end
						local FoundIndex: number? = table.find(List, value)
						local Flag2 = nil
						
						if FoundIndex == nil then
							Flag2 = false
						else
							table.remove(List, FoundIndex)
							pendingSignal(value.fullKey).set(nil)
							Flag2 = true
						end
						if Flag2 then
							settle(value, "dropped", "signedOut")
						end
					end
				end
			end
		end
	end))
	table.insert(List1, p2.observeNetwork(function(p8)
		-- upvalues: v1 (ref), Flag (ref), Flag1 (ref), Callback (copy), UserId (ref), nextEntry (copy), Count1 (ref), List (copy), pendingSignal (copy), settle (copy)
		v1 = p8
		
		if p8 == "connected" and not Flag and not Flag1 and Callback() then
			if UserId == nil then return end
			Flag = true
			
			local function step()
				-- upvalues: nextEntry (upval), Flag1 (upval), Flag (upval), Count1 (upval), List (upval), pendingSignal (upval), settle (upval), step (copy)
				local Value = nextEntry()
				
				if Value == nil or Flag1 then
					Flag = false
					
					return
				else
					local Count = Count1
					local ResendResult = Value.resend()
					Value.replay = ResendResult
					ResendResult:andThen(function()
						-- upvalues: Count (copy), Count1 (upval), Value (copy), List (upval), pendingSignal (upval), settle (upval), step (upval)
						if Count ~= Count1 then return end
						Value.replay = nil
						local FoundIndex: number? = table.find(List, Value)
						local Flag = nil
						
						if FoundIndex == nil then
							Flag = false
						else
							table.remove(List, FoundIndex)
							pendingSignal(Value.fullKey).set(nil)
							Flag = true
						end
						if Flag then
							settle(Value, "sent", nil)
						end
						step()
					end, function(p9)
						-- upvalues: Count (copy), Count1 (upval), Value (copy), Flag (upval), List (upval), pendingSignal (upval), settle (upval), step (upval)
						if Count ~= Count1 then return end
						Value.replay = nil
						
						if type(p9) == "table" and (p9.response == nil and p9.responseCode == nil) then
							Flag = false
							
							return
						end
						local Replay = Value.replay
						
						if Replay ~= nil then
							Value.replay = nil
							Count1 += 1
							Flag = false
							Replay:cancel()
						end
						local FoundIndex: number? = table.find(List, Value)
						local Flag = nil
						
						if FoundIndex == nil then
							Flag = false
						else
							table.remove(List, FoundIndex)
							pendingSignal(Value.fullKey).set(nil)
							Flag = true
						end
						if Flag then
							settle(Value, "dropped", "rejected")
						end
						step()
					end)
				end
			end
			
			step()
		end
	end))
	table.insert(List1, p2.observeResume(drain))
	table.insert(List1, p2.observeReachable(drain))
	
	return {
		send = send,
		pending = function(p8, p9)
			-- upvalues: t1 (copy), SignalsModule (upval), Signal (copy), pendingSignal (copy)
			local Text: string = `{p8}\n{p9}`
			local Entry = t1[Text]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p10)
					-- upvalues: Signal (upval), pendingSignal (upval), p8 (copy), p9 (copy)
					local SignalResult = Signal(p10)
					
					return if SignalResult == nil then nil else pendingSignal(`{SignalResult}\n{p8}\n{p9}`).get(p10)
				end)
				t1[Text] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		observeSettled = function(Key, Value)
			-- upvalues: Tbl (copy)
			local Entry = Tbl[Key] or {}
			Tbl[Key] = Entry
			table.insert(Entry, Value)
			
			return function()
				-- upvalues: Entry (copy), Value (copy)
				local FoundIndex: number? = table.find(Entry, Value)
				
				if FoundIndex then
					table.remove(Entry, FoundIndex)
				end
			end
		end,
		dispose = function()
			-- upvalues: Flag1 (ref), List1 (copy), List (copy), Count1 (ref), Flag (ref), Tbl1 (copy), Tbl (copy)
			Flag1 = true
			
			for _, value in List1 do
				value()
			end
			for _, value1 in List do
				local Replay = value1.replay
				
				if Replay ~= nil then
					value1.replay = nil
					Count1 += 1
					Flag = false
					Replay:cancel()
				end
			end
			table.clear(List)
			table.clear(Tbl1)
			table.clear(Tbl)
		end
	}
end