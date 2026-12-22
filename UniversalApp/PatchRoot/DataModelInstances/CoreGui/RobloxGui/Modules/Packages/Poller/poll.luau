local Parent = script:FindFirstAncestor("Poller").Parent
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetAppActiveModule (copy), SignalsModule (copy)
	local Host = p1.host or GetRuntimeHostFunction()
	local RunFunction = p1.run
	local AppActiveModule = GetAppActiveModule()
	local Flag = false
	local v1 = nil
	local Flag1 = false
	local Flag2 = false
	local IntervalResult = 0
	local DelayResult: (() -> ())? = nil
	local DelayResult1: (() -> ())? = nil
	local Flag3 = false
	
	local function _()
		-- upvalues: DelayResult (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult1 (ref)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
	end
	
	local function startRepeat()
		-- upvalues: DelayResult1 (ref), Host (copy), IntervalResult (ref), RunFunction (copy), Flag2 (ref), Flag1 (ref), startRepeat (copy)
		if DelayResult1 then
			DelayResult1()
			DelayResult1 = nil
		end
		DelayResult1 = Host.clock.delay(IntervalResult, function()
			-- upvalues: DelayResult1 (upval), RunFunction (upval), Flag2 (upval), Flag1 (upval), startRepeat (upval)
			DelayResult1 = nil
			RunFunction()
			
			if Flag2 and Flag1 then
				startRepeat()
			end
		end)
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), Flag2 (ref), AppActiveModule (copy), IntervalResult (ref), DelayResult (ref), DelayResult1 (ref), Flag3 (ref), Flag (ref), Flag1 (ref), v1 (ref), Host (copy), RunFunction (copy), startRepeat (copy)
		local GateResult = p1.gate(p2)
		Flag2 = GateResult and AppActiveModule(p2)
		IntervalResult = p1.interval(p2)
		local KeyResult = if p1.key then p1.key(p2) else nil
		
		if Flag2 then
			local InitialDelay = p1.initialDelay or IntervalResult
			
			if Flag3 then
				Flag3 = false
				InitialDelay = 0
				Flag = false
			end
			if Flag and KeyResult == v1 then
				if Flag1 then
					if DelayResult1 then
						DelayResult1()
						DelayResult1 = nil
					end
					DelayResult1 = Host.clock.delay(IntervalResult, function()
						-- upvalues: DelayResult1 (upval), RunFunction (upval), Flag2 (upval), Flag1 (upval), startRepeat (upval)
						DelayResult1 = nil
						RunFunction()
						
						if Flag2 and Flag1 then
							startRepeat()
						end
					end)
				end
				return
			else
				if DelayResult then
					DelayResult()
					DelayResult = nil
				end
				if DelayResult1 then
					DelayResult1()
					DelayResult1 = nil
				end
				Flag = true
				v1 = KeyResult
				Flag1 = false
				DelayResult = Host.clock.delay(InitialDelay, function()
					-- upvalues: DelayResult (upval), Flag1 (upval), RunFunction (upval), Flag2 (upval), DelayResult1 (upval), Host (upval), IntervalResult (upval), startRepeat (upval)
					DelayResult = nil
					Flag1 = true
					RunFunction()
					
					if Flag2 then
						if DelayResult1 then
							DelayResult1()
							DelayResult1 = nil
						end
						DelayResult1 = Host.clock.delay(IntervalResult, function()
							-- upvalues: DelayResult1 (upval), RunFunction (upval), Flag2 (upval), Flag1 (upval), startRepeat (upval)
							DelayResult1 = nil
							RunFunction()
							
							if Flag2 and Flag1 then
								startRepeat()
							end
						end)
					end
				end)
				
				return
			end
		else
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
			Flag3 = GateResult and (Flag or Flag3)
			Flag = false
			Flag1 = false
		end
	end)
	
	return {
		reset = function()
			-- upvalues: Flag1 (ref), Flag2 (ref), DelayResult1 (ref), Host (copy), IntervalResult (ref), RunFunction (copy), startRepeat (copy)
			if Flag1 and Flag2 then
				if DelayResult1 then
					DelayResult1()
					DelayResult1 = nil
				end
				DelayResult1 = Host.clock.delay(IntervalResult, function()
					-- upvalues: DelayResult1 (upval), RunFunction (upval), Flag2 (upval), Flag1 (upval), startRepeat (upval)
					DelayResult1 = nil
					RunFunction()
					
					if Flag2 and Flag1 then
						startRepeat()
					end
				end)
			end
		end,
		stop = function()
			-- upvalues: Effect (copy), Flag2 (ref), Flag3 (ref), DelayResult (ref), DelayResult1 (ref)
			Effect()
			Flag2 = false
			Flag3 = false
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 then
				DelayResult1()
				DelayResult1 = nil
			end
		end
	}
end