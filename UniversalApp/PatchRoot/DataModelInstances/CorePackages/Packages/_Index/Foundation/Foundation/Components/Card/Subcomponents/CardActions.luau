-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local FlagsModule = require(Foundation.Utility.Flags)
local IconButtonModule = require(Foundation.Components.IconButton)
local ViewModule = require(Foundation.Components.View)
local _ = require(script.Parent.Parent.useCardVariants)
local Icon = BuilderIconsModule.Icon
local Small = InputSizeModule.Small

return function(p1)
	-- upvalues: ActionAffordanceVariantModule (copy), ReactModule (copy), ViewModule (copy), FlagsModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), Small (copy), IconButtonModule (copy), Icon (copy), ButtonVariantModule (copy)
	local OverMedia = if p1.isOverMedia then ActionAffordanceVariantModule.OverMedia else ActionAffordanceVariantModule.Utility
	
	return ReactModule.createElement(ViewModule, {
		ZIndex = 2,
		tag = p1.variantProps.actions.tag,
		AnchorPoint = if p1.isInline then nil else Vector2.new(1, 0),
		Position = if p1.isInline then nil else UDim2.fromScale(1, 0),
		LayoutOrder = if p1.isInline then 2 else nil,
		testId = `{p1.testId}--actions`
	}, {
		Overflow = if p1.onOverflow then if FlagsModule.FoundationCardActionAffordance then ReactModule.createElement(ActionAffordanceModule, {
			isCircular = true,
			LayoutOrder = 1,
			onActivated = p1.onOverflow,
			action = ActionAffordanceActionModule.Overflow,
			variant = OverMedia,
			size = Small,
			ref = p1.overflowRef,
			testId = `{p1.testId}--overflow`
		}) else ReactModule.createElement(IconButtonModule, {
			isCircular = true,
			LayoutOrder = 1,
			onActivated = p1.onOverflow,
			icon = Icon.ThreeDotsHorizontal,
			variant = if p1.isOverMedia then ButtonVariantModule.OverMedia else ButtonVariantModule.Utility,
			size = Small,
			ref = p1.overflowRef,
			testId = `{p1.testId}--overflow`
		}) else nil,
		Close = if p1.onClose then if FlagsModule.FoundationCardActionAffordance then ReactModule.createElement(ActionAffordanceModule, {
			isCircular = true,
			LayoutOrder = 2,
			onActivated = p1.onClose,
			action = ActionAffordanceActionModule.Dismiss,
			variant = OverMedia,
			size = Small,
			testId = `{p1.testId}--close`
		}) else ReactModule.createElement(IconButtonModule, {
			isCircular = true,
			LayoutOrder = 2,
			onActivated = p1.onClose,
			icon = Icon.X,
			variant = if p1.isOverMedia then ButtonVariantModule.OverMedia else ButtonVariantModule.Utility,
			size = Small,
			testId = `{p1.testId}--close`
		}) else nil
	})
end