local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy)
	local GetTotalFunction = p1.getTotal
	local GetInitialRowCountFunction = p1.getInitialRowCount
	local Signal, Signal2 = SignalsModule.createSignal(if GetInitialRowCountFunction(false) == nil then GetTotalFunction(false) else math.min(math.max(0, (GetInitialRowCountFunction(false))), GetTotalFunction(false)))
	
	local function _(p2): number
		-- upvalues: p1 (copy)
		return (math.max(1, p1.getProgressiveFillRate(p2) or 1))
	end
	
	local function getVisibleCount(p2): number
		-- upvalues: GetTotalFunction (copy), GetInitialRowCountFunction (copy), Signal (copy)
		local Total: number = GetTotalFunction(p2)
		
		return if GetInitialRowCountFunction(p2) == nil then Total else math.min(Signal(p2), Total)
	end
	
	local function getIsFilling(p2): boolean
		-- upvalues: GetInitialRowCountFunction (copy), GetTotalFunction (copy), Signal (copy)
		local v1 = false
		
		if GetInitialRowCountFunction(p2) ~= nil then
			local Total: number = GetTotalFunction(p2)
			v1 = (if GetInitialRowCountFunction(p2) == nil then Total else math.min(Signal(p2), Total)) < GetTotalFunction(p2)
		end
		return v1
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), GetInitialRowCountFunction (copy), GetTotalFunction (copy), Signal (copy), Signal2 (copy), GetRuntimeHostFunction (upval)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval), GetInitialRowCountFunction (upval), GetTotalFunction (upval), Signal (upval)
			local Mounted = p1.getMounted(p3)
			local v1 = false
			
			if GetInitialRowCountFunction(p3) ~= nil then
				local Total: number = GetTotalFunction(p3)
				v1 = (if GetInitialRowCountFunction(p3) == nil then Total else math.min(Signal(p3), Total)) < GetTotalFunction(p3)
			end
			return Mounted, v1, math.max(1, p1.getProgressiveFillRate(p3) or 1), Signal(p3), p1.getProgressiveFillIntervalMs(p3)
		end, function(p3, p4, p5, _, p6: number)
			-- upvalues: Signal2 (upval), GetRuntimeHostFunction (upval)
			if not p3 or not p4 then
				return nil
			end
			local Flag = false
			
			local function advance()
				-- upvalues: Flag (ref), Signal2 (upval), p5 (copy)
				if not Flag then
					Signal2(function(p7)
						-- upvalues: p5 (upval)
						return p7 + p5
					end)
					
					return
				end
			end
			
			if p6 and p6 > 0 then
				GetRuntimeHostFunction().clock.delay(p6 / 1000, advance)
			else
				task.defer(advance)
			end
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		end)
	end)
	
	return {
		getVisibleCount = getVisibleCount,
		getIsFilling = getIsFilling
	}
end