return function(Callback)
	local Tbl = {}
	local Tbl1 = {}
	
	return table.freeze({
		register = function(Key, p1)
			-- upvalues: Tbl (copy), Tbl1 (copy)
			Tbl[Key] = p1
			Tbl1[Key] = nil
		end,
		registerAll = function(List)
			-- upvalues: Tbl (copy), Tbl1 (copy)
			for i, value in List do
				Tbl[i] = value
				Tbl1[i] = nil
			end
		end,
		get = function(Key)
			-- upvalues: Tbl1 (copy), Tbl (copy), Callback (copy)
			local Entry = Tbl1[Key]
			
			if Entry ~= nil then
				return Entry
			end
			local Entry1 = Tbl[Key]
			
			if Entry1 == nil then
				return nil
			else
				local CallbackResult = Callback(Entry1, Key)
				Tbl1[Key] = CallbackResult
				
				return CallbackResult
			end
		end,
		peek = function(p1)
			-- upvalues: Tbl (copy)
			return Tbl[p1]
		end,
		keys = function()
			-- upvalues: Tbl (copy)
			local List = {}
			
			for i in Tbl do
				table.insert(List, i)
			end
			table.sort(List)
			
			return List
		end,
		clear = function()
			-- upvalues: Tbl (copy), Tbl1 (copy)
			table.clear(Tbl)
			table.clear(Tbl1)
		end
	})
end