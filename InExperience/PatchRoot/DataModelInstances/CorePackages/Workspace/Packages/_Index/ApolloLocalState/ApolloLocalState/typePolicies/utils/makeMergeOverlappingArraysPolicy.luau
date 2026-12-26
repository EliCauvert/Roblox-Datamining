-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

return function(p1)
	return function(_, p2, p3, p4)
		-- upvalues: p1 (copy)
		local Tbl = p2 or {}
		local p5 = p3 or {}
		
		if #p5 == 0 then
			return Tbl
		end
		if #Tbl == 0 then
			return p5
		end
		local T = {}
		local Copy = table.clone(Tbl)
		
		for i, Value in Copy do
			local Field = p4:readField(p1, Value)
			
			if Field then
				T[Field] = i
			end
		end
		for _, Value1 in p5 do
			local Field = p4:readField(p1, Value1)
			
			if Field and T[Field] then
				local Entry = T[Field]
				Copy[Entry] = p4:mergeObjects(Copy[Entry], Value1)
			else
				table.insert(Copy, Value1)
			end
		end
		return Copy
	end
end