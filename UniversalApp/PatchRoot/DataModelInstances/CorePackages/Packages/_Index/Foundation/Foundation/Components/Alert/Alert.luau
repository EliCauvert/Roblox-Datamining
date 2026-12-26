-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local AlertConstantsModule = require(Foundation.Components.AlertActions.AlertConstants)
local AlertSeverityModule = require(Foundation.Enums.AlertSeverity)
local AlertVariantModule = require(Foundation.Enums.AlertVariant)
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BreakpointConfigModule = require(Foundation.Utility.Responsive.BreakpointConfig)
local ButtonGroupModule = require(Foundation.Components.ButtonGroup)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LinkModule = require(Foundation.Components.Link)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextModule = require(Foundation.Components.Text)
local TextOverflowModule = require(Foundation.Enums.TextOverflow)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseAlertVariantsModule = require(script.Parent.useAlertVariants)
local IconVariant = BuilderIconsModule.IconVariant
local Data = {
	testId = "--foundation-alert",
	variant = AlertVariantModule.Feedback,
	severity = AlertSeverityModule.Info
}
local Map = {
	[AlertVariantModule.Standard] = AlertVariantModule.Feedback,
	[AlertVariantModule.Emphasis] = AlertVariantModule.Feedback
}
local Width = BreakpointConfigModule.widths[BreakpointModule.XSmall]

local function getTrailingLabels(Link, Actions) --[[ Line: 106 | Recovered 1 call inlined by the compiler ]]
	return if Link then Link.text elseif Actions then `{Actions.primary.text}|{if Actions.secondary then Actions.secondary.text else ""}` else ""
end

