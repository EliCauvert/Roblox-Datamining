local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local Idle, Idle2 = SignalsModule.createSignal("idle")
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Threshold = p1.threshold or 52
	local MinSpinSec = p1.minSpinSec or 1.3333333333333333
	local PullOffset = 0
	local Largest = 0
	local DelayResult = nil
	local Flag = false
	
	local function dispatch(p2)
		-- upvalues: Flag (ref), Idle (copy), p1 (copy), Idle2 (copy), DelayResult (ref), MinSpinSec (copy)
		if Flag or Idle(false) ~= "idle" then return end
		local NowResult = p1.clock.now()
		Idle2("refreshing")
		
		local function tweenBack()
			-- upvalues: DelayResult (upval), Flag (upval), Idle (upval), Idle2 (upval)
			DelayResult = nil
			
			if not Flag and Idle(false) == "refreshing" then
				Idle2("tweenBack")
				
				return
			end
		end
		
		local function settled()
			-- upvalues: Flag (upval), MinSpinSec (upval), p1 (upval), NowResult (copy), DelayResult (upval), Idle (upval), Idle2 (upval), tweenBack (copy)
			if Flag then return end
			local MinSpinSecDelta = MinSpinSec - (p1.clock.now() - NowResult)
			
			if MinSpinSecDelta <= 0 then
				DelayResult = nil
				
				if not Flag then
					if Idle(false) == "refreshing" then
						Idle2("tweenBack")
						
						return
					end
					return
				end
			else
				DelayResult = p1.clock.delay(MinSpinSecDelta, tweenBack)
			end
		end
		
		local Success, Result = pcall(p1.refresh, p2)
		
		if not Success then
			p1.reportError((tostring(Result)))
			
			if Flag then return end
			local MinSpinSecDelta = MinSpinSec - (p1.clock.now() - NowResult)
			
			if MinSpinSecDelta > 0 then
				DelayResult = p1.clock.delay(MinSpinSecDelta, tweenBack)
				
				return
			end
			DelayResult = nil
			
			if not Flag then
				if Idle(false) == "refreshing" then
					Idle2("tweenBack")
					
					return
				end
				return
			end
		elseif Result ~= nil and typeof(Result) == "table" and Result.andThen then
			Result:catch(function(Err)
				-- upvalues: p1 (upval)
				p1.reportError((tostring(Err)))
			end):finally(settled)
			
			return
		else
			if Flag then return end
			local MinSpinSecDelta = MinSpinSec - (p1.clock.now() - NowResult)
			
			if MinSpinSecDelta <= 0 then
				DelayResult = nil
				
				if not Flag then
					if Idle(false) == "refreshing" then
						Idle2("tweenBack")
						
						return
					end
					return
				end
			else
				DelayResult = p1.clock.delay(MinSpinSecDelta, tweenBack)
			end
		end
	end
	
	return {
		threshold = Threshold,
		getPhase = Idle,
		getIsTouching = Signal,
		dispatch = dispatch,
		setPullOffset = function(Value)
			-- upvalues: PullOffset (ref)
			PullOffset = Value
		end,
		touchBegan = function()
			-- upvalues: Largest (ref), Signal2 (copy)
			Largest += 1
			Signal2(true)
		end,
		touchEnded = function()
			-- upvalues: Largest (ref), Signal2 (copy), PullOffset (ref), Threshold (copy), Idle (copy), dispatch (copy)
			Largest = math.max(0, Largest - 1)
			Signal2(Largest > 0)
			
			if Largest == 0 and PullOffset < -Threshold and Idle(false) == "idle" then
				dispatch("pull")
			end
		end,
		tweenBackDone = function()
			-- upvalues: Idle (copy), Idle2 (copy)
			if Idle(false) == "tweenBack" then
				Idle2("idle")
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), DelayResult (ref)
			Flag = true
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
		end
	}
end