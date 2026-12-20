local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local MarkdownModule = require(Parent.Markdown)
local ReactModule = require(Parent.React)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatScrollAnchorContextModule = require(script.Parent.ChatScrollAnchorContext)
local EscapeRichTextModule = require(script.Parent.escapeRichText)
local GetMarkdownRendererPropsModule = require(script.Parent.getMarkdownRendererProps)
local MarkdownViewer = MarkdownModule.Components.MarkdownViewer
local Icon = FoundationModule.Icon
local Progress = FoundationModule.Progress
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local ProgressShape = FoundationModule.Enums.ProgressShape
local ProgressSize = FoundationModule.Enums.ProgressSize
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function _(p1): string
	return `#{p1.Color3:ToHex()}`
end

local function getBodyText(Body, Answers)
	-- upvalues: EscapeRichTextModule (copy)
	if Answers == nil or #Answers == 0 then
		return if Body == nil or Body == "" then nil else Body
	end
	local List = {}
	
	if Body ~= nil and Body ~= "" then
		table.insert(List, EscapeRichTextModule(Body))
	end
	for _, answer in Answers do
		local List1 = { `<b>{EscapeRichTextModule(answer.question)}</b>` }
		
		for _, answer1 in answer.answers do
			table.insert(List1, `<font transparency="0.3">{EscapeRichTextModule(answer1)}</font>`)
		end
		table.insert(List, table.concat(List1, "\n"))
	end
	return table.concat(List, "\n\n")
end

local function createBody(p1, p2)
	-- upvalues: ReactModule (copy), View (copy), Text (copy)
	local TestIdPrefix = p1.testIdPrefix
	
	return ReactModule.createElement(View, {
		LayoutOrder = 2,
		tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"
	}, {
		Gutter = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "self-stretch",
			Size = UDim2.fromOffset(p1.markerSize, 0)
		}, {
			Rail = if p1.showRail then ReactModule.createElement(View, {
				tag = "bg-shift-400",
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UDim2.fromScale(0.5, 0),
				Size = UDim2.new(0, 1, 1, 0),
				testId = if p2 then nil else `{TestIdPrefix}.Rail`
			}) else nil
		}),
		Content = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col gap-small fill auto-y" }, {
			Text = if p1.bodyText == nil then nil else ReactModule.createElement(Text, {
				LayoutOrder = 1,
				RichText = p1.hasAnswers,
				Text = p1.bodyText,
				testId = if p2 then nil else `{TestIdPrefix}.Body`,
				tag = `size-full-0 auto-y {p1.bodyTag} text-wrap text-align-x-left content-muted`
			}),
			Markdown = if p1.markdown == nil then nil else ReactModule.createElement(p1.markdownViewerComponent, {
				Markdown = p1.markdown,
				WrapperProps = {
					LayoutOrder = 2,
					tag = `col size-full-0 auto-y {p1.bodyTag} content-muted`,
					testId = if p2 then nil else `{TestIdPrefix}.Markdown`
				},
				MarkdownRendererProps = p1.markdownRendererProps
			})
		})
	})
end

