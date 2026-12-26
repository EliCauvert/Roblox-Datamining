-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local ChatScrollAnchorContextModule = require(BuildExperience.Chat.ChatScrollAnchorContext)
local _ = require(BuildExperience.Chat.chatTypes)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local ActivityLabelHelpersModule = require(script.Parent.activityLabelHelpers)
local FFlagBuildExperienceChatAccordionScrollAnchorModule = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildExperiencePromptStallMessageModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local LocalizeActivityLabelFunction = ActivityLabelHelpersModule.localizeActivityLabel
local UseReactiveValueFunction = ActivityLabelHelpersModule.useReactiveValue
local UseStallStateFunction = ActivityLabelHelpersModule.useStallState
local Icon = FoundationModule.Icon
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local T = {}

local function createThinkingGradient(p1, Enabled)
	-- upvalues: ReactModule (copy), ChatConstantsModule (copy)
	return ReactModule.createElement("UIGradient", {
		Enabled = Enabled,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.55),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 0.55)
		}),
		Offset = p1:map(function(Scale): Vector2
			-- upvalues: ChatConstantsModule (upval)
			return Vector2.new(Scale * ChatConstantsModule.THINKING_GRADIENT_ANIMATION_SPEED % ChatConstantsModule.THINKING_GRADIENT_OFFSET - ChatConstantsModule.THINKING_GRADIENT_OFFSET / 2, 0)
		end)
	})
end

local function createActivityText(Text1, LayoutOrder)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
		LayoutOrder = LayoutOrder,
		Text = Text1
	})
end

local function createActivitySummaryActionText(Text1, LayoutOrder, ClockBinding, Enabled)
	-- upvalues: ReactModule (copy), Text (copy), createThinkingGradient (copy)
	return ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-muted",
		LayoutOrder = LayoutOrder,
		Text = Text1,
		Size = UDim2.new(1, 0, 0, 0)
	}, {
		ThinkingGradient = createThinkingGradient(ClockBinding, Enabled)
	})
end

local function getActivitySummaryActionText(p1, p2, p3, p4, p5, p6, p7, p8, p9)
	-- upvalues: FFlagBuildExperiencePromptStallMessageModule (copy), ChatConstantsModule (copy), LocalizationStringsModule (copy)
	if p2 then
		return p5:map(function(StartedAt)
			-- upvalues: p6 (copy), p3 (copy), FFlagBuildExperiencePromptStallMessageModule (upval), p8 (copy), p9 (copy), ChatConstantsModule (upval), p7 (copy), LocalizationStringsModule (upval), p4 (copy)
			if not p6.isThinking then
				return p3
			end
			if p6.startedAt == nil then
				p6.startedAt = StartedAt
			end
			local Largest = math.max(0, StartedAt - p6.startedAt)
			
			if FFlagBuildExperiencePromptStallMessageModule and p8 ~= nil and p9 ~= nil then
				local LastProgressAt = p8.lastProgressAt or StartedAt
				p8.lastProgressAt = LastProgressAt
				
				if ChatConstantsModule.PROMPT_STALL_SECONDS <= StartedAt - LastProgressAt then
					return p9
				end
			end
			local AssistantStatusSwapIntervalSeconds = ChatConstantsModule.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
			local FormatResult = if ChatConstantsModule.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= Largest then p7:Format(LocalizationStringsModule.CHAT_THINKING_SECONDS, { SECONDS = math.max(0, (math.floor(Largest))) }) else p3
			
			return if math.floor(Largest / AssistantStatusSwapIntervalSeconds) % 2 == 0 then FormatResult else p4
		end)
	else
		return p1
	end
