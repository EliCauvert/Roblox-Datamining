local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AnswerFormViewModule = require(script.Parent.AnswerFormView)
local _ = require(BuildUI.ChatCore)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(BuildUI.ChatCore.chatTypes)
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function useStableCustomText(Current, UseSignalStateResult)
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Current and Current.getText() or "")
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UseBindingResult (copy), UseBindingResult2 (copy)
		local Text = Current and Current.getText() or ""
		
		if UseBindingResult:getValue() ~= Text then
			UseBindingResult2(Text)
		end
	end, { Current })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), Current (copy), UseBindingResult (copy), UseBindingResult2 (copy)
		if UseSignalStateResult == nil and (Current == nil or Current.getText() == nil) and UseBindingResult:getValue() ~= "" then
			UseBindingResult2("")
		end
	end, { UseSignalStateResult, Current })
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseBindingResult2 (copy), UseRefResult (copy)
		UseBindingResult2(p1 or "")
		
		if UseRefResult.current ~= nil then
			UseRefResult.current.setText(p1)
		end
	end, {})
	
	return {
		binding = UseBindingResult,
		setText = UseResult,
		onChanged = ReactModule.useCallback(function(p1)
			-- upvalues: UseBindingResult (copy), UseResult (copy)
			if p1 ~= UseBindingResult:getValue() then
				UseResult(p1)
			end
		end, { UseResult })
	}
end

return function(Frame)
	-- upvalues: ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy), useStableCustomText (copy), UseTokensFunction (copy), ChatHostModule (copy), AnswerFormViewModule (copy)
	local State = Frame.state
	local Draft = if State == nil then nil else State.draft
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Draft (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Draft (upval)
			return if Draft == nil then nil else Draft.getText(p1)
		end)
	end, { Draft })))
	local UseStableCustomTextResult = useStableCustomText(Draft, UseSignalStateResult)
	local UseTokensResult = UseTokensFunction()
	
	if State == nil then
		return nil
	end
	local Actions = Frame.actions
	local OnSubmitTextFunction = Frame.onSubmitText
	local OnStop = Frame.onStop
	
	if Actions == nil or OnSubmitTextFunction == nil or OnStop == nil then
		return nil
	end
	local IsIsReadOnly = Frame.isReadOnly == true
	local Question = State.question
	local IsMultiSelect = Question.responseType == "multi_select"
	local IsCustom: boolean = #Question.options == 0 or UseSignalStateResult ~= nil
	local Text = UseSignalStateResult or ""
	local SelectedOptionId = State.selectedOptionId
	local Options = {}
	
	for _, option in Question.options do
		table.insert(Options, {
			id = option.id,
			title = option.title,
			description = option.description,
			isSelected = not IsCustom and (if typeof(SelectedOptionId) == "table" then table.find(SelectedOptionId, option.id) ~= nil else SelectedOptionId == option.id),
			onActivated = function()
				-- upvalues: State (copy), IsIsReadOnly (copy), UseStableCustomTextResult (copy), Actions (copy), IsCustom (copy), Question (copy), option (copy)
				if State.isSubmitting or IsIsReadOnly then return end
				UseStableCustomTextResult.setText(nil)
				local OnAnswerSelectedByToolCallIdEntry: (any, any, any) -> () = Actions.onAnswerSelectedByToolCallId[State.toolCallId]
				
				if OnAnswerSelectedByToolCallIdEntry ~= nil then
					if IsCustom then
						OnAnswerSelectedByToolCallIdEntry(Question, option, true)
						
						return
					end
					OnAnswerSelectedByToolCallIdEntry(Question, option)
				end
			end
		})
	end
	local Match: string = string.match(Text, "^%s*(.-)%s*$") or ""
	local HasSelectedOptionId: boolean = if typeof(SelectedOptionId) == "table" then #SelectedOptionId > 0 else SelectedOptionId ~= nil
	local OnAnswerBackByToolCallIdEntry = if Actions.onAnswerBackByToolCallId == nil then nil else Actions.onAnswerBackByToolCallId[State.toolCallId]
	local HasOnAnswerBackByToolCallIdEntry = OnAnswerBackByToolCallIdEntry ~= nil
	local IsSubmitting = State.isSubmitting or (IsIsReadOnly or (if IsCustom then Match == "" else not HasSelectedOptionId))
	
	return ReactModule.createElement(AnswerFormViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		title = Question.question,
		options = Options,
		isMultiSelect = IsMultiSelect,
		isSubmitting = State.isSubmitting,
		isReadOnly = IsIsReadOnly,
		isCustom = IsCustom,
		customText = Text,
		customTextBinding = UseStableCustomTextResult.binding,
		customLabel = Frame.customLabel or ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.ANSWER_FORM_CUSTOM_OPTION),
		progressText = if Frame.formatProgressText == nil then `{State.questionIndex} of {State.questionCount}` else Frame.formatProgressText(State.questionIndex, State.questionCount),
		errorText = Frame.errorText,
		showForward = IsMultiSelect or (IsCustom or HasOnAnswerBackByToolCallIdEntry and (HasSelectedOptionId and not State.isSubmitting)),
		isForwardDisabled = IsSubmitting,
		showBack = HasOnAnswerBackByToolCallIdEntry and State.questionIndex > 1,
		isBackDisabled = State.isSubmitting or IsIsReadOnly,
		footerInset = UseTokensResult.Padding.Small,
		testIdPrefix = Frame.testIdPrefix,
		renderCustomInput = Frame.renderCustomInput,
		onCustomActivated = function()
			-- upvalues: State (copy), IsIsReadOnly (copy), UseStableCustomTextResult (copy)
			if not State.isSubmitting and not IsIsReadOnly then
				UseStableCustomTextResult.setText("")
			end
		end,
		onCustomChanged = UseStableCustomTextResult.onChanged,
		onForward = function()
			-- upvalues: IsSubmitting (copy), IsCustom (copy), OnSubmitTextFunction (copy), State (copy), Question (copy), Match (copy), Actions (copy)
			if IsSubmitting then return end
			if IsCustom then
				OnSubmitTextFunction(State.toolCallId, Question.id, Match)
				
				return
			end
			local OnAnswerConfirmedByToolCallIdEntry: () -> () = Actions.onAnswerConfirmedByToolCallId[State.toolCallId]
			
			if OnAnswerConfirmedByToolCallIdEntry ~= nil then
				OnAnswerConfirmedByToolCallIdEntry()
			end
		end,
		onBack = if HasOnAnswerBackByToolCallIdEntry then function()
			-- upvalues: State (copy), IsIsReadOnly (copy), OnAnswerBackByToolCallIdEntry (copy), UseSignalStateResult (copy), Match (copy), UseStableCustomTextResult (copy)
			if State.isSubmitting or IsIsReadOnly then return end
			if OnAnswerBackByToolCallIdEntry ~= nil then
				if UseSignalStateResult ~= nil and Match == "" then
					UseStableCustomTextResult.setText(nil)
				end
				OnAnswerBackByToolCallIdEntry()
			end
		end else nil,
		onStop = OnStop
	})
end