return function(Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ChatScrollAnchorContextModule (copy), ChatCoreModule (copy), ChatDensityContextModule (copy), getBodyText (copy), GetMarkdownRendererPropsModule (copy), EscapeRichTextModule (copy), MarkdownViewer (copy), createBody (copy), View (copy), StateLayer (copy), Icon (copy), IconName (copy), IconSize (copy), Progress (copy), ProgressShape (copy), ProgressSize (copy), Text (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseBindingResult = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseContextResult = ReactModule.useContext(ChatScrollAnchorContextModule)
	local UseContextResult1 = ReactModule.useContext(ChatCoreModule.TurnWorkTelemetryContext)
	local UseChatDensityResult = ChatDensityContextModule.useChatDensity()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local TestIdPrefix = Frame.testIdPrefix or "ChatUI.StepActivityRow"
	local Size500 = UseTokensResult.Size.Size_500
	local Answers = Frame.answers
	local HasAnswers: boolean = Answers ~= nil and #Answers > 0
	local BodyText = getBodyText(Frame.body, Answers)
	local Markdown = if Frame.markdown == nil or Frame.markdown == "" then nil else Frame.markdown
	local HasBodyText: boolean = BodyText ~= nil or Markdown ~= nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetMarkdownRendererPropsModule (upval), UseTokensResult (copy), UseChatDensityResult (copy)
		return GetMarkdownRendererPropsModule(UseTokensResult, UseTokensResult.Color.Content.Muted, UseChatDensityResult)
	end, { UseTokensResult, UseChatDensityResult })
	local IsIsExpanded = Frame.isExpanded == true
	local OnToggleFunction = Frame.onToggle
	local Index = Frame.index
	local HasBodyText1: boolean = IsIsExpanded and HasBodyText
	local UseRefResult1 = ReactModule.useRef(Index)
	UseRefResult1.current = Index
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult1 (copy), HasBodyText1 (copy), UseRefResult1 (copy)
		if UseContextResult1 == nil or not HasBodyText1 then
			return nil
		else
			local OpenStepSpanResult = UseContextResult1.openStepSpan(UseRefResult1.current)
			
			return function()
				-- upvalues: UseContextResult1 (upval), OpenStepSpanResult (copy)
				UseContextResult1.closeStepSpan(OpenStepSpanResult)
			end
		end
	end, { UseContextResult1, HasBodyText1 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy), UseRefResult (copy), UseContextResult1 (copy), Index (copy), IsIsExpanded (copy), OnToggleFunction (copy)
		if UseContextResult ~= nil then
			UseContextResult(UseRefResult.current)
		end
		if UseContextResult1 ~= nil then
			UseContextResult1.recordStepToggle(Index, not IsIsExpanded)
		end
		if OnToggleFunction ~= nil then
			OnToggleFunction()
		end
	end, {
		UseContextResult,
		UseContextResult1,
		Index,
		IsIsExpanded,
		OnToggleFunction
	})
	local Match, Match2 = string.match(Frame.title, "^(%S+)%s+(.*)$")
	local Text1: string = `<b>{EscapeRichTextModule(Match or Frame.title)}</b>`
	
	if Match2 ~= nil and Match2 ~= "" then
		Text1 ..= ` <font color="{`#{UseTokensResult.Color.Content.Muted.Color3:ToHex()}`}">{EscapeRichTextModule(Match2)}</font>`
	end
	local config = {
		markerSize = Size500,
		showRail = Frame.isLast ~= true or HasAnswers,
		hasAnswers = HasAnswers,
		bodyText = BodyText,
		bodyTag = UseChatTypographyTagsResult.body,
		markdown = Markdown,
		markdownRendererProps = UseMemoResult,
		markdownViewerComponent = if Frame.MarkdownViewerComponent == nil then MarkdownViewer else Frame.MarkdownViewerComponent,
		testIdPrefix = TestIdPrefix
	}
	local RenderBodyContainerFunction = Frame.renderBodyContainer
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = `ChatUI.TurnWork.Step.{Index}`
	}, {
		Step = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-top gap-small size-full-0 auto-y",
			ref = UseRefResult,
			onActivated = if HasBodyText then UseResult else nil,
			stateLayer = StateLayer,
			testId = `{TestIdPrefix}.Summary`
		}, {
			Marker = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "align-x-center align-y-center",
				Size = UDim2.fromOffset(Size500, Size500)
			}, {
				Check = if Frame.isRunning == true or Frame.isFailed == true then nil else ReactModule.createElement(Icon, {
					name = IconName.Check,
					size = IconSize.Medium,
					style = UseTokensResult.Color.Content.Default,
					testId = `{TestIdPrefix}.Check`
				}),
				Failed = if Frame.isRunning == true or Frame.isFailed ~= true then nil else ReactModule.createElement(Icon, {
					name = IconName.X,
					size = IconSize.Medium,
					style = UseTokensResult.Color.Content.Default,
					testId = `{TestIdPrefix}.Failed`
				}),
				Spinner = if Frame.isRunning == true then ReactModule.createElement(View, {
					tag = "auto-xy clip",
					GroupTransparency = UseBindingResult
				}, {
					Progress = ReactModule.createElement(Progress, {
						shape = ProgressShape.Circle,
						size = ProgressSize.Small,
						testId = `{TestIdPrefix}.Spinner`
					})
				}) else nil
			}),
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				RichText = true,
				Text = Text1,
				tag = `fill auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-emphasis`,
				testId = `{TestIdPrefix}.Title`
			}),
			Chevron = if HasBodyText then ReactModule.createElement(View, {
				LayoutOrder = 3,
				Size = UDim2.fromOffset(Size500, Size500)
			}, {
				Icon = ReactModule.createElement(Icon, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					name = if IsIsExpanded then IconName.ChevronSmallUp else IconName.ChevronSmallDown,
					size = IconSize.Medium,
					style = UseTokensResult.Color.Content.Muted,
					testId = `{TestIdPrefix}.Chevron`
				}),
				HitArea = ReactModule.createElement(View, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, UseTokensResult.Size.Size_800),
					onActivated = UseResult,
					selection = { Selectable = false },
					stateLayer = StateLayer,
					testId = `{TestIdPrefix}.ChevronHitArea`
				})
			}) else nil
		}),
		Body = if RenderBodyContainerFunction == nil then if HasBodyText1 then createBody(config, false) else nil else RenderBodyContainerFunction(HasBodyText1, createBody(config, false), createBody(config, true)),
		Connector = if Frame.isLast == true then nil else ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "align-x-center align-y-center",
			Size = UDim2.fromOffset(Size500, UseTokensResult.Size.Size_250)
		}, {
			Line = ReactModule.createElement(View, {
				tag = "bg-shift-400",
				Size = UDim2.fromOffset(1, UseTokensResult.Size.Size_150),
				testId = `{TestIdPrefix}.Connector`
			})
		})
	})
end