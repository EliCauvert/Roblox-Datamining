-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.3ms ]]

local _ = require(script:FindFirstAncestor("CustomForms").Form.CustomFormSelection)

local function isId(FieldId): boolean --[[ Line: 19 | Recovered 7 calls inlined by the compiler ]]
	return type(FieldId) == "string" and #FieldId > 0
end

local function isOptionalText(Description): boolean --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	return Description == nil or type(Description) == "string"
end

local function isArray(Fields): boolean
	if type(Fields) ~= "table" then
		return false
	end
	local Count = 0
	
	for Field in Fields do
		if type(Field) ~= "number" or Field < 1 or Field % 1 ~= 0 then
			return false
		end
		Count += 1
	end
	for i = 1, Count do
		if Fields[i] == nil then
			return false
		end
	end
	return true
end

local function listOrEmpty(Answers) --[[ Line: 47 | Recovered 4 calls inlined by the compiler ]]
	return if Answers == nil then {} else Answers
end

local function fieldType(FieldType) --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	return if FieldType == 1 or FieldType == "CUSTOM_FORM_FIELD_TYPE_RADIO" then "Radio" elseif FieldType == 2 or FieldType == "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then "Checkbox" else nil
end

local function indexFields(p1)
	local T = {}
	
	for _, Section in p1.sections do
		for _, Field in Section.fields do
			T[Field.fieldId] = Field
		end
	end
	return T
end

local function hasOption(p2, OptionId): boolean
	for _, Option in p2.options do
		if Option.optionId == OptionId then
			return true
		end
	end
	return false
end

local function readCount(Text): string?
	if type(Text) ~= "number" then
		if type(Text) == "string" and string.match(Text, "^%d+$") then
			local Replaced = string.gsub(Text, "^0+", "")
			
			if Replaced == "" then
				Replaced = "0"
			end
			if #Replaced < 19 or #Replaced == 19 and Replaced <= "9223372036854775807" then
				return Replaced
			end
		end
		return nil
	elseif Text < 0 or Text > 9007199254740991 or Text % 1 ~= 0 then
		return nil
	else
		return string.format("%.0f", Text)
	end
end

