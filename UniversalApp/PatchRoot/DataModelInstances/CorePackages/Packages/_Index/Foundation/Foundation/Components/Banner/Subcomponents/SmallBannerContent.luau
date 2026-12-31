local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local ActionAffordanceVariantModule = require(Foundation.Enums.ActionAffordanceVariant)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local CardContentModule = require(Foundation.Components.Card.Subcomponents.CardContent)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local IconButtonModule = require(Foundation.Components.IconButton)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local ThumbnailModule = require(script.Parent.Thumbnail)
local _ = require(script.Parent.Parent.constants)
local UseSmallBannerContentVariantsModule = require(script.Parent.useSmallBannerContentVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Icon = BuilderIconsModule.Icon

return function(p1)
	-- upvalues: UseTokensModule (copy), UseSmallBannerContentVariantsModule (copy), ReactModule (copy), ViewModule (copy), ThumbnailModule (copy), FlagsModule (copy), CardContentModule (copy), TextModule (copy), IconModule (copy), Icon (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), ActionAffordanceVariantModule (copy), IconButtonModule (copy), ButtonVariantModule (copy)
	local UseSmallBannerContentVariantsModuleResult = UseSmallBannerContentVariantsModule(UseTokensModule(), p1.density)
	local HasOnActivated = p1.onActivated ~= nil
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = UseSmallBannerContentVariantsModuleResult.container.tag,
		testId = `{p1.testId}--small-banner-content`
	}, {
		Thumbnail = if p1.thumbnail then ReactModule.createElement(ThumbnailModule, {
			LayoutOrder = 1,
			thumbnail = p1.thumbnail,
			size = UseSmallBannerContentVariantsModuleResult.thumbnail.size,
			imageTag = UseSmallBannerContentVariantsModuleResult.thumbnailImage.tag,
			testId = p1.testId
		}) else nil,
		Content = if FlagsModule.FoundationCardBannerRefresh then ReactModule.createElement(CardContentModule, {
			LayoutOrder = 2,
			description = p1.description,
			headerSize = UseSmallBannerContentVariantsModuleResult.sizing.headerSize,
			lineClamp = p1.lineClamp,
			tag = UseSmallBannerContentVariantsModuleResult.content.tag,
			testId = p1.testId,
			title = p1.title
		}) else ReactModule.createElement(ViewModule, {
			LayoutOrder = 2,
			tag = UseSmallBannerContentVariantsModuleResult.content.tag,
			testId = `{p1.testId}--small-banner-content--body`
		}, {
			Title = if p1.title then ReactModule.createElement(TextModule, {
				LayoutOrder = 1,
				Text = p1.title,
				tag = UseSmallBannerContentVariantsModuleResult.title.tag,
				testId = `{p1.testId}--title`
			}) else nil,
			Description = if p1.description then ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				Text = p1.description,
				TextTruncate = Enum.TextTruncate.AtEnd,
				sizeConstraint = UseSmallBannerContentVariantsModuleResult.description.sizeConstraint,
				tag = UseSmallBannerContentVariantsModuleResult.description.tag,
				testId = `{p1.testId}--description`
			}) else nil
		}),
		Chevron = if HasOnActivated and not p1.onClose and not p1.onOverflow then ReactModule.createElement(IconModule, {
			LayoutOrder = 3,
			name = Icon.ChevronSmallRight,
			testId = `{p1.testId}--chevron`
		}) else nil,
		Overflow = if p1.onOverflow and not p1.onClose then if FlagsModule.FoundationCardBannerRefresh then ReactModule.createElement(ActionAffordanceModule, {
			isCircular = true,
			LayoutOrder = 4,
			onActivated = p1.onOverflow,
			action = ActionAffordanceActionModule.Overflow,
			variant = ActionAffordanceVariantModule.Utility,
			size = UseSmallBannerContentVariantsModuleResult.sizing.actionSize,
			ref = p1.overflowRef,
			testId = `{p1.testId}--overflow`
		}) else ReactModule.createElement(IconButtonModule, {
			isCircular = true,
			LayoutOrder = 4,
			onActivated = p1.onOverflow,
			icon = Icon.ThreeDotsHorizontal,
			variant = ButtonVariantModule.Utility,
			size = UseSmallBannerContentVariantsModuleResult.sizing.actionSize,
			ref = p1.overflowRef,
			testId = `{p1.testId}--overflow`
		}) else nil,
		Close = if p1.onClose then if FlagsModule.FoundationCardBannerRefresh then ReactModule.createElement(ActionAffordanceModule, {
			isCircular = true,
			LayoutOrder = 4,
			onActivated = p1.onClose,
			action = ActionAffordanceActionModule.Dismiss,
			variant = ActionAffordanceVariantModule.Utility,
			size = UseSmallBannerContentVariantsModuleResult.sizing.actionSize,
			testId = `{p1.testId}--close`
		}) else ReactModule.createElement(IconButtonModule, {
			isCircular = true,
			LayoutOrder = 4,
			onActivated = p1.onClose,
			icon = Icon.X,
			variant = ButtonVariantModule.Utility,
			size = UseSmallBannerContentVariantsModuleResult.sizing.actionSize,
			testId = `{p1.testId}--close`
		}) else nil
	})
end