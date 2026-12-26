-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Config = {
	Radio = "CUSTOM_FORM_FIELD_TYPE_RADIO",
	Checkbox = "CUSTOM_FORM_FIELD_TYPE_CHECKBOX"
}

local function list(p1)
	return if type(p1) == "table" then p1 else {}
end

local function toDefinition(Form_id, Form)
	-- upvalues: Config (copy)
	local Sections = {}
	local List = {}
	local FormSpecs = if type(Form) == "table" then Form.formSpecs else nil
	local Sections1 = if type(FormSpecs) == "table" then FormSpecs.sections else nil
	
	for _, Value in if type(Sections1) == "table" then Sections1 else {} do
		local Fields = {}
		local FieldSpecs = Value.fieldSpecs
		
		for _, Value1 in if type(FieldSpecs) == "table" then FieldSpecs else {} do
			local Options = {}
			local Options1 = Value1.options
			
			for _, Value2 in if type(Options1) == "table" then Options1 else {} do
				table.insert(Options, { option_id = Value2.optionId, label = Value2.label })
			end
			local Data = {
				field_id = Value1.fieldId,
				field_type = Config[Value1.type],
				label = Value1.label,
				options = Options
			}
			table.insert(Fields, Data)
			table.insert(List, Data)
		end
		table.insert(Sections, { id = Value.id, header = Value.header, fields = Fields })
	end
	return {
		form_id = Form_id,
		title = if type(Form) == "table" then Form.title else nil,
		description = if type(Form) == "table" then Form.description else nil,
		sections = Sections
	}, List
end

local function toResults(Results)
	if type(Results) ~= "table" then
		return nil
	end
	local Field_results = {}
	local FieldResults = Results.fieldResults
	
	for _, Value in if type(FieldResults) == "table" then FieldResults else {} do
		local Option_results = {}
		local OptionResults = Value.optionResults
		
		for _, Value1 in if type(OptionResults) == "table" then OptionResults else {} do
			table.insert(Option_results, {
				option_id = Value1.optionId,
				vote_count = Value1.voteCount,
				percentage = Value1.percentage
			})
		end
		table.insert(Field_results, {
			field_id = Value.fieldId,
			option_results = Option_results
		})
	end
	return {
		total_responses = Results.totalResponses,
		field_results = Field_results
	}
end

local function toViewerResponse(UserResponse, List)
	local Values = if type(UserResponse) == "table" then UserResponse.values else nil
	
	if type(Values) ~= "table" then
		return nil
	end
	local Answers = {}
	
	for _, Value1 in List do
		local Value = Values[Value1.field_id]
		
		if type(Value) == "table" then
			local T = {}
			
			if type(Value.choiceOptionId) == "string" then
				T[Value.choiceOptionId] = true
			end
			local MultiChoiceOptionIds = Value.multiChoiceOptionIds
			
			for _, Value2 in if type(MultiChoiceOptionIds) == "table" then MultiChoiceOptionIds else {} do
				T[Value2] = true
			end
			local Option_ids = {}
			
			for _, Option in Value1.options do
				if T[Option.option_id] then
					table.insert(Option_ids, Option.option_id)
				end
			end
			if #Option_ids > 0 then
				table.insert(Answers, { field_id = Value1.field_id, option_ids = Option_ids })
			end
		end
	end
	return { answers = Answers }
end

return function(Form_id, p1, p2)
	-- upvalues: toDefinition (copy), toViewerResponse (copy), toResults (copy)
	local Definition, Definition2 = toDefinition(Form_id, if type(p1) == "table" then p1.form else nil)
	
	return {
		form_definition = Definition,
		viewer_response = toViewerResponse(if type(p1) == "table" then p1.userResponse else nil, Definition2),
		results = toResults(if type(p1) == "table" then p1.results else nil),
		is_editable = if p2 then p2.is_editable else nil,
		disabled_message = if p2 then p2.disabled_message else nil
	}
end