local function WrappingRichText(Frame)
	-- upvalues: ReactModule (copy), TextModule (copy), ViewModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local AlertWidth = Frame.alertWidth
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: AlertWidth (copy), UseStateResult2 (copy)
		local X = Frame.AbsoluteSize.X
		
		if AlertWidth <= 0 or X <= AlertWidth then
			UseStateResult2(X)
		end
	end, { AlertWidth })
	
	return ReactModule.createElement(ViewModule, {
		tag = Frame.slot.tag,
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = UseResult
	}, {
		[`Label-{math.floor(UseStateResult)}`] = ReactModule.createElement(TextModule, {
			RichText = true,
			Text = Frame.text,
			tag = { ["size-full-0"] = true, [Frame.slot.tag] = true },
			padding = Frame.slot.padding,
			sizeConstraint = if UseStateResult > 0 then { MaxSize = Vector2.new(UseStateResult, math.huge) } else nil,
			stateLayer = Frame.stateLayer,
			onActivated = Frame.onActivated,
			testId = Frame.testId
		})
	})
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), Map (copy), ReactModule (copy), Width (copy), UseAlertVariantsModule (copy), ButtonVariantModule (copy), AlertConstantsModule (copy), IconVariant (copy), AlertSeverityModule (copy), IsBuilderIconModule (copy), IconModule (copy), IconSizeModule (copy), ViewModule (copy), WrappingRichText (copy), TextModule (copy), FlagsModule (copy), LinkModule (copy), TextOverflowModule (copy), EscapeRichTextModule (copy), StateLayerAffordanceModule (copy), ButtonGroupModule (copy), InputSizeModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy), WithCommonPropsModule (copy), AlertVariantModule (copy), getTrailingLabels (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local Entry = Map[WithDefaultsModuleResult.variant] or WithDefaultsModuleResult.variant
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.zero)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy), WithDefaultsModuleResult (copy)
		UseStateResult2(Frame.AbsoluteSize)
		
		if WithDefaultsModuleResult.onAbsoluteSizeChanged then
			WithDefaultsModuleResult.onAbsoluteSizeChanged(Frame)
		end
	end, { WithDefaultsModuleResult.onAbsoluteSizeChanged })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.X)
	end, {})
	local Link = WithDefaultsModuleResult.link
	local Actions = WithDefaultsModuleResult.actions
	local TrailingLabels = getTrailingLabels(Link, Actions)
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy)
		if UseRefResult.current then
			UseStateResult2_1(0)
		end
		UseRefResult.current = true
	end, { TrailingLabels })
	local ScaledX = UseStateResult.X * 0.3
	local IsXBelow: boolean = UseStateResult.X > 0 and UseStateResult.X <= Width or ScaledX > 0 and ScaledX < UseStateResult1
	local UseAlertVariantsModuleResult = UseAlertVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.severity, Entry, IsXBelow)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), ButtonVariantModule (upval)
		if not WithDefaultsModuleResult.actions then
			return nil
		end
		local List = {
			{
				text = WithDefaultsModuleResult.actions.primary.text,
				onActivated = WithDefaultsModuleResult.actions.primary.onActivated,
				variant = ButtonVariantModule.Standard
			}
		}
		
		if WithDefaultsModuleResult.actions.secondary then
			table.insert(List, {
				text = WithDefaultsModuleResult.actions.secondary.text,
				onActivated = WithDefaultsModuleResult.actions.secondary.onActivated,
				variant = ButtonVariantModule.Utility
			})
		end
		return List
	end, { WithDefaultsModuleResult.actions })
	local SeverityToIconEntry = AlertConstantsModule.SEVERITY_TO_ICON[WithDefaultsModuleResult.severity]
	local Filled = IconVariant.Filled
	local IconBackplate = UseAlertVariantsModuleResult.iconBackplate
	local Icon = WithDefaultsModuleResult.icon
	
	if Icon ~= nil and WithDefaultsModuleResult.severity == AlertSeverityModule.Info then
		local Icon1 = if typeof(Icon) == "string" then Icon else Icon.name
		
		if IsBuilderIconModule(Icon1) then
			SeverityToIconEntry = Icon1
			Filled = if typeof(Icon) == "table" and Icon.variant then Icon.variant else IconVariant.Filled
			IconBackplate = nil
		end
	end
	local Element = ReactModule.createElement(IconModule, {
		LayoutOrder = 2,
		ZIndex = 2,
		name = SeverityToIconEntry,
		size = IconSizeModule.Medium,
		variant = Filled,
		style = UseAlertVariantsModuleResult.icon.style,
		testId = `{WithDefaultsModuleResult.testId}--icon`
	})
	local Element1 = ReactModule.createElement(ViewModule, {
		tag = "align-y-center size-0-800 auto-x",
		LayoutOrder = 1
	}, {
		Content = if IconBackplate then ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			Size = UseAlertVariantsModuleResult.iconFrame.Size
		}, {
			Backplate = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				ZIndex = 1,
				Size = IconBackplate.Size,
				Position = IconBackplate.Position,
				tag = IconBackplate.tag,
				backgroundStyle = IconBackplate.backgroundStyle,
				testId = `{WithDefaultsModuleResult.testId}--icon-backplate`
			}),
			Icon = Element
		}) else Element
	})
	local Element2 = if WithDefaultsModuleResult.richText then ReactModule.createElement(WrappingRichText, {
		LayoutOrder = 2,
		slot = UseAlertVariantsModuleResult.message,
		text = WithDefaultsModuleResult.text,
		testId = `{WithDefaultsModuleResult.testId}--message`,
		alertWidth = UseStateResult.X
	}) else ReactModule.createElement(TextModule, {
		LayoutOrder = 2,
		Text = WithDefaultsModuleResult.text,
		tag = UseAlertVariantsModuleResult.message.tag,
		padding = UseAlertVariantsModuleResult.message.padding,
		testId = `{WithDefaultsModuleResult.testId}--message`
	})
	local UseResult2 = if IsXBelow then nil else UseResult1
	local Element21 = if WithDefaultsModuleResult.link and FlagsModule.FoundationAlertUseLink then ReactModule.createElement(ViewModule, {
		LayoutOrder = 3,
		tag = UseAlertVariantsModuleResult.linkContainer.tag,
		padding = UseAlertVariantsModuleResult.link.padding,
		onAbsoluteSizeChanged = UseResult2
	}, {
		Link = ReactModule.createElement(LinkModule, {
			hasUnderline = true,
			text = WithDefaultsModuleResult.link.text,
			onActivated = WithDefaultsModuleResult.link.onActivated,
			textOverflow = if IsXBelow then TextOverflowModule.Wrap else TextOverflowModule.None,
			testId = `{WithDefaultsModuleResult.testId}--link`
		})
	}) elseif WithDefaultsModuleResult.link then if IsXBelow then ReactModule.createElement(WrappingRichText, {
		LayoutOrder = 3,
		slot = UseAlertVariantsModuleResult.link,
		text = `<u>{EscapeRichTextModule(WithDefaultsModuleResult.link.text)}</u>`,
		testId = `{WithDefaultsModuleResult.testId}--link`,
		alertWidth = UseStateResult.X,
		onActivated = WithDefaultsModuleResult.link.onActivated,
		stateLayer = { affordance = StateLayerAffordanceModule.None }
	}) else ReactModule.createElement(TextModule, {
		RichText = true,
		LayoutOrder = 3,
		Text = `<u>{EscapeRichTextModule(WithDefaultsModuleResult.link.text)}</u>`,
		tag = UseAlertVariantsModuleResult.link.tag,
		padding = UseAlertVariantsModuleResult.link.padding,
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		onActivated = WithDefaultsModuleResult.link.onActivated,
		testId = `{WithDefaultsModuleResult.testId}--link`,
		onAbsoluteSizeChanged = UseResult2
	}) elseif UseMemoResult then ReactModule.createElement(ButtonGroupModule, {
		LayoutOrder = 3,
		buttons = UseMemoResult,
		size = InputSizeModule.Small,
		testId = `{WithDefaultsModuleResult.testId}--actions`,
		onAbsoluteSizeChanged = UseResult2
	}) else nil
	local Element3 = if WithDefaultsModuleResult.onClose then if FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
		LayoutOrder = 4,
		onActivated = WithDefaultsModuleResult.onClose,
		action = ActionAffordanceActionModule.Dismiss,
		size = InputSizeModule.Small,
		variant = ActionAffordanceVariantModule.Utility,
		testId = `{WithDefaultsModuleResult.testId}--close`
	}) else ReactModule.createElement(CloseAffordanceModule, {
		LayoutOrder = 4,
		onActivated = WithDefaultsModuleResult.onClose,
		size = InputSizeModule.Small,
		variant = CloseAffordanceVariantModule.Utility,
		testId = `{WithDefaultsModuleResult.testId}--close`
	}) else nil
	local Data1 = if IsXBelow then {
		Icon = Element1,
		Stack = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseAlertVariantsModuleResult.stack.tag,
			testId = `{WithDefaultsModuleResult.testId}--stack`
		}, { Message = Element2, Trailing = Element21 }),
		Close = Element3
	} else {
		Icon = Element1,
		Message = Element2,
		Trailing = Element21,
		Close = Element3
	}
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseAlertVariantsModuleResult.container.tag,
		backgroundStyle = UseAlertVariantsModuleResult.container.backgroundStyle,
		ref = Ref
	})
	WithCommonPropsModuleResult.onAbsoluteSizeChanged = UseResult
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, if Entry == AlertVariantModule.System then {
		TopBorder = ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			Size = UseAlertVariantsModuleResult.border.Size,
			backgroundStyle = UseAlertVariantsModuleResult.border.backgroundStyle,
			testId = `{WithDefaultsModuleResult.testId}--top-border`
		}),
		Main = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseAlertVariantsModuleResult.main.tag
		}, Data1),
		BottomBorder = ReactModule.createElement(ViewModule, {
			LayoutOrder = 3,
			Size = UseAlertVariantsModuleResult.border.Size,
			backgroundStyle = UseAlertVariantsModuleResult.border.backgroundStyle,
			testId = `{WithDefaultsModuleResult.testId}--bottom-border`
		})
	} else Data1)
end))