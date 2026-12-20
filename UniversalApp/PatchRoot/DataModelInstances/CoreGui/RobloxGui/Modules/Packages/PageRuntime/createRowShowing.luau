local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return {
	createRowShowing = function(Callback)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		
		return {
			assignment = Callback,
			committed = Signal,
			setCommitted = Signal2,
			showing = SignalsModule.createComputed(function(p1): boolean
				-- upvalues: Callback (copy), Signal (copy)
				local CallbackResult = Callback(p1)
				
				return CallbackResult ~= nil and CallbackResult.value == Signal(p1)
			end)
		}
	end,
	holdWhileShowing = function(p1, RowShowing, Callback)
		-- upvalues: SignalsModule (copy)
		local v1 = nil
		local MountResult: (() -> ())? = nil
		
		local function _()
			-- upvalues: MountResult (ref), v1 (ref)
			if MountResult ~= nil then
				MountResult()
			end
			v1 = nil
			MountResult = nil
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: RowShowing (copy), Callback (copy), v1 (ref), MountResult (ref), p1 (copy)
			local CommittedResult = RowShowing.committed(p2)
			local CallbackResult = if RowShowing.showing(p2) and CommittedResult ~= nil then Callback(CommittedResult) else nil
			
			if CallbackResult == nil and v1 ~= nil then
				local AssignmentResult = RowShowing.assignment(p2)
				
				if AssignmentResult ~= nil and Callback(AssignmentResult.value) == v1 then
					CallbackResult = v1
				end
			end
			if CallbackResult == v1 then return end
			if MountResult ~= nil then
				MountResult()
			end
			v1 = nil
			MountResult = nil
			
			if CallbackResult ~= nil then
				v1 = CallbackResult
				MountResult = p1.mount(CallbackResult)
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), MountResult (ref), v1 (ref)
			Effect()
			
			if MountResult ~= nil then
				MountResult()
			end
			v1 = nil
			MountResult = nil
		end
	end
}