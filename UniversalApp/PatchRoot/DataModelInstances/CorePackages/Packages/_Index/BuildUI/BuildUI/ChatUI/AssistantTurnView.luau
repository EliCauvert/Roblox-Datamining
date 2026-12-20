local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local AgentTurnActionsModule = require(script.Parent.AgentTurnActions)
local ChatCardEmphasisModule = require(script.Parent.ChatCardEmphasis)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(BuildUI.ChatCore.chatTypes)
local _ = require(script.Parent.types)
local ClientToolSegmentViewModule = require(script.Parent.ClientToolSegmentView)
local MarkdownMessageViewModule = require(script.Parent.MarkdownMessageView)
local TurnWorkViewModule = require(script.Parent.TurnWorkView)
local UseReactiveValueModule = require(script.Parent.useReactiveValue)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ChatStringKeys = ChatHostModule.ChatStringKeys
local Translator = ChatHostModule.Translator
local t = {}
local config = {
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {}
}

local function ErrorMessageRow(Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), ReactModule (copy), View (copy), Icon (copy), IconName (copy), IconVariant (copy), IconSize (copy), Text (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-xsmall size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	}, {
		Icon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = IconName.CircleX,
			variant = IconVariant.Filled,
			size = IconSize.Small,
			style = UseTokensFunction().Color.System.Alert,
			testId = `{Frame.testId}.Icon`
		}),
		Text = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			Text = Frame.text,
			tag = `fill auto-y {ChatDensityContextModule.useChatTypographyTags().body} text-wrap text-align-x-left content-emphasis`,
			testId = `{Frame.testId}.Text`
		})
	})
end

local function AgentMessageSegmentView(Frame: Frame)
	-- upvalues: UseReactiveValueModule (copy), Translator (copy), ChatStringKeys (copy), ReactModule (copy), ErrorMessageRow (copy), MarkdownMessageViewModule (copy), View (copy)
	local UseReactiveValueModuleResult = UseReactiveValueModule(Frame.segment.text)
	
	if UseReactiveValueModuleResult == "" then
		return nil
	end
	local FormatByKeyResult = if Translator:HasKey(UseReactiveValueModuleResult) then Translator:FormatByKey(UseReactiveValueModuleResult) else UseReactiveValueModuleResult
	
	if Frame.segment.errorCode ~= nil then
		FormatByKeyResult = Translator:FormatByKey(ChatStringKeys.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = tostring(Frame.segment.errorCode),
			ERROR_TEXT = FormatByKeyResult
		})
	end
	return if Frame.segment.isError then ReactModule.createElement(ErrorMessageRow, {
		LayoutOrder = Frame.LayoutOrder,
		text = FormatByKeyResult,
		testId = `ChatUI.AssistantTurn.Message.{Frame.index}`
	}) else ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = `ChatUI.AssistantTurn.Message.{Frame.index}`
	}, {
		Markdown = if Frame.renderMarkdown == nil then ReactModule.createElement(MarkdownMessageViewModule, {
			markdown = FormatByKeyResult,
			isStreaming = not Frame.isDone,
			telemetryContext = Frame.telemetryContext
		}) else Frame.renderMarkdown(FormatByKeyResult)
	})
end

local function ActivitySummaryTextView(Frame)
	-- upvalues: UseReactiveValueModule (copy), ChatStringKeys (copy), Translator (copy), ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-label-small content-muted text-wrap text-align-x-left",
		LayoutOrder = Frame.LayoutOrder,
		Text = Translator:FormatByKey((UseReactiveValueModule(Frame.segment.label or ChatStringKeys.CHAT_ASSISTANT_LOADING))),
		testId = `ChatUI.AssistantTurn.Activity.{Frame.index}`
	})
end

