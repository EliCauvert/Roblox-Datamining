-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Icon = BuilderIconsModule.Icon
local ButtonModule = require(Foundation.Components.Button)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-empty",
	icon = {
		name = "icons/status/oof_xlarge",
		size = IconSizeModule.Large
	},
	text = TranslatorModule:FormatByKey("CommonUI.Controls.NoResultsFound"),
	button = {
		onActivated = nil,
		icon = Icon.TwoArrowsSpinClockwise,
		text = TranslatorModule:FormatByKey("CommonUI.Controls.Action.Refresh")
	}
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), IconModule (copy), TextModule (copy), ButtonModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "col align-x-center align-y-center gap-small size-full auto-xy",
		ref = Ref
	}), {
		Icon = ReactModule.createElement(IconModule, {
			LayoutOrder = 1,
			name = WithDefaultsModuleResult.icon.name,
			size = WithDefaultsModuleResult.icon.size,
			style = UseTokensModuleResult.Color.Content.Default
		}),
		Text = ReactModule.createElement(TextModule, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
			Text = WithDefaultsModuleResult.text,
			testId = `{WithDefaultsModuleResult.testId}--text`
		}),
		Button = if WithDefaultsModuleResult.button and WithDefaultsModuleResult.button.onActivated then ReactModule.createElement(ButtonModule, {
			LayoutOrder = 3,
			text = WithDefaultsModuleResult.button.text,
			icon = WithDefaultsModuleResult.button.icon,
			onActivated = WithDefaultsModuleResult.button.onActivated
		}) else nil
	})
end))