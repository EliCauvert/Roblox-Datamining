local _ = script:FindFirstAncestor("AppFocus").Parent

return function(p1, p2)
	local v1 = nil
	local DelayResult = nil
	local DelayResult1 = nil
	
	return {
		press = function()
			-- upvalues: v1 (ref), p1 (copy), p2 (copy), DelayResult (ref), DelayResult1 (ref)
			if v1 ~= nil then return end
			local NowResult = p1.now()
			v1 = NowResult
			local IntentSec = p2.intentSec
			local OnIntentFunction = p2.onIntent
			
			if IntentSec ~= nil and OnIntentFunction ~= nil then
				DelayResult = p1.delay(IntentSec, function()
					-- upvalues: DelayResult (upval), OnIntentFunction (copy)
					DelayResult = nil
					OnIntentFunction()
				end)
			end
			DelayResult1 = p1.delay(p2.holdSec, function()
				-- upvalues: DelayResult1 (upval), p2 (upval), DelayResult (upval), v1 (upval)
				DelayResult1 = nil
				p2.onComplete()
				
				if p2.shouldEndOnComplete then
					if DelayResult ~= nil then
						DelayResult()
						DelayResult = nil
					end
					if DelayResult1 ~= nil then
						DelayResult1()
						DelayResult1 = nil
					end
					if v1 ~= nil then
						v1 = nil
						p2.onHoldChanged(nil)
					end
				end
			end)
			p2.onHoldChanged(NowResult)
		end,
		release = function()
			-- upvalues: DelayResult (ref), DelayResult1 (ref), v1 (ref), p2 (copy)
			if DelayResult ~= nil then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 ~= nil then
				DelayResult1()
				DelayResult1 = nil
			end
			if v1 ~= nil then
				v1 = nil
				p2.onHoldChanged(nil)
			end
		end,
		cancelPending = function()
			-- upvalues: DelayResult (ref), DelayResult1 (ref)
			if DelayResult ~= nil then
				DelayResult()
				DelayResult = nil
			end
			if DelayResult1 ~= nil then
				DelayResult1()
				DelayResult1 = nil
			end
		end,
		isHolding = function(): boolean
			-- upvalues: v1 (ref)
			return v1 ~= nil
		end
	}
end