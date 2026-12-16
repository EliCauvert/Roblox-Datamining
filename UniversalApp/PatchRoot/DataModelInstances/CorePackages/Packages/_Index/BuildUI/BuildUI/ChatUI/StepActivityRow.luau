local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatScrollAnchorContextModule = require(script.Parent.ChatScrollAnchorContext)
local EscapeRichTextModule = require(script.Parent.escapeRichText)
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

return function(Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ChatScrollAnchorContextModule (copy), ChatCoreModule (copy), EscapeRichTextModule (copy), View (copy), StateLayer (copy), Icon (copy), IconName (copy), IconSize (copy), Progress (copy), ProgressShape (copy), ProgressSize (copy), Text (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseBindingResult = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseContextResult = ReactModule.useContext(ChatScrollAnchorContextModule)
	local UseContextResult1 = ReactModule.useContext(ChatCoreModule.TurnWorkTelemetryContext)
	local Size500: number = UseTokensResult.Size.Size_500
	local Body = Frame.body
	local IsNotBodyMatch: boolean = Body ~= nil and Body ~= ""
	local IsIsExpanded = Frame.isExpanded == true
	local OnToggleFunction = Frame.onToggle
	local Index = Frame.index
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
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = `ChatUI.TurnWork.Step.{Index}`
	}, {
		Step = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-top gap-small size-full-0 auto-y",
			testId = "ChatUI.StepActivityRow.Summary",
			ref = UseRefResult,
			onActivated = if IsNotBodyMatch then UseResult else nil,
			stateLayer = StateLayer
		}, {
			Marker = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "align-x-center align-y-center",
				Size = UDim2.fromOffset(Size500, Size500)
			}, {
				Check = if Frame.isRunning == true or Frame.isFailed == true then nil else ReactModule.createElement(Icon, {
					testId = "ChatUI.StepActivityRow.Check",
					name = IconName.Check,
					size = IconSize.Medium,
					style = UseTokensResult.Color.Content.Default
				}),
				Failed = if Frame.isRunning == true or Frame.isFailed ~= true then nil else ReactModule.createElement(Icon, {
					testId = "ChatUI.StepActivityRow.Failed",
					name = IconName.X,
					size = IconSize.Medium,
					style = UseTokensResult.Color.Content.Default
				}),
				Spinner = if Frame.isRunning == true then ReactModule.createElement(View, {
					tag = "auto-xy clip",
					GroupTransparency = UseBindingResult
				}, {
					Progress = ReactModule.createElement(Progress, {
						testId = "ChatUI.StepActivityRow.Spinner",
						shape = ProgressShape.Circle,
						size = ProgressSize.Small
					})
				}) else nil
			}),
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				RichText = true,
				tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
				testId = "ChatUI.StepActivityRow.Title",
				Text = Text1
			}),
			Chevron = if IsNotBodyMatch then ReactModule.createElement(View, {
				LayoutOrder = 3,
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_300, Size500)
			}, {
				Icon = ReactModule.createElement(Icon, {
					testId = "ChatUI.StepActivityRow.Chevron",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					name = if IsIsExpanded then IconName.ChevronSmallUp else IconName.ChevronSmallDown,
					size = IconSize.XSmall,
					style = UseTokensResult.Color.Content.Muted
				}),
				HitArea = ReactModule.createElement(View, {
					testId = "ChatUI.StepActivityRow.ChevronHitArea",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, UseTokensResult.Size.Size_800),
					onActivated = UseResult,
					selection = { Selectable = false },
					stateLayer = StateLayer
				})
			}) else nil
		}),
		Body = if IsIsExpanded and IsNotBodyMatch then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row gap-small size-full-0 auto-y padding-y-xxsmall"
		}, {
			Gutter = ReactModule.createElement(View, { LayoutOrder = 1, Size = UDim2.fromOffset(Size500, 0) }),
			Text = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "fill auto-y text-body-small text-wrap text-align-x-left content-muted",
				testId = "ChatUI.StepActivityRow.Body",
				Text = Body
			}, {
				Rail = if Frame.isLast == true then nil else ReactModule.createElement(View, {
					tag = "bg-shift-400",
					testId = "ChatUI.StepActivityRow.Rail",
					Position = UDim2.fromOffset(-(UseTokensResult.Gap.Small + Size500 / 2), 0),
					Size = UDim2.new(0, 1, 1, 0)
				})
			})
		}) else nil,
		Connector = if Frame.isLast == true then nil else ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "align-x-center align-y-center",
			Size = UDim2.fromOffset(Size500, UseTokensResult.Size.Size_250)
		}, {
			Line = ReactModule.createElement(View, {
				tag = "bg-shift-400",
				testId = "ChatUI.StepActivityRow.Connector",
				Size = UDim2.fromOffset(1, UseTokensResult.Size.Size_150)
			})
		})
	})
end