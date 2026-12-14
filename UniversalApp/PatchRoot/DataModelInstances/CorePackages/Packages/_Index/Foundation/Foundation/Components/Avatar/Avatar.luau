local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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
local config = {
	testId = "--foundation-avatar",
	size = AvatarSizeModule.Medium,
	userPresence = UserPresenceModule.None
}

local function Avatar(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Avatar (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseAvatarVariantsModule (copy), GetAvatarSizeModule (copy), WithCommonPropsModule (copy), MapBindableModule (copy), GetRbxThumbModule (copy), ThumbnailTypeModule (copy), ThumbnailSizeModule (copy), ImageModule (copy), StatusIndicatorModule (copy), ReactModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(18, Avatar)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseAvatarVariantsModuleResult = UseAvatarVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult1.size, WithDefaultsModuleResult1.userPresence, WithDefaultsModuleResult1.backplateStyle, UsePresentationContextResult.isIconSize)
	local AvatarSizeModule = GetAvatarSizeModule(UseTokensModuleResult, WithDefaultsModuleResult1.size, UsePresentationContextResult.isIconSize)
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		tag = UseAvatarVariantsModuleResult.container.tag,
		ref = Ref,
		backgroundStyle = UseAvatarVariantsModuleResult.container.backgroundStyle,
		stroke = UseAvatarVariantsModuleResult.container.stroke,
		Size = UDim2.fromOffset(AvatarSizeModule, AvatarSizeModule)
	})
	local MapBindableModuleResult = MapBindableModule(WithDefaultsModuleResult1.userId, function(p2)
		-- upvalues: GetRbxThumbModule (upval), ThumbnailTypeModule (upval), ThumbnailSizeModule (upval), WithDefaultsModuleResult1 (ref)
		return GetRbxThumbModule(ThumbnailTypeModule.AvatarHeadShot, p2, ThumbnailSizeModule.Medium, {
			includeProfileFrame = WithDefaultsModuleResult1.includeProfileFrame
		})
	end)
	local Tag = UseAvatarVariantsModuleResult.avatar.tag
	local BackgroundStyle = WithDefaultsModuleResult1.backgroundStyle
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--image"
	local BackgroundStyle1 = WithDefaultsModuleResult.backgroundStyle
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= BackgroundStyle1 or CgResult[2] ~= Tag or CgResult[3] ~= MapBindableModuleResult or CgResult[4] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = MapBindableModuleResult,
			tag = Tag,
			backgroundStyle = BackgroundStyle,
			testId = Text
		})
		CgResult[1] = BackgroundStyle1
		CgResult[2] = Tag
		CgResult[3] = MapBindableModuleResult
		CgResult[4] = Text
		CgResult[5] = CgResultEntry
	end
	local Indicator = nil
	if UseAvatarVariantsModuleResult.statusIndicator.isVisible then
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--status-indicator"
		local Variant = UseAvatarVariantsModuleResult.statusIndicator.variant
		local Shape = UseAvatarVariantsModuleResult.statusIndicator.shape
		local Size = UseAvatarVariantsModuleResult.statusIndicator.size
		local Mask = UseAvatarVariantsModuleResult.statusIndicatorMask.mask
		local ZIndex = UseAvatarVariantsModuleResult.statusIndicatorMask.ZIndex
		local AnchorPoint = UseAvatarVariantsModuleResult.statusIndicatorMask.AnchorPoint
		local Position = UseAvatarVariantsModuleResult.statusIndicatorMask.Position
		local CgResultEntry1 = CgResult[14]
		
		if CgResult[6] ~= Shape or CgResult[7] ~= Size or CgResult[8] ~= Variant or CgResult[9] ~= AnchorPoint or CgResult[10] ~= Position or CgResult[11] ~= ZIndex or CgResult[12] ~= Mask or CgResult[13] ~= Text1 then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				testId = Text1,
				variant = Variant,
				shape = Shape,
				size = Size,
				mask = Mask,
				ZIndex = ZIndex,
				AnchorPoint = AnchorPoint,
				Position = Position
			})
			CgResult[6] = Shape
			CgResult[7] = Size
			CgResult[8] = Variant
			CgResult[9] = AnchorPoint
			CgResult[10] = Position
			CgResult[11] = ZIndex
			CgResult[12] = Mask
			CgResult[13] = Text1
			CgResult[14] = CgResultEntry1
		end
		Indicator = CgResultEntry1
	else
		Indicator = nil
	end
	local Element = CgResult[18]
	
	if CgResult[15] ~= WithCommonPropsModuleResult or CgResult[16] ~= CgResultEntry or CgResult[17] ~= Indicator then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Image = CgResultEntry, Indicator = Indicator })
		CgResult[15] = WithCommonPropsModuleResult
		CgResult[16] = CgResultEntry
		CgResult[17] = Indicator
		CgResult[18] = Element
	end
	return Element
end

return ReactModule.memo(ReactModule.forwardRef(Avatar))