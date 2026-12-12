local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ActionAffordanceModule = require(Foundation.Components.ActionAffordance)
local CardContentModule = require(Foundation.Components.Card.Subcomponents.CardContent)
local IconButtonModule = require(Foundation.Components.IconButton)
local ImageModule = require(Foundation.Components.Image)
local MetadataModule = require(Foundation.Components.Metadata)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local ActionAffordanceActionModule = require(Foundation.Enums.ActionAffordanceAction)
local _ = require(Foundation.Enums.BannerLogoAspectRatio)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local _ = require(Foundation.Enums.CardHeaderSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local MetadataSizeModule = require(Foundation.Enums.MetadataSize)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(script.Parent.Parent.constants)
local ResolveBadgeModule = require(Foundation.Components.Card.resolveBadge)
local UseBackgroundMediaContentVariantsModule = require(script.Parent.useBackgroundMediaContentVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local Icon = BuilderIconsModule.Icon

return function(p1)
	-- upvalues: UseTokensModule (copy), ReactModule (copy), DashModule (copy), UseBackgroundMediaContentVariantsModule (copy), CardContentModule (copy), ResolveBadgeModule (copy), ViewModule (copy), ImageModule (copy), FlagsModule (copy), ActionAffordanceModule (copy), ActionAffordanceActionModule (copy), InputSizeModule (copy), IconButtonModule (copy), Icon (copy), ButtonVariantModule (copy), MetadataModule (copy), MetadataSizeModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local Metadata = p1.metadata
	local HasTop: boolean = Metadata ~= nil and (Metadata.top ~= nil or Metadata.bottom ~= nil)
	local Text = if Metadata and Metadata.top then Metadata.top.text else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Text (copy), DashModule (upval)
		return if type(Text) == "table" then DashModule.slice(Text, 1, 3) else Text
	end, { Text })
	local Logo = p1.logo
	local Image = nil
	local AspectRatio = nil
	
	if typeof(Logo) == "string" then
		Image = Logo
	elseif Logo ~= nil then
		Image = Logo.image
		AspectRatio = Logo.aspectRatio
	end
	local UseBackgroundMediaContentVariantsModuleResult = UseBackgroundMediaContentVariantsModule(UseTokensModuleResult, p1.isSmallViewport, p1.headerSize, AspectRatio, p1.isFillHeight)
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = UseBackgroundMediaContentVariantsModuleResult.root.tag,
		testId = `{p1.testId}--background-media-content`
	}, {
		Heading = ReactModule.createElement(ViewModule, {
			tag = "row align-y-top gap-medium size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Content = ReactModule.createElement(CardContentModule, {
				fillTitle = true,
				LayoutOrder = 1,
				badge = ResolveBadgeModule(p1.badge),
				description = p1.description,
				headerSize = p1.headerSize,
				lineClamp = p1.lineClamp,
				tag = UseBackgroundMediaContentVariantsModuleResult.content.tag,
				testId = p1.testId,
				title = p1.title
			}),
			Logo = if typeof(Image) == "string" then ReactModule.createElement(ImageModule, {
				LayoutOrder = 2,
				Image = Image,
				ScaleType = Enum.ScaleType.Fit,
				Size = UseBackgroundMediaContentVariantsModuleResult.logo.Size,
				testId = `{p1.testId}--logo`
			}) elseif Image == nil then nil else ReactModule.createElement(ViewModule, {
				LayoutOrder = 2,
				Size = UseBackgroundMediaContentVariantsModuleResult.logo.Size,
				testId = `{p1.testId}--logo`
			}, { Placeholder = Image }),
			Actions = if p1.onOverflow or p1.onClose then ReactModule.createElement(ViewModule, {
				tag = "row gap-small auto-xy",
				LayoutOrder = 3,
				testId = `{p1.testId}--actions`
			}, {
				Overflow = if p1.onOverflow then if FlagsModule.FoundationCardBannerRefresh then ReactModule.createElement(ActionAffordanceModule, {
					isCircular = true,
					LayoutOrder = 1,
					onActivated = p1.onOverflow,
					action = ActionAffordanceActionModule.Overflow,
					size = InputSizeModule.Small,
					ref = p1.overflowRef,
					testId = `{p1.testId}--overflow`
				}) else ReactModule.createElement(IconButtonModule, {
					isCircular = true,
					LayoutOrder = 1,
					onActivated = p1.onOverflow,
					icon = Icon.ThreeDotsHorizontal,
					variant = ButtonVariantModule.OverMedia,
					size = InputSizeModule.Small,
					ref = p1.overflowRef,
					testId = `{p1.testId}--overflow`
				}) else nil,
				Close = if p1.onClose then if FlagsModule.FoundationCardBannerRefresh then ReactModule.createElement(ActionAffordanceModule, {
					isCircular = true,
					LayoutOrder = 2,
					onActivated = p1.onClose,
					action = ActionAffordanceActionModule.Dismiss,
					size = InputSizeModule.Small,
					testId = `{p1.testId}--close`
				}) else ReactModule.createElement(IconButtonModule, {
					isCircular = true,
					LayoutOrder = 2,
					onActivated = p1.onClose,
					icon = Icon.X,
					variant = ButtonVariantModule.OverMedia,
					size = InputSizeModule.Small,
					testId = `{p1.testId}--close`
				}) else nil
			}) else nil
		}),
		Footer = if p1.secondaryButton == nil and not HasTop then nil else ReactModule.createElement(ViewModule, {
			tag = "row align-y-center gap-small size-full-0 auto-y",
			LayoutOrder = 2,
			testId = `{p1.testId}--footer`
		}, {
			Action = p1.secondaryButton,
			Spacer = ReactModule.createElement(ViewModule, { tag = "grow", LayoutOrder = 2 }),
			Metadata = if HasTop then ReactModule.createElement(ViewModule, {
				tag = "col align-x-right shrink auto-xy",
				LayoutOrder = 3,
				testId = `{p1.testId}--metadata`
			}, {
				Top = if UseMemoResult then ReactModule.createElement(MetadataModule, {
					LayoutOrder = 1,
					text = UseMemoResult,
					size = MetadataSizeModule.XSmall,
					testId = `{p1.testId}--metadata-top`
				}) else nil,
				Bottom = if Metadata and Metadata.bottom then ReactModule.createElement(MetadataModule, {
					LayoutOrder = 2,
					text = Metadata.bottom.text,
					size = MetadataSizeModule.XSmall,
					testId = `{p1.testId}--metadata-bottom`
				}) else nil
			}) else nil
		})
	})
end