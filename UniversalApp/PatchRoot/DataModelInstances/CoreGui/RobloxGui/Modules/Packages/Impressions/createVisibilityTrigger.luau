local SignalsModule = require(script:FindFirstAncestor("Impressions").Parent.Signals)
local AcquireVisibilityScanModule = require(script.Parent.acquireVisibilityScan)
local ImpressionsConstantsModule = require(script.Parent.ImpressionsConstants)

return function(p1)
	-- upvalues: AcquireVisibilityScanModule (copy), ImpressionsConstantsModule (copy), SignalsModule (copy)
	local AcquireVisibilityScanModuleResult = AcquireVisibilityScanModule({
		contentBounds = p1.contentBounds,
		paneBounds = p1.paneBounds,
		container = p1.container,
		shouldRespectClipAncestors = p1.shouldRespectClipAncestors,
		timing = {
			intervalSec = ImpressionsConstantsModule.SCAN_INTERVAL_SEC
		},
		clock = p1.clock
	})
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Flag = false
	
	local function v7() end
	
	local function setVisible(p2)
		-- upvalues: Signal (copy), Signal2 (copy), p1 (copy), v7 (ref)
		if p2 == Signal(false) then return end
		Signal2(p2)
		
		if p2 then
			if p1.onEnter then
				p1.onEnter()
			end
			if p1.isOnce then
				v7()
				
				return
			end
		elseif p1.onExit then
			p1.onExit()
		end
	end
	
	local RegisterResult = AcquireVisibilityScanModuleResult.register({
		collect = function()
			-- upvalues: p1 (copy)
			local TargetResult = p1.target(false)
			
			return if TargetResult == nil or not TargetResult.Visible or TargetResult.AbsoluteSize.X == 0 or TargetResult.AbsoluteSize.Y == 0 then {} else { TargetResult }
		end,
		onScanned = function(p2)
			-- upvalues: setVisible (copy)
			setVisible(#p2 > 0)
		end
	}, p1.requests)
	local TargetResult = p1.target(false)
	
	if TargetResult ~= nil then
		RegisterResult.requestAfterLayout()
	end
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), TargetResult (ref), Signal (copy), Signal2 (copy), RegisterResult (copy)
		local TargetResult1 = p1.target(p2)
		
		if TargetResult1 == TargetResult then return end
		TargetResult = TargetResult1
		
		if Signal(false) ~= false then
			Signal2(false)
			
			if p1.onExit then
				p1.onExit()
			end
		end
		RegisterResult.requestAfterLayout()
	end)
	
	v7 = function()
		-- upvalues: Flag (ref), Effect (copy), RegisterResult (copy)
		if not Flag then
			Flag = true
			Effect()
			RegisterResult.remove()
			
			return
		end
	end
	
	return {
		isVisible = Signal,
		destroy = function()
			-- upvalues: v7 (ref)
			v7()
		end
	}
end