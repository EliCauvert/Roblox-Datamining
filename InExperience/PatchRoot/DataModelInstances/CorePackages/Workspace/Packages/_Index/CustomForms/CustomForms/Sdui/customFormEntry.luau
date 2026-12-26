-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script:FindFirstAncestor("CustomForms").Parent
local SduiInputDataUpdates = require(Parent.SduiSharedUtilities).SduiInputDataUpdates
local TutilsModule = require(Parent.tutils)
local FFlagCustomFormFindFeedEntryForms = require(Parent.SharedFlags).FFlagCustomFormFindFeedEntryForms

local function isForm(p1, FormId): boolean --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
	local CustomForm = p1.custom_form
	local FormDefinition = if type(CustomForm) == "table" then CustomForm.form_definition else nil
	
	return type(FormDefinition) == "table" and FormDefinition.form_id == FormId
end

local function asTable(InputData) --[[ Line: 21 | Recovered 13 calls inlined by the compiler ]]
	return if type(InputData) == "table" then InputData else nil
end

local function feedEntryInputData(p1)
	-- upvalues: asTable (copy)
	local AsTableResult = asTable(p1)
	local InputData = AsTableResult and AsTableResult.input_data
	local AsTableResult1 = asTable(InputData)
	local Kind = AsTableResult1 and AsTableResult1.kind
	local AsTableResult2 = asTable(Kind)
	local Value = AsTableResult2 and AsTableResult2.value
	
	return asTable(Value)
end

local function findFeedForm(EntryMap, FormId)
	-- upvalues: isForm (copy), asTable (copy)
	local AsTableResult = asTable(EntryMap)
	
	if AsTableResult == nil then
		return nil, nil
	end
	local AsTableResult1 = nil
	for i, Value in AsTableResult do
		local AsTableResult2 = asTable(Value)
		local InputData = AsTableResult2 and AsTableResult2.input_data
		local AsTableResult3 = asTable(InputData)
		local Kind = AsTableResult3 and AsTableResult3.kind
		local AsTableResult4 = asTable(Kind)
		local Value1 = AsTableResult4 and AsTableResult4.value
		AsTableResult1 = asTable(Value1)
		
		if AsTableResult1 then
			if isForm(AsTableResult1, FormId) then
				return i, AsTableResult1.custom_form
			end
		end
	end
	return nil, nil
end

local function replaceFeedForm(Tbl, FormId, Callback)
	-- upvalues: findFeedForm (copy), asTable (copy)
	local FeedForm, FeedForm2 = findFeedForm(Tbl, FormId)
	
	if FeedForm == nil or FeedForm2 == nil then
		return nil
	end
	local CallbackResult = Callback(FeedForm2)
	local FormDefinition = if type(CallbackResult) == "table" then CallbackResult.form_definition else nil
	
	if type(FormDefinition) == "table" and FormDefinition.form_id == FormId then
		local Entry = Tbl[FeedForm]
		local Copy = table.clone(asTable(Entry))
		local InputData = Copy.input_data
		local Copy1 = table.clone(asTable(InputData))
		local Kind = Copy1.kind
		local Copy2 = table.clone(asTable(Kind))
		local Value = Copy2.value
		local Copy3 = table.clone(asTable(Value))
		Copy3.custom_form = CallbackResult
		Copy2.value = Copy3
		Copy1.kind = Copy2
		Copy.input_data = Copy1
		local Copy4 = table.clone(Tbl)
		Copy4[FeedForm] = Copy
		
		return Copy4
	else
		return nil
	end
end

local function findForm(p1, FormId)
	-- upvalues: SduiInputDataUpdates (copy), FFlagCustomFormFindFeedEntryForms (copy), findFeedForm (copy), isForm (copy)
	local InputData = SduiInputDataUpdates.findInputData(p1, function(p2): boolean
		-- upvalues: FormId (copy), isForm (upval)
		return isForm(p2, FormId)
	end)
	
	if InputData then
		return InputData.custom_form
	end
	if FFlagCustomFormFindFeedEntryForms then
		local InputData1 = SduiInputDataUpdates.findInputData(p1, function(p2): boolean
			-- upvalues: findFeedForm (upval), FormId (copy)
			return findFeedForm(p2.entry_map, FormId) ~= nil
		end)
		
		if InputData1 then
			local _, FeedForm2 = findFeedForm(InputData1.entry_map, FormId)
			
			return FeedForm2
		end
	end
	return nil
end

return {
	isFormData = function(p1, FormId): boolean
		local FormDefinition = if type(p1) == "table" then p1.form_definition else nil
		
		return type(FormDefinition) == "table" and FormDefinition.form_id == FormId
	end,
	findForm = findForm,
	updateForm = function(p1, FormId, Callback: (any) -> any)
		-- upvalues: FFlagCustomFormFindFeedEntryForms (copy), findForm (copy), TutilsModule (copy), SduiInputDataUpdates (copy), findFeedForm (copy), replaceFeedForm (copy), isForm (copy)
		if FFlagCustomFormFindFeedEntryForms then
			local Form = findForm(p1, FormId)
			
			if Form == nil then
				return false
			end
			local CallbackResult = Callback(Form)
			local FormDefinition = if type(CallbackResult) == "table" then CallbackResult.form_definition else nil
			
			if type(FormDefinition) ~= "table" or FormDefinition.form_id ~= FormId then
				return false
			end
			if TutilsModule.deepEqual(CallbackResult, Form) then
				return true
			end
			Callback = function(_)
				-- upvalues: CallbackResult (copy)
				return CallbackResult
			end
		end
		local CustomForm = SduiInputDataUpdates.updateInputDataField(p1, function(p2): boolean
			-- upvalues: FormId (copy), isForm (upval)
			return isForm(p2, FormId)
		end, "custom_form", function(p2)
			-- upvalues: Callback (ref), FormId (copy)
			local CallbackResult = Callback(p2)
			local FormDefinition = if type(CallbackResult) == "table" then CallbackResult.form_definition else nil
			local IsFormIdMatch: boolean = type(FormDefinition) == "table" and FormDefinition.form_id == FormId
			
			return if IsFormIdMatch then CallbackResult else nil
		end)
		
		if CustomForm or not FFlagCustomFormFindFeedEntryForms then
			return CustomForm
		else
			return SduiInputDataUpdates.updateInputDataField(p1, function(p2): boolean
				-- upvalues: findFeedForm (upval), FormId (copy)
				return findFeedForm(p2.entry_map, FormId) ~= nil
			end, "entry_map", function(p2)
				-- upvalues: replaceFeedForm (upval), FormId (copy), Callback (ref)
				return (replaceFeedForm(p2, FormId, Callback))
			end)
		end
	end
}