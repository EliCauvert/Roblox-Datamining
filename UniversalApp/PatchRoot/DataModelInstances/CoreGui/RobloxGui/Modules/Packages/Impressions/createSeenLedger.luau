local function _(Text, Text1): string
	return Text .. "\n" .. Text1
end

return function()
	local t = {}
	local List = {}
	
	return {
		record = function(Text, Text1, ClearedVersion)
			-- upvalues: t (copy), List (copy)
			local Text2 = Text .. "\n" .. Text1
			local Entry = t[Text2]
			
			if Entry then
				return Entry
			end
			local config = { seen = {}, clearedVersion = ClearedVersion }
			t[Text2] = config
			table.insert(List, Text2)
			
			if #List > 1024 then
				t[table.remove(List, 1)] = nil
			end
			return config
		end,
		drop = function(Text, Text1)
			-- upvalues: t (copy), List (copy)
			local Text2 = Text .. "\n" .. Text1
			
			if t[Text2] == nil then return end
			t[Text2] = nil
			local FoundIndex: number? = table.find(List, Text2)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	}
end