-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local ReactModule = require(script:FindFirstAncestor("CustomForms").Parent.React)
local _ = require(script.Parent.CustomFormView)
local CustomFormSelectionModule = require(script.Parent.CustomFormSelection)

local function isPromise(Promise): boolean --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	return type(Promise) == "table" and type(Promise.andThen) == "function"
end

return function(p1)
	-- upvalues: ReactModule (copy), CustomFormSelectionModule (copy), isPromise (copy)
	local Definition = p1.definition
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(0)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current += 1
		end
	end, {})
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(0)
	local Response = p1.response
	local HasResponse = Response ~= nil
	local IsHasInvalidData = p1.hasInvalidData == true
	local IsIsSubmitting = p1.isSubmitting == true or UseStateResult4
	local UseStateResult6 = if Response == nil then UseStateResult else Response
	local Errors = p1.errors or { fields = {}, form = {} }
	local OnSubmitFunction = p1.onSubmit
	local IsFunction: boolean = p1.isEditable == true and (not IsIsSubmitting and (not HasResponse and (not IsHasInvalidData and type(OnSubmitFunction) == "function")))
	local Response1, Response2 = CustomFormSelectionModule.buildResponse(Definition, UseStateResult6)
	local T = {}
	
	for _, Value in Response2 do
		T[Value] = true
	end
	local TestId = p1.testId or "--custom-form"
	
	local function change(p2, OptionId) --[[ Line: 82 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: IsFunction (copy), UseStateResult2 (copy), CustomFormSelectionModule (upval), UseStateResult2_2 (copy)
		if IsFunction then
			UseStateResult2(function(p3)
				-- upvalues: CustomFormSelectionModule (upval), p2 (copy), OptionId (copy)
				return CustomFormSelectionModule.selectOption(p3, p2, OptionId)
			end)
			UseStateResult2_2(false)
		end
	end
	
	local function submit()
		-- upvalues: IsFunction (copy), UseStateResult2_1 (copy), Response1 (copy), OnSubmitFunction (copy), UseRefResult1 (copy), UseStateResult2_2 (copy), UseRefResult (copy), UseStateResult2_3 (copy), isPromise (upval)
		if not IsFunction then return end
		UseStateResult2_1(true)
		
		if Response1 and OnSubmitFunction then
			local Success, Result = pcall(OnSubmitFunction, Response1, UseRefResult1.current)
			UseStateResult2_2(not Success)
			
			if Success and isPromise(Result) then
				UseRefResult.current += 1
				local Current = UseRefResult.current
				UseStateResult2_3(true)
				
				local function settle() --[[ Line: 103 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: UseRefResult (upval), Current (copy), UseStateResult2_3 (upval)
					if UseRefResult.current == Current then
						UseStateResult2_3(false)
					end
				end
				
				local Promise = Result:andThen(settle, function()
					-- upvalues: UseRefResult (upval), Current (copy), UseStateResult2_3 (upval), UseStateResult2_2 (upval), settle (copy)
					settle()
					if UseRefResult.current == Current then
						UseStateResult2_2(true)
					end
				end)
				
				if type(Promise) == "table" and type(Promise.finally) == "function" then
					Promise:finally(settle)
				end
			end
		end
	end
	
	local Results = p1.results
	local Sections = {}
	
	for _, Section in Definition.sections do
		local Fields = {}
		
		for _, Field1 in Section.fields do
			local FieldName: string = `{TestId}--field-{Field1.fieldId}`
			local UseStateResultEntry = UseStateResult6[Field1.fieldId] or {}
			local Field = if Results then Results.fields[Field1.fieldId] else nil
			local HasField: boolean = HasResponse and Field ~= nil
			local IsUseStateResultAbove: boolean = Field1.fieldType == "Radio" and (not HasField and UseStateResult5 > 0)
			local Options = {}
			local OptionId = ""
			
			for _, Option in Field1.options do
				local IsChosen = UseStateResultEntry[Option.optionId] == true
				
				if IsChosen then
					OptionId = Option.optionId
				end
				local FieldEntry = if HasField and Field then Field[Option.optionId] or { voteCount = "0", percentage = 0 } else nil
				table.insert(Options, {
					optionId = Option.optionId,
					label = Option.label,
					isChosen = IsChosen,
					result = if FieldEntry then { percentage = FieldEntry.percentage } else nil,
					onActivated = function()
						-- upvalues: Field1 (copy), Option (copy), IsFunction (copy), UseStateResult2 (copy), CustomFormSelectionModule (upval), UseStateResult2_2 (copy), change (copy)
						local OptionId = Option.optionId
						change(Field1, OptionId)
					end,
					testId = `{FieldName}--option-{Option.optionId}`
				})
			end
			table.insert(Fields, {
				fieldId = Field1.fieldId,
				fieldType = Field1.fieldType,
				label = if Field1.label == Definition.title then nil else Field1.label,
				options = Options,
				showResults = HasField,
				rowWidth = if IsUseStateResultAbove then UseStateResult5 else nil,
				selectedRadio = OptionId,
				onRadioChanged = function(p2)
					-- upvalues: Field1 (copy), IsFunction (copy), UseStateResult2 (copy), CustomFormSelectionModule (upval), UseStateResult2_2 (copy), change (copy)
					change(Field1, p2)
				end,
				errors = Errors.fields[Field1.fieldId] or {},
				requiredMessage = if UseStateResult1 and T[Field1.fieldId] and not HasResponse then p1.requiredErrorMessage else nil,
				testId = FieldName
			})
		end
		table.insert(Sections, {
			id = Section.id,
			header = Section.header,
			fields = Fields,
			testId = `{TestId}--section-{Section.id}`
		})
	end
	local ResultsSummary = p1.resultsSummary
	
	return {
		title = Definition.title,
		description = if Definition.description == Definition.title then nil else Definition.description,
		sections = Sections,
		isEditable = IsFunction,
		isSubmitting = IsIsSubmitting,
		summary = if HasResponse and Results and (type(ResultsSummary) == "string" and ResultsSummary ~= "") then ResultsSummary else nil,
		disabledMessage = if p1.isEditable == true or HasResponse then nil else p1.disabledMessage,
		formErrors = Errors.form,
		failureMessage = if IsHasInvalidData or UseStateResult3 then p1.submissionErrorMessage else nil,
		submitLabel = if HasResponse then nil else p1.submitLabel,
		submitRef = UseRefResult1,
		onSubmit = submit,
		onSectionsSizeChanged = function(Frame)
			-- upvalues: UseStateResult2_4 (copy)
			UseStateResult2_4(Frame.AbsoluteSize.X)
		end,
		viewerUserId = p1.viewerUserId,
		layoutOrder = p1.layoutOrder,
		testId = TestId
	}
end