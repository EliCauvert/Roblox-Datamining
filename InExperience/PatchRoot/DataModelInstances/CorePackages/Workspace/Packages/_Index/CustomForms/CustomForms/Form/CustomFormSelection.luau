-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

return {
	selectOption = function(Tbl, p1, Key)
		local Copy = table.clone(Tbl)
		local T = if p1.fieldType == "Radio" then {} else table.clone(Tbl[p1.fieldId] or {})
		T[Key] = p1.fieldType == "Radio" or not T[Key]
		Copy[p1.fieldId] = T
		
		return Copy
	end,
	buildResponse = function(p1, p2)
		local Answers = {}
		local FieldIds = {}
		
		for _, Section in p1.sections do
			for _, Field in Section.fields do
				local OptionIds = {}
				
				for _, Option in Field.options do
					if (p2[Field.fieldId] or {})[Option.optionId] then
						table.insert(OptionIds, Option.optionId)
					end
				end
				if #OptionIds == 0 or Field.fieldType == "Radio" and #OptionIds ~= 1 then
					table.insert(FieldIds, Field.fieldId)
				end
				table.insert(Answers, { fieldId = Field.fieldId, optionIds = OptionIds })
			end
		end
		return if #FieldIds == 0 then { answers = Answers } else nil, FieldIds
	end,
	draftKey = function(p3): string
		local List = {}
		
		local function append(FieldId) --[[ Line: 51 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: List (copy)
			table.insert(List, `{#FieldId}:{FieldId}`)
		end
		
		append(p3.formId)
		append((tostring(#p3.sections)))
		
		for _, Section in p3.sections do
			append(Section.id)
			append((tostring(#Section.fields)))
			
			for _, Field in Section.fields do
				append(Field.fieldId)
				append(Field.fieldType)
				append((tostring(#Field.options)))
				
				for _, Option in Field.options do
					append(Option.optionId)
				end
			end
		end
		return table.concat(List, ":")
	end
}