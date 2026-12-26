-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local function resolveCapacity(A: number): number? --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	if A == nil then
		return 256
	elseif A == math.huge then
		return nil
	else
		assert(type(A) == "number" and (A >= 0 and A < math.huge) and A % 1 == 0, "Layout.measured: detachedMeasurementCapacity must be zero, a positive integer, or math.huge")
		
		return A
	end
end

return {
	new = function(A: number)
		-- upvalues: resolveCapacity (copy)
		local ResolveCapacityResult: number? = resolveCapacity(A)
		local T = {}
		local Next = nil
		local Previous = nil
		local Count = 0
		
		local function unlink(Next1) --[[ Line: 40 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Next (ref), Previous (ref)
			if Next1.previous == nil then
				Next = Next1.next
			else
				Next1.previous.next = Next1.next
			end
			if Next1.next == nil then
				Previous = Next1.previous
			else
				Next1.next.previous = Next1.previous
			end
			Next1.previous = nil
			Next1.next = nil
		end
		
		local function append(p1) --[[ Line: 55 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Previous (ref), Next (ref)
			p1.previous = Previous
			
			if Previous == nil then
				Next = p1
			else
				Previous.next = p1
			end
			Previous = p1
		end
		
		return {
			put = function(Key, Value)
				-- upvalues: ResolveCapacityResult (copy), T (copy), Next (ref), Previous (ref), Count (ref), unlink (copy), append (copy)
				if ResolveCapacityResult == 0 then return end
				local Entry = T[Key]
				
				if Entry == nil then
					local Data = { previous = nil, next = nil, key = Key, value = Value }
					T[Key] = Data
					append(Data)
					Count += 1
					
					if ResolveCapacityResult ~= nil and ResolveCapacityResult < Count then
						local Next1 = Next
						unlink(Next1)
						T[Next1.key] = nil
						Count -= 1
					end
				else
					Entry.value = Value
					unlink(Entry)
					append(Entry)
				end
			end,
			take = function(Key)
				-- upvalues: T (copy), Next (ref), Previous (ref), Count (ref), unlink (copy)
				local Entry = T[Key]
				
				if Entry == nil then
					return nil
				end
				unlink(Entry)
				T[Key] = nil
				Count -= 1
				
				return Entry.value
			end
		}
	end
}