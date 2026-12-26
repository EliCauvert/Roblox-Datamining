-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseMenuModule = require(Foundation.Components.BaseMenu)
local PopoverModule = require(Foundation.Components.Popover)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputSizeModule = require(Foundation.Enums.InputSize)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local Data = {
	testId = "--foundation-menu",
	size = InputSizeModule.Medium,
	side = PopoverSideModule.Bottom,
	align = PopoverAlignModule.Start
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), ReactModule (copy), PopoverModule (copy), WithCommonPropsModule (copy), RadiusModule (copy), BaseMenuModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	
	return ReactModule.createElement(PopoverModule.Root, {
		isOpen = WithDefaultsModuleResult.isOpen,
		testId = WithDefaultsModuleResult.testId
	}, {
		Anchor = ReactModule.createElement(PopoverModule.Anchor, WithCommonPropsModule(WithDefaultsModuleResult, { anchorRef = WithDefaultsModuleResult.anchorRef }), if WithDefaultsModuleResult.anchorRef then nil else WithDefaultsModuleResult.children),
		Content = ReactModule.createElement(PopoverModule.Content, {
			hasArrow = false,
			side = {
				position = WithDefaultsModuleResult.side,
				offset = UseTokensModuleResult.Stroke.Standard + UseTokensModuleResult.Padding.Small
			},
			align = WithDefaultsModuleResult.align,
			onPressedOutside = WithDefaultsModuleResult.onPressedOutside,
			backgroundStyle = UseTokensModuleResult.Color.Surface.Surface_200,
			radius = RadiusModule.Medium,
			ref = Ref,
			selection = WithDefaultsModuleResult.selection,
			selectionGroup = WithDefaultsModuleResult.selectionGroup,
			keepMounted = WithDefaultsModuleResult.keepMounted,
			isFocusable = WithDefaultsModuleResult.isFocusable
		}, ReactModule.createElement(ReactModule.Fragment, nil, {
			Menu = ReactModule.createElement(BaseMenuModule.Root, {
				items = WithDefaultsModuleResult.items,
				size = WithDefaultsModuleResult.size,
				width = WithDefaultsModuleResult.width,
				maxHeight = WithDefaultsModuleResult.maxHeight,
				onActivated = WithDefaultsModuleResult.onActivated,
				onNestedLeafActivated = WithDefaultsModuleResult.onPressedOutside,
				radius = RadiusModule.Medium,
				isOpen = if WithDefaultsModuleResult.keepMounted then WithDefaultsModuleResult.isOpen else nil
			})
		}))
	})
end))