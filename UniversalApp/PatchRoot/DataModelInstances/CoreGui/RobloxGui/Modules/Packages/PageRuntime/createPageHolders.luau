local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local List = {}
	local Frozens = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Effect = nil
	
	local function _()
		-- upvalues: Effect (ref), SignalsModule (upval), p1 (copy)
		local v1 = nil
		Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (upval), v1 (ref)
			local GenerationResult = p1.generation(p2)
			
			if v1 ~= nil and GenerationResult ~= v1 then
				p1.reload()
			end
			v1 = GenerationResult
		end)
	end
	
	local function changed()
		-- upvalues: Signal2 (copy), List (copy), Signal2_1 (copy), Frozens (copy), Effect (ref), SignalsModule (upval), p1 (copy)
		Signal2(#List)
		local Entry = List[#List]
		Signal2_1(if Entry then Frozens[Entry] else nil)
		
		if #List > 0 and Effect == nil then
			local v1 = nil
			Effect = SignalsModule.createEffect(function(p2)
				-- upvalues: p1 (upval), v1 (ref)
				local GenerationResult = p1.generation(p2)
				
				if v1 ~= nil and GenerationResult ~= v1 then
					p1.reload()
				end
				v1 = GenerationResult
			end)
			
			return
		end
		local v1 = #List
		
		if v1 == 0 then
			v1 = Effect
			
			if v1 ~= nil then
				local Effect1 = Effect
				v1 = nil
				Effect = v1
				v1 = Effect1
				v1()
			end
		end
	end
	
	local ReleaseHolds = {}
	
	return table.freeze({
		hold = function(Value, Scope): boolean
			-- upvalues: List (copy), Frozens (copy), p1 (copy), changed (copy), ReleaseHolds (copy)
			if table.find(List, Value) ~= nil then
				return false
			else
				table.insert(List, Value)
				Frozens[Value] = table.freeze({ key = Value, name = p1.name, scope = Scope })
				changed()
				local Flag = false
				
				local function releaseHold()
					-- upvalues: Flag (ref), ReleaseHolds (upval), Value (copy), List (upval), Frozens (upval), changed (upval), p1 (upval)
					if Flag then return end
					Flag = true
					ReleaseHolds[Value] = nil
					local FoundIndex: number? = table.find(List, Value)
					
					if FoundIndex == nil then return end
					table.remove(List, FoundIndex)
					Frozens[Value] = nil
					changed()
					
					if p1.onReleased then
						p1.onReleased(Value)
					end
				end
				
				ReleaseHolds[Value] = releaseHold
				Scope.onDispose(releaseHold)
				
				return true
			end
		end,
		release = function(p2): boolean
			-- upvalues: ReleaseHolds (copy)
			local ReleaseHold: () -> () = ReleaseHolds[p2]
			
			if ReleaseHold == nil then
				return false
			else
				ReleaseHold()
				
				return true
			end
		end,
		isHeld = function(Value): boolean
			-- upvalues: List (copy)
			return table.find(List, Value) ~= nil
		end,
		count = Signal,
		front = Signal1
	})
end