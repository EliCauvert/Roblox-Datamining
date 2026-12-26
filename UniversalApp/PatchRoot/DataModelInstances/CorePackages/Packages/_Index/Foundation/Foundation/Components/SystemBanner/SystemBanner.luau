-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local AlertActionsModule = require(Foundation.Components.AlertActions)
local AlertConstantsModule = require(Foundation.Components.AlertActions.AlertConstants)
local _ = require(Foundation.Enums.AlertSeverity)
local AlertVariantModule = require(Foundation.Enums.AlertVariant)
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BuilderIconsModule = require(Parent.BuilderIcons)
local _ = require(Foundation.Enums.ButtonVariant)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local IconVariant = BuilderIconsModule.IconVariant
local InputSizeModule = require(Foundation.Enums.InputSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useBreakpoint)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseSystemBannerVariantsModule = require(script.Parent.useSystemBannerVariants)
local SeverityToIcon = AlertConstantsModule.SEVERITY_TO_ICON
local Data = {
	testId = "--foundation-system-banner",
	variant = AlertVariantModule.Standard
}
local Map = {
	[AlertVariantModule.System] = AlertVariantModule.Standard,
	[AlertVariantModule.Feedback] = AlertVariantModule.Standard
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), Map (copy), UseSystemBannerVariantsModule (copy), ReactModule (copy), ReactUtilsModule (copy), UseBreakpointModule (copy), BreakpointModule (copy), AlertActionsModule (copy), ViewModule (copy), WithCommonPropsModule (copy), PresentationContextModule (copy), IconModule (copy), SeverityToIcon (copy), IconSizeModule (copy), IconVariant (copy), TextModule (copy), FlagsModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), InputSizeModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseSystemBannerVariantsModuleResult = UseSystemBannerVariantsModule(UseTokensModuleResult, Map[WithDefaultsModuleResult.variant] or WithDefaultsModuleResult.variant, WithDefaultsModuleResult.severity)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(p2, UseStateResult2)
	local IsUseBreakpointModuleResultMatch = UseBreakpointModule(UseStateResult) == BreakpointModule.XSmall
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), AlertActionsModule (upval), WithDefaultsModuleResult (copy), IsUseBreakpointModuleResultMatch (copy), UseTokensModuleResult (copy)
		return (ReactModule.createElement(AlertActionsModule, {
			LayoutOrder = 3,
			actions = WithDefaultsModuleResult.actions,
			testId = `{WithDefaultsModuleResult.testId}--actions`,
			tag = {
				["row gap-small auto-xy"] = true,
				["align-x-left"] = IsUseBreakpointModuleResultMatch,
				["align-x-right"] = not IsUseBreakpointModuleResultMatch
			},
			padding = if IsUseBreakpointModuleResultMatch then { top = UDim.new(0, UseTokensModuleResult.Gap.Small) } else nil
		}))
	end, {
		WithDefaultsModuleResult.actions,
		WithDefaultsModuleResult.testId,
		IsUseBreakpointModuleResultMatch,
		UseTokensModuleResult.Gap.Small
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseSystemBannerVariantsModuleResult (copy)
		return {
			colorNamespace = UseSystemBannerVariantsModuleResult.container.colorNamespace
		}
	end, {
		UseSystemBannerVariantsModuleResult.container.colorNamespace
	})
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = {
			[UseSystemBannerVariantsModuleResult.container.tag] = true,
			["align-y-center"] = WithDefaultsModuleResult.title == "" or WithDefaultsModuleResult.description == nil,
			["align-y-top"] = WithDefaultsModuleResult.title ~= "" and WithDefaultsModuleResult.description ~= nil
		},
		ref = UseComposedRefResult
	}), ReactModule.createElement(PresentationContextModule.Provider, { value = UseMemoResult1 }, {
		Icon = ReactModule.createElement(IconModule, {
			LayoutOrder = 1,
			name = SeverityToIcon[WithDefaultsModuleResult.severity],
			size = IconSizeModule.Large,
			variant = IconVariant.Filled,
			style = UseSystemBannerVariantsModuleResult.icon.style,
			testId = `{WithDefaultsModuleResult.testId}--icon`
		}),
		Content = ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = {
				["fill auto-xy"] = true,
				col = IsUseBreakpointModuleResultMatch,
				row = not IsUseBreakpointModuleResultMatch
			},
			testId = `{WithDefaultsModuleResult.testId}--content`
		}, {
			Text = ReactModule.createElement(ViewModule, { LayoutOrder = 2, tag = "col auto-xy" }, {
				Title = if WithDefaultsModuleResult.title == "" then nil else ReactModule.createElement(TextModule, {
					LayoutOrder = 1,
					Text = WithDefaultsModuleResult.title,
					textStyle = UseSystemBannerVariantsModuleResult.title.style,
					tag = UseSystemBannerVariantsModuleResult.title.tag,
					testId = `{WithDefaultsModuleResult.testId}--title`
				}),
				Description = if WithDefaultsModuleResult.description then ReactModule.createElement(TextModule, {
					LayoutOrder = 2,
					Text = WithDefaultsModuleResult.description,
					textStyle = UseSystemBannerVariantsModuleResult.description.style,
					tag = UseSystemBannerVariantsModuleResult.description.tag,
					testId = `{WithDefaultsModuleResult.testId}--description`
				}) else nil,
				Actions = if IsUseBreakpointModuleResultMatch then UseMemoResult else nil
			})
		}),
		Actions = if IsUseBreakpointModuleResultMatch then nil else UseMemoResult,
		Close = if WithDefaultsModuleResult.onClose == nil then nil elseif FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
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
		})
	}))
end))