local Parent = script:FindFirstAncestor("Data").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), PromiseModule (copy)
	return function(p2)
		-- upvalues: SignalsModule (upval), p1 (copy), PromiseModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ type = "idle" })
		local Record = p1.record
		local KeyResult = if Record then Record.key(p2) else ""
		
		if p1.guard then
			local DataResult = nil
			
			if Record then
				local Optimistic, Optimistic2 = Record.store.getOptimistic(KeyResult)
				DataResult = if Optimistic2 then nil else Optimistic.data(false)
			end
			local GuardResult = p1.guard(p2, DataResult)
			
			if GuardResult ~= nil then
				Signal2({ type = "error", rejection = GuardResult })
				local RejectResult = PromiseModule.reject(GuardResult)
				RejectResult:catch(function() end)
				
				return { promise = RejectResult, status = Signal }
			end
		end
		local Flag = false
		local v1 = nil
		
		if Record and p1.optimistic then
			local OptimisticResult, OptimisticResult2 = p1.optimistic(p2, (Record.store.getOptimistic(KeyResult).data(false)))
			v1 = OptimisticResult2
			
			if OptimisticResult ~= nil then
				Record.store.setMutation(KeyResult, OptimisticResult)
				Flag = true
			end
		end
		Signal2({ type = "pending" })
		local Promise = p1.send(p2):andThen(function(Result)
			-- upvalues: Record (copy), Flag (ref), KeyResult (copy), p1 (upval), p2 (copy), Signal2 (copy)
			if Record then
				if Flag then
					Record.store.commitMutation(KeyResult)
				end
				if p1.onSuccess then
					local OnSuccessResult = p1.onSuccess(p2, Record.store.get(KeyResult).data(false))
					
					if OnSuccessResult ~= nil then
						Record.store.update(KeyResult, OnSuccessResult, false)
					end
				end
			end
			if p1.afterSuccess then
				for _, value in p1.afterSuccess do
					value(p2, Result)
				end
			end
			Signal2({
				type = "success",
				record = if Record then Record.store.get(KeyResult).data(false) else nil
			})
			
			return Result
		end, function(Err)
			-- upvalues: Flag (ref), Record (copy), KeyResult (copy), p1 (upval), v1 (ref), Signal2 (copy), PromiseModule (upval)
			if Flag and Record then
				Record.store.clearMutation(KeyResult)
			end
			Signal2({
				type = "error",
				rejection = if p1.onFailure then p1.onFailure(Err, v1) else nil,
				err = Err
			})
			
			return PromiseModule.reject(Err)
		end)
		Promise:catch(function() end)
		
		return { promise = Promise, status = Signal }
	end
end