return function(Frame: Frame)
	-- upvalues: ChatHostModule (copy), config (copy), ReactModule (copy), ChatCoreModule (copy), UseReactiveValueModule (copy), t (copy), Translator (copy), ErrorMessageRow (copy), Text (copy), ChatStringKeys (copy), TurnWorkViewModule (copy), AgentMessageSegmentView (copy), ClientToolSegmentViewModule (copy), ActivitySummaryTextView (copy), View (copy), ChatCardEmphasisModule (copy), AgentTurnActionsModule (copy)
	local UseChatHostResult = ChatHostModule.useChatHost()
	local Turn = Frame.turn
	local LocalToolActions = Frame.localToolActions or config
	local TurnState = Turn.turnState
	local IsIsDone = Turn.isDone == true
	local IsIsLatestPublishTurn: boolean = Frame.renderCustomSegment ~= nil and Turn.isLatestPublishTurn == true
	local HasRenderDevProductCard = Frame.renderDevProductCard ~= nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: TurnState (copy), ChatCoreModule (upval), Turn (copy), IsIsLatestPublishTurn (copy), HasRenderDevProductCard (copy)
		return if TurnState == nil then {} else ChatCoreModule.turnProjection.projectActiveTurnSegments(TurnState, {
			includeServerEmittedTime = true,
			turnKey = Turn.turnKey,
			universeId = Turn.universeId,
			sessionId = TurnState.sessionId,
			startSequenceId = Turn.startSequenceId,
			endSequenceId = Turn.endSequenceId,
			optimisticLocalTools = Turn.optimisticLocalTools,
			showPlaytestCta = IsIsLatestPublishTurn,
			includeDevProductTools = HasRenderDevProductCard
		})
	end, {
		TurnState, Turn.turnKey, Turn.universeId, Turn.startSequenceId,
		Turn.endSequenceId, Turn.optimisticLocalTools, IsIsLatestPublishTurn,
		HasRenderDevProductCard
	})
	local UseReactiveValueModuleResult = UseReactiveValueModule(Turn.turnFeedbackIds or t)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseChatHostResult (copy), UseReactiveValueModuleResult (copy), Turn (copy), TurnState (copy)
		return {
			application = UseChatHostResult.application,
			universeId = UseReactiveValueModuleResult.universeId or Turn.universeId,
			placeId = UseReactiveValueModuleResult.placeId,
			sessionId = UseReactiveValueModuleResult.sessionId or (Turn.sessionId or (if TurnState == nil then nil else TurnState.sessionId)),
			messageId = UseReactiveValueModuleResult.sequenceId,
			turnId = UseReactiveValueModuleResult.turnId
		}
	end, {
		UseChatHostResult.application, UseReactiveValueModuleResult.universeId,
		UseReactiveValueModuleResult.placeId, UseReactiveValueModuleResult.sessionId,
		UseReactiveValueModuleResult.sequenceId, UseReactiveValueModuleResult.turnId,
		Turn.universeId, Turn.sessionId, TurnState
	})
	local v1: string? = nil
	
	if TurnState ~= nil then
		if TurnState.status == "failed" or TurnState.stopReason == "error" then
			v1 = "failed"
		elseif TurnState.status == "cancelled" or TurnState.stopReason == "cancelled" then
			v1 = "stopped"
		end
	end
	local UseTurnWorkTelemetryResult = ChatCoreModule.useTurnWorkTelemetry(IsIsDone, TurnState ~= nil and not IsIsDone, UseMemoResult1, v1)
	local Flag = false
	
	for _, value in UseMemoResult do
		if value.kind == "turn_work" then
			Flag = true
			break
		end
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: Flag (ref), UseTurnWorkTelemetryResult (copy)
		if not Flag then
			UseTurnWorkTelemetryResult.setHeaderExpanded(false)
		end
	end, { UseTurnWorkTelemetryResult, Flag })
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsIsDone (copy), TurnState (copy), UseRefResult (copy), ChatHostModule (upval), UseMemoResult1 (copy)
		if IsIsDone or TurnState == nil then
			UseRefResult.current = nil
			
			return
		end
		local Observer = ChatHostModule.chatTelemetry.getObserver()
		local ClockTime = os.clock()
		local NoCurrent = UseRefResult.current == nil
		local ScaledClockTime: number = if UseRefResult.current == nil then 0 else (ClockTime - UseRefResult.current) * 1000
		UseRefResult.current = ClockTime
		
		if Observer.onTurnActivityGap ~= nil then
			Observer.onTurnActivityGap(ScaledClockTime, NoCurrent, UseMemoResult1.universeId)
		end
	end, {
		IsIsDone,
		TurnState,
		UseMemoResult,
		UseMemoResult1.universeId
	})
	
	if Turn.setupErrorText ~= nil and Turn.setupErrorText ~= "" then
		return ReactModule.createElement(ErrorMessageRow, {
			testId = "ChatUI.AssistantTurn.SetupError",
			LayoutOrder = Frame.LayoutOrder,
			text = if Translator:HasKey(Turn.setupErrorText) then Translator:FormatByKey(Turn.setupErrorText) else Turn.setupErrorText
		})
	end
	if TurnState == nil then
		return if Turn.loading then ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-label-small content-muted text-wrap text-align-x-left",
			testId = "ChatUI.AssistantTurn.Loading",
			LayoutOrder = Frame.LayoutOrder,
			Text = Translator:FormatByKey(ChatStringKeys.CHAT_ASSISTANT_LOADING)
		}) else nil
	end
	local Elements = {}
	
	for LayoutOrder, Segment in UseMemoResult do
		local Element = nil
		
		if Segment.kind == "turn_work" then
			Element = ReactModule.createElement(TurnWorkViewModule, {
				LayoutOrder = LayoutOrder,
				segment = Segment,
				isDone = IsIsDone,
				clockBinding = Frame.clockBinding,
				localToolActions = LocalToolActions,
				renderMarkdown = Frame.renderMarkdown,
				renderDevProductCard = Frame.renderDevProductCard,
				telemetryContext = UseMemoResult1,
				hideActiveAskUserCard = Frame.hideActiveAskUserCard,
				isReadOnly = Frame.isReadOnly
			})
		elseif Segment.kind == "agent_message" then
			Element = ReactModule.createElement(AgentMessageSegmentView, {
				LayoutOrder = LayoutOrder,
				index = LayoutOrder,
				segment = Segment,
				isDone = IsIsDone,
				renderMarkdown = Frame.renderMarkdown,
				telemetryContext = UseMemoResult1
			})
		elseif Segment.kind == "client_tool" then
			Element = ReactModule.createElement(ClientToolSegmentViewModule, {
				LayoutOrder = LayoutOrder,
				segment = Segment,
				localToolActions = LocalToolActions,
				renderMarkdown = Frame.renderMarkdown,
				renderDevProductCard = Frame.renderDevProductCard,
				hideActiveAskUserCard = Frame.hideActiveAskUserCard,
				isReadOnly = Frame.isReadOnly
			})
		elseif Segment.kind == "activity_summary" then
			Element = ReactModule.createElement(ActivitySummaryTextView, {
				LayoutOrder = LayoutOrder,
				index = LayoutOrder,
				segment = Segment
			})
		else
			local NoRenderCustomSegment = Frame.renderCustomSegment == nil
			local RenderCustomSegmentResult = nil
			
			if not NoRenderCustomSegment then
				RenderCustomSegmentResult = Frame.renderCustomSegment(Segment, Turn)
				NoRenderCustomSegment = RenderCustomSegmentResult == nil
			end
			if not NoRenderCustomSegment then
				Element = ReactModule.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = LayoutOrder }, { Content = RenderCustomSegmentResult })
			end
		end
		if Element ~= nil then
			Elements[`Segment{LayoutOrder}`] = ReactModule.createElement(ChatCardEmphasisModule.ChatCardEmphasisPositionProvider, {
				messageOrder = Frame.LayoutOrder or 0,
				segmentOrder = LayoutOrder
			}, Element)
		end
	end
	if Frame.renderTurnFooter == nil then
		if IsIsDone then
			local FinalAssistantMessageText = ChatCoreModule.turnProjection.getFinalAssistantMessageText(TurnState)
			
			if FinalAssistantMessageText ~= nil or Frame.onTurnFeedback ~= nil then
				Elements.TurnActions = ReactModule.createElement(AgentTurnActionsModule, {
					testId = "ChatUI.AssistantTurn.Actions",
					LayoutOrder = #UseMemoResult + 1,
					messageText = FinalAssistantMessageText,
					turnFeedbackIds = UseReactiveValueModuleResult,
					onFeedback = Frame.onTurnFeedback,
					isRatingDisabled = Frame.isReadOnly
				})
			end
		end
	else
		local RenderTurnFooterResult = Frame.renderTurnFooter(Turn)
		
		if RenderTurnFooterResult ~= nil then
			Elements.Footer = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = #UseMemoResult + 1
			}, { Content = RenderTurnFooterResult })
		end
	end
	return ReactModule.createElement(ChatCoreModule.TurnWorkTelemetryContext.Provider, { value = UseTurnWorkTelemetryResult }, ReactModule.createElement(View, {
		tag = "col gap-xlarge size-full-0 auto-y",
		testId = "ChatUI.AssistantTurn",
		LayoutOrder = Frame.LayoutOrder
	}, Elements))
end