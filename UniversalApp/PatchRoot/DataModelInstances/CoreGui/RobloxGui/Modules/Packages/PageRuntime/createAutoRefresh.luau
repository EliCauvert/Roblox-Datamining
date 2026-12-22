local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local Clock = p1.clock
	local IntervalSec = p1.intervalSec
	local NowResult = nil
	local DelayResult: (() -> ())? = nil
	local Flag = false
	
	local function _()
		-- upvalues: DelayResult (ref)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
	end
	
	local function v7() end
	
	local function attempt()
		-- upvalues: NowResult (ref), Clock (copy), p1 (copy), Flag (ref), v7 (ref)
		NowResult = Clock.now()
		
		if p1.isInFlight() then
			v7()
			
			return
		else
			p1.refresh("auto", p1.input):catch(function() end):finally(function()
				-- upvalues: Flag (upval), v7 (upval)
				if not Flag then
					v7()
				end
			end)
		end
	end
	
	v7 = function()
		-- upvalues: DelayResult (ref), p1 (copy), Flag (ref), NowResult (ref), IntervalSec (copy), Clock (copy), attempt (copy)
		if DelayResult then
			DelayResult()
			DelayResult = nil
		end
		local UpdatedAtResult = p1.updatedAt()
		
		if Flag or UpdatedAtResult == nil or not p1.isActive(false) then return end
		local UpdatedAtResult1 = UpdatedAtResult
		
		if NowResult ~= nil and UpdatedAtResult1 < NowResult then
			UpdatedAtResult1 = NowResult
		end
		local UpdatedAtResultDelta = UpdatedAtResult1 + IntervalSec - Clock.now()
		
		if UpdatedAtResultDelta <= 0 then
			attempt()
			
			return
		else
			DelayResult = Clock.delay(UpdatedAtResultDelta, function()
				-- upvalues: DelayResult (upval), attempt (upval)
				DelayResult = nil
				attempt()
			end)
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v7 (ref)
		p1.isActive(p2)
		p1.track(p2)
		v7()
	end)
	
	return {
		dispose = function()
			-- upvalues: Flag (ref), Effect (copy), DelayResult (ref)
			Flag = true
			Effect()
			
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
		end
	}
end