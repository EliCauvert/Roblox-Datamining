-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ThumbnailSizeModule = require(Foundation.Enums.ThumbnailSize)
local ThumbnailTypeModule = require(Foundation.Enums.ThumbnailType)
local GetRbxThumbModule = require(Foundation.Utility.getRbxThumb)
local UseAvatarVariantsModule = require(script.Parent.useAvatarVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local AvatarSizeModule = require(Foundation.Enums.AvatarSize)
local UserPresenceModule = require(Foundation.Enums.UserPresence)
local GetAvatarSizeModule = require(script.Parent.getAvatarSize)
local Data = {
	testId = "--foundation-avatar",
	size = AvatarSizeModule.Medium,
	userPresence = UserPresenceModule.None
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseAvatarVariantsModule (copy), GetAvatarSizeModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), ImageModule (copy), MapBindableModule (copy), GetRbxThumbModule (copy), ThumbnailTypeModule (copy), ThumbnailSizeModule (copy), StatusIndicatorModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseAvatarVariantsModuleResult = UseAvatarVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.userPresence, WithDefaultsModuleResult.backplateStyle, UsePresentationContextResult.isIconSize)
	local AvatarSizeModule = GetAvatarSizeModule(UseTokensModuleResult, WithDefaultsModuleResult.size, UsePresentationContextResult.isIconSize)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseAvatarVariantsModuleResult.container.tag,
		ref = Ref,
		backgroundStyle = UseAvatarVariantsModuleResult.container.backgroundStyle,
		stroke = UseAvatarVariantsModuleResult.container.stroke,
		Size = UDim2.fromOffset(AvatarSizeModule, AvatarSizeModule)
	}), {
		Image = ReactModule.createElement(ImageModule, {
			Image = MapBindableModule(WithDefaultsModuleResult.userId, function(p2)
				-- upvalues: GetRbxThumbModule (upval), ThumbnailTypeModule (upval), ThumbnailSizeModule (upval), WithDefaultsModuleResult (copy)
				return GetRbxThumbModule(ThumbnailTypeModule.AvatarHeadShot, p2, ThumbnailSizeModule.Medium, {
					includeProfileFrame = WithDefaultsModuleResult.includeProfileFrame
				})
			end),
			tag = UseAvatarVariantsModuleResult.avatar.tag,
			backgroundStyle = WithDefaultsModuleResult.backgroundStyle,
			testId = `{WithDefaultsModuleResult.testId}--image`
		}),
		Indicator = if UseAvatarVariantsModuleResult.statusIndicator.isVisible then ReactModule.createElement(StatusIndicatorModule, {
			testId = `{WithDefaultsModuleResult.testId}--status-indicator`,
			variant = UseAvatarVariantsModuleResult.statusIndicator.variant,
			shape = UseAvatarVariantsModuleResult.statusIndicator.shape,
			size = UseAvatarVariantsModuleResult.statusIndicator.size,
			mask = UseAvatarVariantsModuleResult.statusIndicatorMask.mask,
			ZIndex = UseAvatarVariantsModuleResult.statusIndicatorMask.ZIndex,
			AnchorPoint = UseAvatarVariantsModuleResult.statusIndicatorMask.AnchorPoint,
			Position = UseAvatarVariantsModuleResult.statusIndicatorMask.Position
		}) else nil
	})
end))