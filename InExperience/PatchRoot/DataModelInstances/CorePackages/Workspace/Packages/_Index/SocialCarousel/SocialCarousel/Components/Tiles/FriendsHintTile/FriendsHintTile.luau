local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ConstantsModule = require(SocialCarousel.Common.Constants)
local UseXSmallTileTypographyModule = require(SocialCarousel.Hooks.useXSmallTileTypography)
local FFlagSocialCarouselXSmallTileTextModule = require(SocialCarousel.Flags.FFlagSocialCarouselXSmallTileText)
local FFlagSocialCarouselFixFriendsHintClippingModule = require(SocialCarousel.Flags.FFlagSocialCarouselFixFriendsHintClipping)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseSocialCarouselContextModule = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Text = FoundationModule.Text
local View = FoundationModule.View

return function(p1)
	-- upvalues: UseSocialCarouselContextModule (copy), FFlagSocialCarouselXSmallTileTextModule (copy), UseTokensFunction (copy), UseXSmallTileTypographyModule (copy), ConstantsModule (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), FFlagSocialCarouselFixFriendsHintClippingModule (copy), Text (copy)
	local UseSocialCarouselContextModuleResult = UseSocialCarouselContextModule()
	local UseTokensResult = if FFlagSocialCarouselXSmallTileTextModule then UseTokensFunction() else nil
	local UseXSmallTileTypographyModuleResult = if FFlagSocialCarouselXSmallTileTextModule then UseXSmallTileTypographyModule() else nil
	local Config = if FFlagSocialCarouselXSmallTileTextModule and UseXSmallTileTypographyModuleResult and UseTokensResult then {
		Font = UseTokensResult.Typography.BodySmall.Font,
		FontSize = UseTokensResult.FontSize.FontSize_200,
		LineHeight = UseTokensResult.Typography.BodySmall.LineHeight
	} else nil
	local UseLocalizationResult = UseLocalizationFunction({
		friendsHintBold = ConstantsModule.LOCALIZATION.FRIENDS_HINT_BOLD,
		friendsHintPlain = ConstantsModule.LOCALIZATION.FRIENDS_HINT_PLAIN
	})
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval)
		UseSocialCarouselContextModuleResult.onSuccessfulRender(ConstantsModule.ANALYTICS.UI_LOADING_EVENTS.EMPTY_HINT)
	end, {})
	
	return ReactModule.createElement(View, {
		BackgroundTransparency = 1,
		tag = "col auto-none align-y-center",
		Size = UDim2.new(p1.itemSize.X.Scale, if FFlagSocialCarouselFixFriendsHintClippingModule then p1.itemSize.X.Offset else p1.itemSize.X.Offset + ConstantsModule.TILE_TEXT_WIDTH, p1.itemSize.Y.Scale, if FFlagSocialCarouselXSmallTileTextModule and UseXSmallTileTypographyModuleResult then p1.itemSize.X.Offset else p1.itemSize.Y.Offset - ConstantsModule.TILE_TEXT_HEIGHT),
		LayoutOrder = p1.index
	}, {
		Content = ReactModule.createElement(View, {
			BackgroundTransparency = 1,
			tag = {
				["size-full-0 auto-y"] = FFlagSocialCarouselFixFriendsHintClippingModule,
				["auto-xy"] = not FFlagSocialCarouselFixFriendsHintClippingModule
			}
		}, {
			HintText = ReactModule.createElement(Text, {
				RichText = true,
				Text = `<b>{UseLocalizationResult.friendsHintBold}</b> {UseLocalizationResult.friendsHintPlain}`,
				fontStyle = Config,
				tag = if FFlagSocialCarouselFixFriendsHintClippingModule then "size-full-0 auto-y text-body-small text-wrap text-align-x-left" else "text-body-small text-align-x-left auto-xy text-wrap"
			})
		})
	})
end