-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local IconVariant = BuilderIconsModule.IconVariant
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Config = { testId = "--foundation-snackbar" }
local Data = { colorNamespace = ColorNamespaceModule.Inverse }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Config (copy), UseTokensModule (copy), UseScaledValueModule (copy), IconVariant (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), PresentationContextModule (copy), Data (copy), IconModule (copy), DashModule (copy), TextModule (copy), StateLayerModeModule (copy), FlagsModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), InputSizeModule (copy), ActionAffordanceVariantModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Config)
	local UseTokensModuleResult = UseTokensModule()
	local IsNotIconMatch: boolean = WithDefaultsModuleResult.icon and WithDefaultsModuleResult.icon ~= ""
	local IsNotTextMatch: boolean = WithDefaultsModuleResult.action ~= nil and WithDefaultsModuleResult.action.text ~= ""
	local IsNotTextMatch1: boolean = IsNotTextMatch or WithDefaultsModuleResult.onClose ~= nil
	local IsNotIconMatch1: boolean = IsNotIconMatch or IsNotTextMatch1
	local UseScaledValueModuleResult = UseScaledValueModule(371)
	local UseScaledValueModuleResult1 = UseScaledValueModule(if IsNotIconMatch then 304 else 272)
	local Data1 = if typeof(WithDefaultsModuleResult.icon) == "string" then {
		name = WithDefaultsModuleResult.icon,
		variant = IconVariant.Regular
	} else WithDefaultsModuleResult.icon
	local Action = WithDefaultsModuleResult.action
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = if IsNotTextMatch1 then UDim2.fromOffset(UseScaledValueModuleResult, 0) else UDim2.fromOffset(0, 0),
		sizeConstraint = if IsNotTextMatch1 then nil else {
			MinSize = Vector2.new(0, 0),
			MaxSize = Vector2.new(UseScaledValueModuleResult1, math.huge)
		},
		tag = {
			["row align-y-center gap-large padding-y-xsmall radius-medium bg-system-contrast"] = true,
			["padding-left-large"] = not IsNotIconMatch1,
			["padding-left-medium"] = IsNotIconMatch1,
			["auto-xy padding-right-large"] = not IsNotTextMatch1,
			["auto-y padding-right-small"] = IsNotTextMatch1
		},
		ref = Ref
	}), ReactModule.createElement(PresentationContextModule.Provider, { value = Data }, {
		Content = ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "row align-y-center fill gap-small auto-xy padding-y-small",
			testId = `{WithDefaultsModuleResult.testId}--content`
		}, {
			Icon = if IsNotIconMatch then ReactModule.createElement(IconModule, DashModule.join(Data1, {
				LayoutOrder = 1,
				style = UseTokensModuleResult.Inverse.Content.Emphasis,
				testId = `{WithDefaultsModuleResult.testId}--icon`
			})) else nil,
			Title = ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				tag = "fill auto-xy text-caption-large text-wrap text-align-x-left text-truncate-split content-inverse-emphasis",
				Text = WithDefaultsModuleResult.title,
				sizeConstraint = {
					MinSize = Vector2.new(0, 0),
					MaxSize = Vector2.new(math.huge, UseTokensModuleResult.Typography.CaptionLarge.FontSize * UseTokensModuleResult.Typography.CaptionLarge.LineHeight * 2)
				},
				testId = `{WithDefaultsModuleResult.testId}--title`
			})
		}),
		Buttons = if IsNotTextMatch1 then ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = "row align-y-center gap-xsmall auto-xy",
			testId = `{WithDefaultsModuleResult.testId}--buttons`
		}, {
			Action = if IsNotTextMatch then ReactModule.createElement(TextModule, {
				LayoutOrder = 1,
				tag = "auto-xy padding-small text-label-medium radius-medium content-inverse-link",
				onActivated = Action.onActivated,
				stateLayer = { mode = StateLayerModeModule.Inverse },
				Text = Action.text,
				testId = `{WithDefaultsModuleResult.testId}--action`
			}) else nil,
			CloseAffordance = if WithDefaultsModuleResult.onClose == nil then nil elseif FlagsModule.FoundationDeprecateCloseAffordance then ReactModule.createElement(ActionAffordanceModule, {
				LayoutOrder = 2,
				onActivated = WithDefaultsModuleResult.onClose,
				action = ActionAffordanceActionModule.Dismiss,
				size = InputSizeModule.Small,
				variant = ActionAffordanceVariantModule.Utility,
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			}) else ReactModule.createElement(CloseAffordanceModule, {
				LayoutOrder = 2,
				onActivated = WithDefaultsModuleResult.onClose,
				size = InputSizeModule.Small,
				variant = CloseAffordanceVariantModule.Utility,
				testId = `{WithDefaultsModuleResult.testId}--close-affordance`
			})
		}) else nil
	}))
end))