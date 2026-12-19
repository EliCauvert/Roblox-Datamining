local Parent = script:FindFirstAncestor("Data").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ObserveIdentityModule = require(script.Parent.observeIdentity)
local Data = require(Parent.Host.createLogger)("Data")
local DataStatus = require(script.Parent.DataStatus).DataStatus

local function _(p1, p2)
	-- upvalues: Data (copy)
	local Key = if p2 then p2.key else nil
	Data.error(tostring(p1), if Key == nil then nil else { key = Key })
end

return function(p1, p2)
	-- upvalues: RuntimeHostModule (copy), HostFlagsModule (copy), SignalsModule (copy), DataStatus (copy), Data (copy), PromiseModule (copy), ObserveIdentityModule (copy), SignalsExperimentalModule (copy)
	local P2 = p1 or RuntimeHostModule.getRuntimeHost()
	local P3 = p2 or {}
	local TimeToLiveSec = P3.timeToLiveSec or HostFlagsModule(P2).FIntLuaAppDefaultDataTtlSec
	local FailedTimeToLiveSec = P3.failedTimeToLiveSec or HostFlagsModule(P2).FIntLuaAppDefaultFailedDataTtlSec
	local RequestTimeoutSec = P3.requestTimeoutSec or 30
	local Clock = P2.clock
	local t = {}
	local T = {}
	local t1 = {}
	local t2 = {}
	local Tbl = {}
	local T1 = {}
	local Count = 0
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	local function getEntry(Key)
		-- upvalues: t (ref), SignalsModule (upval), DataStatus (upval)
		local Entry = t[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local Signal1, Signal2_1 = SignalsModule.createSignal(DataStatus.NotReady)
			local Signal3, Signal2_2 = SignalsModule.createSignal(false)
			local config = {
				updatedAt = nil,
				expiresAt = nil,
				freshAt = nil,
				data = Signal,
				setData = Signal2,
				status = Signal1,
				setStatus = Signal2_1,
				isRecovered = Signal3,
				setRecovered = Signal2_2
			}
			Entry = config
			t[Key] = config
		end
		return Entry
	end
	
	local function _(p3, p4)
		p3.setData(function()
			-- upvalues: p4 (copy)
			return p4
		end)
	end
	
	local function peek(Key, StaleTimeSec): boolean
		-- upvalues: t (ref), DataStatus (upval), Clock (copy)
		local Entry = t[Key]
		
		if Entry == nil then
			return true
		end
		local DataResult = Entry.data(false)
		local StatusResult = Entry.status(false)
		
		if StaleTimeSec == nil or StatusResult == DataStatus.Failed or Entry.isRecovered(false) then
			local ExpiresAt = Entry.expiresAt
			
			return ExpiresAt == nil or Clock.now() >= ExpiresAt or not (DataResult ~= nil or StatusResult == DataStatus.Failed)
		else
			return not (DataResult ~= nil and (Entry.freshAt ~= nil and Clock.now() - Entry.freshAt < StaleTimeSec))
		end
	end
	
	local _ = function(Key, p3, p4)
		-- upvalues: Data (upval)
		if p3.onSettled then
			local Success, Result = pcall(p3.onSettled, p4)
			
			if not Success then
				local config = { stage = "onSettled", key = Key }
				local Key1 = if config then config.key else nil
				Data.error(tostring(Result), if Key1 == nil then nil else { key = Key1 })
			end
		end
	end
	
	local function start(Key, Request, Lane, Callback3)
		-- upvalues: Count (ref), P2 (copy), Data (upval), PromiseModule (upval), t2 (ref), Tbl (ref), ObserveIdentityModule (upval), Clock (copy), TimeToLiveSec (copy), SignalsExperimentalModule (upval), DataStatus (upval), getEntry (copy), FailedTimeToLiveSec (copy), RequestTimeoutSec (copy), SignalsModule (upval)
		local Count1 = Count
		local UserIdResult = P2.identity.userId(false)
		local Callback2: (() -> ())? = nil
		local Flag = false
		local Callback1: (() -> ())? = nil
		local v1 = nil
		local Flag1 = false
		local Flag2 = false
		
		local function reportStale(StreamFrame)
			-- upvalues: Flag2 (ref), Request (copy), Key (copy), Data (upval)
			if Flag2 then return end
			Flag2 = true
			
			if Request.onStale then
				local Success, Result = pcall(Request.onStale, StreamFrame)
				
				if not Success then
					local config = { stage = "onStale", key = Key }
					local Key1 = if config then config.key else nil
					Data.error(tostring(Result), if Key1 == nil then nil else { key = Key1 })
				end
			end
		end
		
		local Callback = nil
		local Callback4 = nil
		local NewPromise = PromiseModule.new(function(p3, p4)
			-- upvalues: Callback (ref), Callback4 (ref)
			Callback = p3
			Callback4 = p4
		end)
		NewPromise:catch(function() end)
		local v2 = nil
		
		local function _()
			-- upvalues: t2 (upval), Key (copy), v2 (ref), Tbl (upval), Callback1 (ref), Callback2 (ref)
			if t2[Key] == v2 then
				t2[Key] = nil
			end
			Tbl[v2] = nil
			
			if Callback1 then
				Callback1()
				Callback1 = nil
			end
			if Callback2 then
				Callback2()
				Callback2 = nil
			end
		end
		
		v2 = {
			key = Key,
			request = Request,
			promise = NewPromise,
			drop = function(Promise, p3)
				-- upvalues: Flag (ref), t2 (upval), Key (copy), v2 (ref), Tbl (upval), Callback1 (ref), Callback2 (ref), v1 (ref), reportStale (copy), Flag1 (ref), Callback (ref)
				if Flag then return end
				Flag = true
				
				if t2[Key] == v2 then
					t2[Key] = nil
				end
				Tbl[v2] = nil
				
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
				if Callback2 then
					Callback2()
					Callback2 = nil
				end
				if v1 then
					v1:cancel()
				end
				if p3 then
					reportStale(if Flag1 then "streamFrame" else "response")
				end
				Callback(Promise)
			end
		}
		
		local function isCurrentIdentity(): boolean
			-- upvalues: Count1 (copy), Count (upval), ObserveIdentityModule (upval), UserIdResult (ref), P2 (upval)
			return Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none"
		end
		
		local _ = function()
			-- upvalues: Count1 (copy), Count (upval), ObserveIdentityModule (upval), UserIdResult (ref), P2 (upval), Callback3 (copy)
			return Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3())
		end
		
		local function write(p3, p4)
			-- upvalues: Lane (copy), Clock (upval), TimeToLiveSec (upval), SignalsExperimentalModule (upval), DataStatus (upval)
			if Lane == nil then
				local NowResult = Clock.now()
				p3.expiresAt = NowResult + TimeToLiveSec
				p3.freshAt = NowResult
				SignalsExperimentalModule.batch(function()
					-- upvalues: p3 (copy), p4 (copy), DataStatus (upval), NowResult (copy)
					p3.setData(function()
						-- upvalues: p4 (copy)
						return p4
					end)
					p3.setStatus(DataStatus.Ready)
					p3.setRecovered(false)
					p3.updatedAt = NowResult
				end)
				
				return
			else
				p3.setData(function()
					-- upvalues: p4 (copy)
					return p4
				end)
			end
		end
		
		local function publish(p3)
			-- upvalues: Flag (ref), Flag1 (ref), getEntry (upval), Key (copy), Count1 (copy), Count (upval), ObserveIdentityModule (upval), UserIdResult (ref), P2 (upval), reportStale (copy), Callback3 (copy), Request (copy), write (copy)
			if Flag then
				return true, nil
			end
			Flag1 = true
			local Entry = getEntry(Key)
			
			if Count1 ~= Count or ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) ~= "none" then
				reportStale("streamFrame")
				
				return true, Entry.data(false)
			elseif Callback3 and not Callback3() then
				return true, Entry.data(false)
			else
				local Success, Result = pcall(Request.apply, p3, Entry.data(false))
				
				if Success then
					write(Entry, Result)
					
					return true, Result
				else
					return false, Result
				end
			end
		end
		
		local function fail(Err)
			-- upvalues: Key (copy), Lane (copy), Data (upval), getEntry (upval), Request (copy), SignalsExperimentalModule (upval), DataStatus (upval), Clock (upval), FailedTimeToLiveSec (upval), Callback (ref), Callback4 (ref)
			local config = { key = Key, lane = Lane }
			local Key1 = if config then config.key else nil
			Data.error(tostring(Err), if Key1 == nil then nil else { key = Key1 })
			local Entry = getEntry(Key)
			local DataResult = Entry.data(false)
			
			if Lane == nil and Request.recover then
				local Value = DataResult
				
				if Value == nil then
					local Success, Result = pcall(Request.recover, Err)
					
					if Success then
						Value = Result
					else
						local config1 = { stage = "recover", key = Key }
						local Key2 = if config1 then config1.key else nil
						Data.error(tostring(Result), if Key2 == nil then nil else { key = Key2 })
					end
				end
				if Value ~= nil then
					SignalsExperimentalModule.batch(function()
						-- upvalues: Entry (copy), Value (ref), DataStatus (upval)
						local Value1 = Value
						Entry.setData(function()
							-- upvalues: Value1 (copy)
							return Value1
						end)
						Entry.setStatus(DataStatus.Ready)
						Entry.setRecovered(true)
					end)
					Entry.expiresAt = Clock.now() + FailedTimeToLiveSec
					Entry.freshAt = nil
					local config2 = {
						isOk = false,
						isRecovered = true,
						value = Value,
						err = Err
					}
					
					if Request.onSettled then
						local Success1, Result1 = pcall(Request.onSettled, config2)
						
						if not Success1 then
							local config3 = { stage = "onSettled", key = Key }
							local Key3 = if config3 then config3.key else nil
							Data.error(tostring(Result1), if Key3 == nil then nil else { key = Key3 })
						end
					end
					Callback(Value)
					
					return
				end
			end
			if Lane == nil and (not Request.keepStatusOnFailure or not Request.keepStatusOnFailure()) then
				Entry.setStatus(DataStatus.Failed)
				Entry.expiresAt = Clock.now() + FailedTimeToLiveSec
			end
			local Key4 = Key
			local config4 = { isOk = false, isRecovered = false, err = Err }
			
			if Request.onSettled then
				local Success2, Result2 = pcall(Request.onSettled, config4)
				
				if not Success2 then
					local config5 = { stage = "onSettled", key = Key4 }
					local Key5 = if config5 then config5.key else nil
					Data.error(tostring(Result2), if Key5 == nil then nil else { key = Key5 })
				end
			end
			Callback4(Err)
		end
		
		local function finish(IsOk, Raw, p3)
			-- upvalues: Flag (ref), t2 (upval), Key (copy), v2 (ref), Tbl (upval), Callback1 (ref), Callback2 (ref), Count1 (copy), Count (upval), ObserveIdentityModule (upval), UserIdResult (ref), P2 (upval), Callback3 (copy), reportStale (copy), Lane (copy), Request (copy), Data (upval), Callback (ref), fail (copy), getEntry (upval), write (copy)
			if Flag then return end
			Flag = true
			
			if t2[Key] == v2 then
				t2[Key] = nil
			end
			Tbl[v2] = nil
			
			if Callback1 then
				Callback1()
				Callback1 = nil
			end
			if Callback2 then
				Callback2()
				Callback2 = nil
			end
			if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
				if not IsOk then
					fail(Raw)
					
					return
				end
				local Entry = getEntry(Key)
				local Success1, Result1 = pcall(Request.apply, Raw, Entry.data(false))
				
				if not Success1 then
					fail(Result1)
					
					return
				end
				if Lane ~= nil and Result1 ~= nil and (Count1 ~= Count or ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) ~= "none") then
					reportStale("cacheCommit")
					Callback(nil)
					
					return
				end
				if Lane == nil or Result1 ~= nil then
					write(Entry, Result1)
					local config = {
						isOk = true,
						isRecovered = false,
						value = Result1,
						raw = Raw
					}
					
					if Request.onSettled then
						local Success3, Result3 = pcall(Request.onSettled, config)
						
						if not Success3 then
							local config1 = { stage = "onSettled", key = Key }
							local Key3 = if config1 then config1.key else nil
							Data.error(tostring(Result3), if Key3 == nil then nil else { key = Key3 })
						end
					end
					Callback(Result1)
					
					return
				else
					local config1 = { isOk = true, isRecovered = false, raw = Raw }
					
					if Request.onSettled then
						local Success2, Result2 = pcall(Request.onSettled, config1)
						
						if not Success2 then
							local config2 = { stage = "onSettled", key = Key }
							local Key2 = if config2 then config2.key else nil
							Data.error(tostring(Result2), if Key2 == nil then nil else { key = Key2 })
						end
					end
					Callback(nil)
					
					return
				end
			else
				if p3 and (Count1 ~= Count or ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) ~= "none") then
					reportStale("response")
				elseif Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
					local config = {
						isRecovered = false,
						isDropped = true,
						isOk = IsOk,
						err = if IsOk then nil else Raw
					}
					
					if Request.onSettled then
						local Success, Result = pcall(Request.onSettled, config)
						
						if not Success then
							local config3 = { stage = "onSettled", key = Key }
							local Key1 = if config3 then config3.key else nil
							Data.error(tostring(Result), if Key1 == nil then nil else { key = Key1 })
						end
					end
				end
				Callback(nil)
			end
		end
		
		if Lane == nil then
			t2[Key] = v2
			local Entry = getEntry(Key)
			
			if Entry.status(false) == DataStatus.Failed then
				Entry.setStatus(DataStatus.NotReady)
			end
		else
			Tbl[v2] = true
		end
		local function begin()
			-- upvalues: UserIdResult (ref), P2 (upval), Request (copy), RequestTimeoutSec (upval), Clock (upval), Flag (ref), v1 (ref), t2 (upval), Key (copy), v2 (ref), Tbl (upval), Callback1 (ref), Callback2 (ref), Count1 (copy), Count (upval), ObserveIdentityModule (upval), Callback3 (copy), Lane (copy), Data (upval), Callback (ref), fail (copy), publish (copy), isCurrentIdentity (copy), PromiseModule (upval), finish (copy), reportStale (copy)
			UserIdResult = P2.identity.userId(false)
			local Flag1 = false
			local RequestTimeoutSec1 = Request.requestTimeoutSec or RequestTimeoutSec
			local DelayResult = Clock.delay(RequestTimeoutSec1, function()
				-- upvalues: Flag1 (ref), Flag (upval), v1 (upval), RequestTimeoutSec1 (copy), t2 (upval), Key (upval), v2 (upval), Tbl (upval), Callback1 (upval), Callback2 (upval), Count1 (upval), Count (upval), ObserveIdentityModule (upval), UserIdResult (upval), P2 (upval), Callback3 (upval), Lane (upval), Request (upval), Data (upval), Callback (upval), fail (upval)
				Flag1 = true
				
				if not Flag and v1 then
					v1:cancel()
				end
				local Message: string = `No response after {RequestTimeoutSec1} sec`
				
				if Flag then return end
				Flag = true
				
				if t2[Key] == v2 then
					t2[Key] = nil
				end
				Tbl[v2] = nil
				
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
				if Callback2 then
					Callback2()
					Callback2 = nil
				end
				if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
					fail(Message)
					
					return
				end
				if Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
					local config = {
						isOk = false,
						isRecovered = false,
						isDropped = true,
						err = Message
					}
					
					if Request.onSettled then
						local Success, Result = pcall(Request.onSettled, config)
						
						if not Success then
							local config1 = { stage = "onSettled", key = Key }
							local Key1 = if config1 then config1.key else nil
							Data.error(tostring(Result), if Key1 == nil then nil else { key = Key1 })
						end
					end
				end
				Callback(nil)
			end)
			
			if not Flag1 then
				Callback1 = DelayResult
			end
			local Success, Result = pcall(Request.send, { publish = publish, isCurrent = isCurrentIdentity })
			
			if Success then
				if not PromiseModule.is(Result) then
					if not Flag then
						Flag = true
						
						if t2[Key] == v2 then
							t2[Key] = nil
						end
						Tbl[v2] = nil
						
						if Callback1 then
							Callback1()
							Callback1 = nil
						end
						if Callback2 then
							Callback2()
							Callback2 = nil
						end
						if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
							fail("QueryRequest.send must return a Promise")
						else
							if Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
								local config = {
									isOk = false,
									err = "QueryRequest.send must return a Promise",
									isRecovered = false,
									isDropped = true
								}
								
								if Request.onSettled then
									local Success2, Result2 = pcall(Request.onSettled, config)
									
									if not Success2 then
										local config1 = { stage = "onSettled", key = Key }
										local Key2 = if config1 then config1.key else nil
										Data.error(tostring(Result2), if Key2 == nil then nil else { key = Key2 })
									end
								end
							end
							Callback(nil)
						end
					end
				elseif not Flag then
					v1 = Result
					Result:andThen(function(Result)
						-- upvalues: finish (upval)
						finish(true, Result, true)
					end, function(Err)
						-- upvalues: Flag (upval), t2 (upval), Key (upval), v2 (upval), Tbl (upval), Callback1 (upval), Callback2 (upval), Count1 (upval), Count (upval), ObserveIdentityModule (upval), UserIdResult (upval), P2 (upval), Callback3 (upval), reportStale (upval), Lane (upval), Request (upval), Data (upval), Callback (upval), fail (upval)
						if Flag then return end
						Flag = true
						
						if t2[Key] == v2 then
							t2[Key] = nil
						end
						Tbl[v2] = nil
						
						if Callback1 then
							Callback1()
							Callback1 = nil
						end
						if Callback2 then
							Callback2()
							Callback2 = nil
						end
						if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
							fail(Err)
							
							return
						end
						if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" then
							if Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
								local config = {
									isOk = false,
									isRecovered = false,
									isDropped = true,
									err = Err
								}
								
								if Request.onSettled then
									local Success, Result = pcall(Request.onSettled, config)
									
									if not Success then
										local config1 = { stage = "onSettled", key = Key }
										local Key1 = if config1 then config1.key else nil
										Data.error(tostring(Result), if Key1 == nil then nil else { key = Key1 })
									end
								end
							end
						else
							reportStale("response")
						end
						Callback(nil)
					end)
				end
			elseif not Flag then
				Flag = true
				
				if t2[Key] == v2 then
					t2[Key] = nil
				end
				Tbl[v2] = nil
				
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
				if Callback2 then
					Callback2()
					Callback2 = nil
				end
				if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
					fail(Result)
				else
					if Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
						local config = {
							isOk = false,
							isRecovered = false,
							isDropped = true,
							err = Result
						}
						
						if Request.onSettled then
							local Success1, Result1 = pcall(Request.onSettled, config)
							
							if not Success1 then
								local config2 = { stage = "onSettled", key = Key }
								local Key1 = if config2 then config2.key else nil
								Data.error(tostring(Result1), if Key1 == nil then nil else { key = Key1 })
							end
						end
					end
					Callback(nil)
				end
			end
		end
		
		local WaitUntil = Request.waitUntil
		
		if Request.userScoped and UserIdResult == nil or WaitUntil then
			local Flag3 = false
			Callback2 = SignalsModule.createEffect(function(p3)
				-- upvalues: Flag3 (ref), Request (copy), P2 (upval), WaitUntil (copy), begin (copy), Key (copy), Flag (ref), t2 (upval), v2 (ref), Tbl (upval), Callback1 (ref), Callback2 (ref), Count1 (copy), Count (upval), ObserveIdentityModule (upval), UserIdResult (ref), Callback3 (copy), Lane (copy), Data (upval), Callback (ref), fail (copy)
				if Flag3 or Request.userScoped and P2.identity.userId(p3) == nil then return end
				local Failed = "ready"
				
				if WaitUntil then
					local Success, Result = pcall(WaitUntil, p3)
					Failed = if Success then Result else "failed"
				end
				if Failed == "waiting" then return end
				Flag3 = true
				
				if Failed == "ready" then
					begin()
					
					return
				end
				local Message: string = `{Key}: the send's wait failed`
				
				if Flag then return end
				Flag = true
				
				if t2[Key] == v2 then
					t2[Key] = nil
				end
				Tbl[v2] = nil
				
				if Callback1 then
					Callback1()
					Callback1 = nil
				end
				if Callback2 then
					Callback2()
					Callback2 = nil
				end
				if Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none" and (Callback3 == nil or Callback3()) then
					fail(Message)
					
					return
				end
				if Lane == nil and (Count1 == Count and ObserveIdentityModule.identityTransition("clear", UserIdResult, P2.identity.userId(false)) == "none") then
					local config = {
						isOk = false,
						isRecovered = false,
						isDropped = true,
						err = Message
					}
					
					if Request.onSettled then
						local Success1, Result1 = pcall(Request.onSettled, config)
						
						if not Success1 then
							local config1 = { stage = "onSettled", key = Key }
							local Key1 = if config1 then config1.key else nil
							Data.error(tostring(Result1), if Key1 == nil then nil else { key = Key1 })
						end
					end
				end
				Callback(nil)
			end)
			
			if Flag and Callback2 then
				Callback2()
				Callback2 = nil
			end
		else
			begin()
		end
		return v2
	end
	
	local function fetchIfNeeded(Key, Request, p3)
		-- upvalues: T (ref), t2 (ref), start (copy), peek (copy), PromiseModule (upval), getEntry (copy)
		T[Key] = Request
		local Entry = t2[Key]
		
		if not Entry then
			local IsShouldForce: boolean = p3 ~= nil and p3.shouldForce == true
			local StaleTimeSec = if p3 then p3.staleTimeSec else nil
			
			return if IsShouldForce or peek(Key, StaleTimeSec) then start(Key, Request, nil, if p3 then p3.isApplicable else nil).promise else PromiseModule.resolve(getEntry(Key).data(false))
		end
		local KeepStatusOnFailureFunction = Entry.request.keepStatusOnFailure
		
		if p3 and p3.shouldSupersede and KeepStatusOnFailureFunction and KeepStatusOnFailureFunction() then
			t2[Key] = nil
			local StartResult = start(Key, Request)
			Entry.drop(StartResult.promise)
			
			return StartResult.promise
		else
			return Entry.promise
		end
	end
	
	local function refresh(Key, Cause)
		-- upvalues: t1 (ref), PromiseModule (upval), T (ref), fetchIfNeeded (copy), Data (upval)
		local Entry = t1[Key]
		
		if Entry then
			return PromiseModule.try(Entry, Cause)
		end
		local Entry1 = T[Key]
		
		if Entry1 then
			return fetchIfNeeded(Key, Entry1, { shouldForce = true })
		else
			local config = { key = Key, cause = Cause }
			local Key1 = if config then config.key else nil
			Data.error(tostring(`refresh for {Key} with no handler or request`), if Key1 == nil then nil else { key = Key1 })
			
			return PromiseModule.resolve(nil)
		end
	end
	
	local function dropAll(p3)
		-- upvalues: t2 (ref), Tbl (ref)
		local List = {}
		
		for _, value in t2 do
			table.insert(List, value)
		end
		for i in Tbl do
			table.insert(List, i)
		end
		t2 = {}
		Tbl = {}
		
		for _, value1 in List do
			value1.drop(nil, p3)
		end
	end
	
	local Clear = ObserveIdentityModule.observeIdentity(P2.identity, "clear", {
		fence = function()
			-- upvalues: Count (ref), dropAll (copy)
			Count += 1
			dropAll(true)
		end,
		clear = function()
			-- upvalues: T (ref), T1 (ref), SignalsExperimentalModule (upval), t (ref), DataStatus (upval)
			T = {}
			T1 = {}
			SignalsExperimentalModule.batch(function()
				-- upvalues: t (upval), DataStatus (upval)
				for _, value in t do
					value.setData(nil)
					value.setStatus(DataStatus.NotReady)
					value.updatedAt = nil
					value.setRecovered(false)
					value.expiresAt = nil
					value.freshAt = nil
				end
			end)
		end,
		fenced = function()
			-- upvalues: Signal2 (copy), Count (ref)
			Signal2(Count)
		end
	})
	
	return {
		peek = peek,
		isInFlight = function(p4): boolean
			-- upvalues: t2 (ref)
			return t2[p4] ~= nil
		end,
		fetchIfNeeded = fetchIfNeeded,
		fetchLatest = function(Lane, Key, Request, Callback)
			-- upvalues: T1 (ref), start (copy)
			local v1 = (T1[Lane] or 0) + 1
			T1[Lane] = v1
			
			return start(Key, Request, Lane, function()
				-- upvalues: T1 (upval), Lane (copy), v1 (copy), Callback (copy)
				return T1[Lane] == v1 and Callback()
			end).promise
		end,
		refetch = function(Key)
			-- upvalues: T (ref), t2 (ref), start (copy)
			local Entry = T[Key]
			
			if Entry == nil then return end
			local Entry1 = t2[Key]
			t2[Key] = nil
			local StartResult = start(Key, Entry)
			
			if Entry1 then
				Entry1.drop(StartResult.promise)
			end
		end,
		entry = function(Key)
			-- upvalues: getEntry (copy), Clock (copy), SignalsExperimentalModule (upval), DataStatus (upval), TimeToLiveSec (copy), t1 (ref), refresh (copy)
			local Entry = getEntry(Key)
			
			return {
				data = Entry.data,
				write = function(p4)
					-- upvalues: Clock (upval), SignalsExperimentalModule (upval), Entry (copy), DataStatus (upval), TimeToLiveSec (upval)
					local NowResult = Clock.now()
					SignalsExperimentalModule.batch(function()
						-- upvalues: Entry (upval), p4 (copy), DataStatus (upval), NowResult (copy)
						Entry.setData(function()
							-- upvalues: p4 (copy)
							return p4
						end)
						Entry.setStatus(DataStatus.Ready)
						Entry.setRecovered(false)
						Entry.updatedAt = NowResult
					end)
					Entry.expiresAt = NowResult + TimeToLiveSec
					Entry.freshAt = NowResult
				end,
				replaceData = function(p4)
					-- upvalues: Entry (copy)
					Entry.setData(function()
						-- upvalues: p4 (copy)
						return p4
					end)
				end,
				setRefreshHandler = function(p4)
					-- upvalues: t1 (upval), Key (copy)
					t1[Key] = p4
				end,
				refresh = function(Cause)
					-- upvalues: refresh (upval), Key (copy)
					return (refresh(Key, Cause))
				end
			}
		end,
		status = function(p4)
			-- upvalues: getEntry (copy)
			return getEntry(p4).status
		end,
		updatedAt = function(p4)
			-- upvalues: getEntry (copy)
			return getEntry(p4).updatedAt
		end,
		recovered = function(p4)
			-- upvalues: getEntry (copy)
			return getEntry(p4).isRecovered
		end,
		release = function(Key)
			-- upvalues: t2 (ref), Tbl (ref), T (ref), t1 (ref), t (ref)
			local Entry = t2[Key]
			
			if Entry then
				Entry.drop(nil)
			end
			for i in table.clone(Tbl) do
				if i.key == Key then
					i.drop(nil)
				end
			end
			T[Key] = nil
			t1[Key] = nil
			t[Key] = nil
		end,
		generation = Signal,
		dispose = function()
			-- upvalues: Clear (ref), Count (ref), dropAll (copy), t (ref), T (ref), t1 (ref), T1 (ref)
			if Clear then
				Clear()
				Clear = nil
			end
			Count += 1
			dropAll()
			t = {}
			T = {}
			t1 = {}
			T1 = {}
		end
	}
end