end

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperiencePromptStallMessageModule (copy), ReactModule (copy), LocalizationRoactContext (copy), UseReactiveValueFunction (copy), T (copy), LocalizeActivityLabelFunction (copy), createActivityText (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy), ChatScrollAnchorContextModule (copy), FoundationModule (copy), ChatConstantsModule (copy), UseStallStateFunction (copy), View (copy), createActivitySummaryActionText (copy), Text (copy), StateLayerAffordance (copy), Icon (copy), IconName (copy), IconSize (copy), ScrollView (copy)
	local Segment = Frame.segment
	local ActionCount: number = Segment.actionCount
	local UseLocalizationResult = UseLocalizationFunction({
		assigningTasks = LocalizationStringsModule.CHAT_ASSIGNING_TASKS,
		assistantLoading = LocalizationStringsModule.CHAT_ASSISTANT_LOADING,
		assistantStillWorking = LocalizationStringsModule.CHAT_ASSISTANT_STILL_WORKING,
		assistantTakingLonger = if FFlagBuildExperiencePromptStallMessageModule then LocalizationStringsModule.CHAT_ASSISTANT_TAKING_LONGER else nil,
		questionComposerAnswer = LocalizationStringsModule.CHAT_QUESTION_COMPOSER_ANSWER,
		questionMultiple = LocalizationStringsModule.CHAT_QUESTION_MULTIPLE,
		questionSingle = LocalizationStringsModule.CHAT_QUESTION_SINGLE,
		taskCount = if ActionCount == nil or not (ActionCount > 1) then nil else {
			LocalizationStringsModule.CHAT_TASKS_COMPLETED,
			NUM_COMPLETED_TASKS = ActionCount
		},
		tool = LocalizationStringsModule.CHAT_TOOL
	})
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local UseReactiveValueResult = UseReactiveValueFunction(Segment.label or "")
	local UseReactiveValueResult1 = UseReactiveValueFunction(Segment.activityItems or T)
	local AssistantLoading = UseLocalizationResult.assistantLoading
	local AssistantStillWorking = UseLocalizationResult.assistantStillWorking
	local Map = {
		[LocalizationStringsModule.CHAT_ASSIGNING_TASKS] = UseLocalizationResult.assigningTasks,
		[LocalizationStringsModule.CHAT_ASSISTANT_LOADING] = AssistantLoading,
		[LocalizationStringsModule.CHAT_QUESTION_COMPOSER_ANSWER] = UseLocalizationResult.questionComposerAnswer,
		[LocalizationStringsModule.CHAT_QUESTION_MULTIPLE] = UseLocalizationResult.questionMultiple,
		[LocalizationStringsModule.CHAT_QUESTION_SINGLE] = UseLocalizationResult.questionSingle
	}
	local LocalizeActivityLabelResult = if ActionCount == nil or not (ActionCount > 1) or Segment.summaryToolActivity ~= nil then LocalizeActivityLabelFunction(UseReactiveValueResult, Segment.summaryToolActivity, Map, UseLocalizationResult.tool, UseContextResult) else UseLocalizationResult.taskCount
	
	local function v38(p1, LayoutOrder)
		-- upvalues: LocalizeActivityLabelFunction (upval), LocalizationStringsModule (upval), Map (copy), UseLocalizationResult (copy), UseContextResult (copy), createActivityText (upval)
		if p1.kind == "tool_call" then
			return createActivityText(LocalizeActivityLabelFunction(LocalizationStringsModule.CHAT_TOOL, p1, Map, UseLocalizationResult.tool, UseContextResult), LayoutOrder)
		else
			return nil
		end
	end
	
	local UseReactiveValueResult2 = UseReactiveValueFunction(Segment.isLoading or false)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = nil
	local Callback = nil
	
	if FFlagBuildExperienceChatAccordionScrollAnchorModule then
		UseRefResult1 = ReactModule.useRef(nil)
		Callback = ReactModule.useContext(ChatScrollAnchorContextModule)
	end
	local UseRefResult2 = ReactModule.useRef({ isThinking = false, startedAt = nil })
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsUseReactiveValueResultMatch = UseReactiveValueResult == ChatConstantsModule.ASSISTANT_LOADING_TEXT
	local Current = UseRefResult2.current
	
	if Current.isThinking ~= IsUseReactiveValueResultMatch then
		Current.isThinking = IsUseReactiveValueResultMatch
		Current.startedAt = nil
	end
	local UseStallStateResult = if FFlagBuildExperiencePromptStallMessageModule then UseStallStateFunction(Segment, UseReactiveValueResult, #UseReactiveValueResult1) else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceChatAccordionScrollAnchorModule (upval), Callback (ref), UseRefResult1 (ref), UseStateResult2 (copy)
		if FFlagBuildExperienceChatAccordionScrollAnchorModule and Callback ~= nil and UseRefResult1 ~= nil then
			Callback(UseRefResult1.current)
		end
		UseStateResult2(function(p1): boolean
			return not p1
		end)
	end, { Callback })
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseRefResult (copy)
		if ScrollFrame ~= nil then
			task.defer(function()
				-- upvalues: UseRefResult (upval), ScrollFrame (copy)
				if UseRefResult.current == ScrollFrame then
					ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
				end
			end)
		end
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseResult1 (copy)
		UseRefResult.current = Current
		
		if Current then
			UseResult1(Current)
		end
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseBindingResult2 (copy), UseResult1 (copy)
		UseBindingResult2(ScrollFrame.AbsoluteCanvasSize.Y)
		UseResult1(ScrollFrame)
	end, { UseBindingResult2, UseResult1 })
	local UseResult4 = ReactModule.useCallback(function(p1)
		-- upvalues: UseResult1 (copy)
		UseResult1(p1)
	end, { UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseResult1 (copy), UseRefResult (copy)
		UseResult1(UseRefResult.current)
		
		return function() end
	end, { UseResult1, UseReactiveValueResult1 })
	local T1 = {}
	local Count = 0
	
	for i, Value in UseReactiveValueResult1 do
		local v1 = v38(Value, i)
		
		if v1 ~= nil then
			T1[`Tool{i}`] = v1
			Count += 1
		end
	end
	local HasNextEntry = next(T1) ~= nil
	local IsCountAbove = Count > 1
	local Element = nil
	
	if UseReactiveValueResult2 then
		local CreateElementFunction = ReactModule.createElement
		local Data = {
			CurrentAction = createActivitySummaryActionText(if IsUseReactiveValueResultMatch then ClockBinding:map(function(StartedAt)
				-- upvalues: Current (copy), AssistantLoading (copy), FFlagBuildExperiencePromptStallMessageModule (upval), UseStallStateResult (copy), AssistantTakingLonger (copy), ChatConstantsModule (upval), UseContextResult (copy), LocalizationStringsModule (upval), AssistantStillWorking (copy)
				if not Current.isThinking then
					return AssistantLoading
				end
				if Current.startedAt == nil then
					Current.startedAt = StartedAt
				end
				local Largest = math.max(0, StartedAt - Current.startedAt)
				
				if FFlagBuildExperiencePromptStallMessageModule and UseStallStateResult ~= nil and AssistantTakingLonger ~= nil then
					local LastProgressAt = UseStallStateResult.lastProgressAt or StartedAt
					UseStallStateResult.lastProgressAt = LastProgressAt
					
					if ChatConstantsModule.PROMPT_STALL_SECONDS <= StartedAt - LastProgressAt then
						return AssistantTakingLonger
					end
				end
				local AssistantStatusSwapIntervalSeconds = ChatConstantsModule.ASSISTANT_STATUS_SWAP_INTERVAL_SECONDS
				local FormatResult = if ChatConstantsModule.ASSISTANT_THINKING_DURATION_SUFFIX_DELAY_SECONDS <= Largest then UseContextResult:Format(LocalizationStringsModule.CHAT_THINKING_SECONDS, { SECONDS = math.max(0, (math.floor(Largest))) }) else AssistantLoading
				
				return if math.floor(Largest / AssistantStatusSwapIntervalSeconds) % 2 == 0 then FormatResult else AssistantStillWorking
			end) else LocalizeActivityLabelResult, 1, Frame.clockBinding, Segment.isWaitingForLocalTool ~= true)
		}
		local ClockBinding = Frame.clockBinding
		local AssistantTakingLonger = if FFlagBuildExperiencePromptStallMessageModule and Segment.isWaitingForLocalTool ~= true then UseLocalizationResult.assistantTakingLonger else nil
		Element = CreateElementFunction(View, { LayoutOrder = 2, tag = "col fill gap-xxsmall auto-y" }, Data)
	else
		Element = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "fill text-body-medium text-wrap text-align-x-left content-muted",
			Text = LocalizeActivityLabelResult
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		testId = "TurnActivitySummary",
		LayoutOrder = Frame.LayoutOrder
	}, {
		ActivitySummary = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-y-xxsmall",
			testId = "TurnActivitySummary.Summary",
			ref = UseRefResult1,
			onActivated = if IsCountAbove then UseResult else nil,
			stateLayer = { affordance = StateLayerAffordance.None }
		}, {
			Chevron = if IsCountAbove then ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				testId = "TurnActivitySummary.Chevron",
				name = if UseStateResult then IconName.ChevronLargeDown else IconName.ChevronLargeRight,
				size = IconSize.XSmall,
				style = UseTokensResult.Color.Content.Muted
			}) else nil,
			Label = Element
		}),
		ActivityHistory = if UseStateResult and HasNextEntry and IsCountAbove then ReactModule.createElement(ScrollView, {
			LayoutOrder = 2,
			tag = "size-full-0 clip",
			testId = "TurnActivitySummary.ActivityHistory",
			Size = UseBindingResult:map(function(Value: number): UDim2
				return UDim2.new(1, 0, 0, (math.clamp(Value, 24, 220)))
			end),
			scrollingFrameRef = UseResult2,
			onAbsoluteCanvasSizeChanged = UseResult3,
			onAbsoluteWindowSizeChanged = UseResult4,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(1, 0, 0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, {
			ActivityColumn = ReactModule.createElement(View, {
				tag = "col gap-xsmall size-full-0 auto-y padding-left-large"
			}, T1)
		}) else nil
	})
end