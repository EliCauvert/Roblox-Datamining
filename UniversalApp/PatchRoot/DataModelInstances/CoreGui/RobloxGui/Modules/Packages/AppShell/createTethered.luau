local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)
local ReportShellErrorModule = require(script.Parent.reportShellError)

return function(p1)
	-- upvalues: SignalsModule (copy), ReportShellErrorModule (copy)
	local TopKeyFunction = p1.topKey
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal (copy), TopKeyFunction (copy)
		local SignalResult = Signal(p2)
		
		return if SignalResult == nil or SignalResult.topKey ~= TopKeyFunction(p2) then nil else SignalResult.key
	end)
	
	return {
		openKey = Computed,
		topKey = TopKeyFunction,
		open = function(Key, p2)
			-- upvalues: Signal2 (copy), TopKeyFunction (copy)
			Signal2({
				key = Key,
				topKey = TopKeyFunction(false),
				onBackClose = if p2 then p2.onBackClose else nil
			})
		end,
		close = function(p2): boolean
			-- upvalues: Computed (copy), Signal2 (copy)
			if Computed(false) == p2 then
				Signal2(nil)
				
				return true
			else
				return false
			end
		end,
		toggle = function(Key, p2)
			-- upvalues: Computed (copy), Signal2 (copy), TopKeyFunction (copy)
			local Flag = nil
			if Computed(false) == Key then
				Signal2(nil)
				Flag = true
			else
				Flag = false
			end
			if not Flag then
				Signal2({
					key = Key,
					topKey = TopKeyFunction(false),
					onBackClose = if p2 then p2.onBackClose else nil
				})
			end
		end
	}, {
		closeOnBack = function(): boolean
			-- upvalues: Computed (copy), Signal (copy), Signal2 (copy), ReportShellErrorModule (upval)
			local ComputedResult = Computed(false)
			local SignalResult = Signal(false)
			
			if ComputedResult == nil or SignalResult == nil then
				return false
			end
			Signal2(nil)
			local OnBackClose = SignalResult.onBackClose
			
			if OnBackClose then
				local Success, Result = pcall(OnBackClose)
				
				if not Success then
					ReportShellErrorModule(Result, {
						source = "AppShell",
						handler = "tetheredBack",
						key = ComputedResult
					})
				end
			end
			return true
		end,
		destroy = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal (copy), TopKeyFunction (copy), Signal2 (copy)
			local SignalResult = Signal(p2)
			
			if SignalResult ~= nil and SignalResult.topKey ~= TopKeyFunction(p2) then
				Signal2(nil)
			end
		end)
	}
end