return {
	readDefinition = function(p3)
		-- upvalues: isArray (copy), isId (copy), isOptionalText (copy), fieldType (copy)
		if type(p3) == "table" then
			local FormId = p3.formId
			
			if isId(FormId) and isArray(p3.sections) then
				local Title = p3.title
				
				if isOptionalText(Title) then
					local Description = p3.description
					
					if isOptionalText(Description) then
						local Sections = {}
						local T = {}
						local T1 = {}
						local Count = 0
						
						for _, Section in p3.sections do
							if type(Section) == "table" then
								local Id = Section.id
								
								if isId(Id) and not T[Section.id] then
									local Header = Section.header
									
									if Header ~= nil and type(Header) ~= "string" or not isArray(Section.fields) then
										return nil
									end
									T[Section.id] = true
									local Fields = {}
									
									for _, Field in Section.fields do
										if type(Field) == "table" then
											local FieldId = Field.fieldId
											
											if isId(FieldId) and not T1[Field.fieldId] then
												local FieldType = Field.fieldType
												local FieldTypeResult = fieldType(FieldType)
												
												if not FieldTypeResult then
													return nil, true
												end
												local Label = Field.label
												
												if Label ~= nil and type(Label) ~= "string" or not isArray(Field.options) or #Field.options == 0 then
													return nil
												end
												T1[Field.fieldId] = true
												Count += 1
												local Options = {}
												local T2 = {}
												
												for _, Option in Field.options do
													if type(Option) == "table" then
														local OptionId = Option.optionId
														
														if isId(OptionId) and not T2[Option.optionId] then
															if type(Option.label) ~= "string" then
																return nil
															end
															T2[Option.optionId] = true
															table.insert(Options, { optionId = Option.optionId, label = Option.label })
															continue
														end
													end
													return nil
												end
												table.insert(Fields, {
													fieldId = Field.fieldId,
													fieldType = FieldTypeResult,
													label = Field.label,
													options = Options
												})
												continue
											end
										end
										return nil
									end
									table.insert(Sections, {
										id = Section.id,
										header = Section.header,
										fields = Fields
									})
									continue
								end
							end
							return nil
						end
						return if Count == 0 then nil else {
							formId = p3.formId,
							title = p3.title,
							description = p3.description,
							sections = Sections
						}
					end
				end
				return nil
			end
		end
		return nil
	end,
	readResponse = function(p4, p5)
		-- upvalues: isArray (copy), indexFields (copy), listOrEmpty (copy), isId (copy)
		if type(p4) ~= "table" then
			return nil
		end
		local Answers = p4.answers
		local ListOrEmptyResult = listOrEmpty(Answers)
		
		if not isArray(ListOrEmptyResult) then
			return nil
		end
		local IndexFieldsResult = indexFields(p5)
		local T = {}
		local Flag = nil
		
		for _, Value in ListOrEmptyResult do
			if type(Value) == "table" then
				local FieldId = Value.fieldId
				
				if isId(FieldId) and not T[Value.fieldId] then
					local IndexFieldsResultEntry = IndexFieldsResult[Value.fieldId]
					
					if not IndexFieldsResultEntry or not isArray(Value.optionIds) or #Value.optionIds == 0 then
						return nil
					end
					if IndexFieldsResultEntry.fieldType == "Radio" and #Value.optionIds ~= 1 then
						return nil
					end
					local T1 = {}
					
					for _, OptionId in Value.optionIds do
						if type(OptionId) ~= "string" or #OptionId <= 0 then
							return nil
						end
						Flag = false
						
						for _, Option in IndexFieldsResultEntry.options do
							if Option.optionId == OptionId then
								Flag = true
								break
							end
						end
						if not Flag or T1[OptionId] then
							return nil
						end
						T1[OptionId] = true
					end
					T[Value.fieldId] = T1
					continue
				end
			end
			return nil
		end
		return T
	end,
	readResults = function(p6, p7)
		-- upvalues: isArray (copy), readCount (copy), indexFields (copy), listOrEmpty (copy), isId (copy)
		if type(p6) ~= "table" then
			return nil
		end
		local FieldResults = p6.fieldResults
		local ListOrEmptyResult = listOrEmpty(FieldResults)
		
		if not isArray(ListOrEmptyResult) then
			return nil
		end
		local Count = readCount(if p6.totalResponses == nil then 0 else p6.totalResponses)
		
		if not Count then
			return nil
		end
		local IndexFieldsResult = indexFields(p7)
		local Data = { totalResponses = Count, fields = {} }
		local Flag = nil
		
		for _, Value in ListOrEmptyResult do
			if type(Value) == "table" then
				local FieldId = Value.fieldId
				
				if isId(FieldId) then
					local IndexFieldsResultEntry = IndexFieldsResult[Value.fieldId]
					local OptionResults = Value.optionResults
					local ListOrEmptyResult1 = listOrEmpty(OptionResults)
					
					if not IndexFieldsResultEntry or Data.fields[Value.fieldId] or not isArray(ListOrEmptyResult1) then
						return nil
					end
					local T = {}
					
					for _, Value1 in ListOrEmptyResult1 do
						if type(Value1) == "table" then
							local OptionId = Value1.optionId
							
							if isId(OptionId) then
								local OptionId1 = Value1.optionId
								Flag = false
								
								for _, Option in IndexFieldsResultEntry.options do
									if Option.optionId == OptionId1 then
										Flag = true
										break
									end
								end
								if Flag then
									local Count1 = readCount(if Value1.voteCount == nil then 0 else Value1.voteCount)
									local Percentage = if Value1.percentage == nil then 0 else Value1.percentage
									
									if not Count1 or T[Value1.optionId] or type(Percentage) ~= "number" then
										return nil
									end
									if Percentage < 0 or Percentage > 100 or Percentage % 1 ~= 0 then
										return nil
									end
									T[Value1.optionId] = { voteCount = Count1, percentage = Percentage }
									continue
								end
							end
						end
						return nil
					end
					for _, Option1 in IndexFieldsResultEntry.options do
						if not T[Option1.optionId] then
							T[Option1.optionId] = { voteCount = "0", percentage = 0 }
						end
					end
					Data.fields[Value.fieldId] = T
					continue
				end
			end
			return nil
		end
		return Data
	end,
	readErrors = function(p8, p9, p10)
		-- upvalues: isArray (copy), indexFields (copy), listOrEmpty (copy)
		local Config = { fields = {}, form = {} }
		
		if p8 == nil then
			return Config
		end
		local ListOrEmptyResult = nil
		if type(p8) == "table" then
			local Errors = p8.errors
			ListOrEmptyResult = listOrEmpty(Errors)
		else
			ListOrEmptyResult = nil
		end
		if not isArray(ListOrEmptyResult) then
			table.insert(Config.form, p10)
			
			return Config
		end
		local IndexFieldsResult = indexFields(p9)
		
		for _, Value in ListOrEmptyResult do
			local Message = if type(Value) == "table" and type(Value.message) == "string" and Value.message ~= "" then Value.message else p10
			local FieldId = if type(Value) == "table" then Value.fieldId else nil
			
			if type(FieldId) == "string" and IndexFieldsResult[FieldId] then
				local Field = Config.fields[FieldId] or {}
				table.insert(Field, Message)
				Config.fields[FieldId] = Field
			else
				table.insert(Config.form, Message)
			end
		end
		return Config
	end
}