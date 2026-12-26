-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Count = 0

return {
	create = function(Callback, p1)
		-- upvalues: Count (ref)
		local Tbl = {}
		local Message: string = `{p1}: keys must be strings`
		local Message1: string = `{p1}: setItem must preserve the existing key`
		
		local function resolve(p2, p3) --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Callback (copy), Count (upval), Message (copy)
			local CallbackResult = nil
			if Callback == nil then
				Count += 1
				CallbackResult = `view-recycler:{Count}`
			else
				CallbackResult = Callback(p2, p3)
			end
			assert(type(CallbackResult) == "string", Message)
			
			return CallbackResult
		end
		
		return {
			claim = function(p2, p3)
				-- upvalues: Callback (copy), Count (upval), Message (copy), Tbl (ref), p1 (copy)
				local CallbackResult = nil
				if Callback == nil then
					Count += 1
					CallbackResult = `view-recycler:{Count}`
				else
					CallbackResult = Callback(p2, p3)
				end
				assert(type(CallbackResult) == "string", Message)
				
				if Tbl[CallbackResult] ~= nil then
					assert(false, `{p1}: duplicate key "{CallbackResult}"`)
				end
				Tbl[CallbackResult] = true
				
				return CallbackResult
			end,
			assertPreserved = function(p2, p3, p4)
				-- upvalues: Callback (copy), Count (upval), Message (copy), Message1 (copy), resolve (copy)
				if Callback ~= nil then
					assert(resolve(p3, p4) == p2, Message1)
				end
			end,
			release = function(Key)
				-- upvalues: Tbl (ref), p1 (copy)
				if Tbl[Key] == nil then
					assert(false, `{p1}: cannot release missing key "{Key}"`)
				end
				Tbl[Key] = nil
			end,
			adopt = function(Key)
				-- upvalues: Tbl (ref)
				Tbl[Key] = true
			end,
			replace = function(RecyclerName, p2, p3)
				-- upvalues: Callback (copy), Count (upval), Message (copy), Tbl (ref), p1 (copy)
				local CallbackResult = nil
				if Callback == nil then
					Count += 1
					CallbackResult = `view-recycler:{Count}`
				else
					CallbackResult = Callback(p2, p3)
				end
				assert(type(CallbackResult) == "string", Message)
				
				if Tbl[RecyclerName] == nil then
					assert(false, `{p1}: cannot replace missing key "{RecyclerName}"`)
				end
				if CallbackResult ~= RecyclerName and Tbl[CallbackResult] ~= nil then
					assert(false, `{p1}: duplicate key "{CallbackResult}"`)
				end
				if CallbackResult ~= RecyclerName then
					Tbl[RecyclerName] = nil
					Tbl[CallbackResult] = true
				end
				return CallbackResult
			end,
			rebuild = function(List)
				-- upvalues: Callback (copy), Count (upval), Message (copy), p1 (copy), Tbl (ref)
				local Buffer = table.create(#List)
				local T = {}
				
				for i, Value in List do
					local CallbackResult = nil
					if Callback == nil then
						Count += 1
						CallbackResult = `view-recycler:{Count}`
					else
						CallbackResult = Callback(Value, i)
					end
					assert(type(CallbackResult) == "string", Message)
					
					if T[CallbackResult] ~= nil then
						assert(false, `{p1}: duplicate key "{CallbackResult}"`)
					end
					Buffer[i] = CallbackResult
					T[CallbackResult] = true
				end
				Tbl = T
				
				return Buffer
			end,
			clear = function()
				-- upvalues: Tbl (ref)
				Tbl = {}
			end,
			snapshot = function()
				-- upvalues: Tbl (ref)
				return table.clone(Tbl)
			end,
			restore = function(Tbl1)
				-- upvalues: Tbl (ref)
				Tbl = table.clone(Tbl1)
			end
		}
	end,
	generatedKey = function(): string
		-- upvalues: Count (ref)
		Count += 1
		
		return `view-recycler:{Count}`
	end
}