local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ThumbnailSizeModule = require(Foundation.Enums.ThumbnailSize)
local ThumbnailTypeModule = require(Foundation.Enums.ThumbnailType)
local GetRbxThumbModule = require(Foundation.Utility.getRbxThumb)
local UseAvatarIconVariantsModule = require(script.Parent.useAvatarIconVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local config = {
	testId = "--foundation-avatar-icon",
	size = require(Foundation.Enums.AvatarIconSize).Medium
}
local list = {
	function(p1)
		-- upvalues: GetRbxThumbModule (copy), ThumbnailTypeModule (copy), ThumbnailSizeModule (copy)
		return GetRbxThumbModule(ThumbnailTypeModule.AvatarHeadShot, p1, ThumbnailSizeModule.Medium)
	end
}

local function AvatarIcon(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), AvatarIcon (copy), WithDefaultsModule (copy), config (copy), UseAvatarIconVariantsModule (copy), UseTokensModule (copy), WithCommonPropsModule (copy), MapBindableModule (copy), list (copy), ImageModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, AvatarIcon)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseAvatarIconVariantsModuleResult = UseAvatarIconVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size, WithDefaultsModuleResult.backplateStyle)
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseAvatarIconVariantsModuleResult.container.tag,
		ref = Ref,
		stroke = UseAvatarIconVariantsModuleResult.container.stroke,
		backgroundStyle = WithDefaultsModuleResult.backplateStyle,
		Size = UDim2.fromOffset(UseAvatarIconVariantsModuleResult.container.size, UseAvatarIconVariantsModuleResult.container.size)
	})
	local MapBindableModuleResult = MapBindableModule(WithDefaultsModuleResult.userId, list[1])
	local Tag = UseAvatarIconVariantsModuleResult.avatar.tag
	local BackgroundStyle = WithDefaultsModuleResult.backgroundStyle
	local _ = CgResult[5]
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= BackgroundStyle or CgResult[2] ~= Tag or CgResult[3] ~= WithCommonPropsModuleResult or CgResult[4] ~= MapBindableModuleResult then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
			Image = MapBindableModuleResult,
			tag = Tag,
			backgroundStyle = BackgroundStyle
		})
		CgResultEntry = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Image = JsxResult })
		CgResult[1] = BackgroundStyle
		CgResult[2] = Tag
		CgResult[3] = WithCommonPropsModuleResult
		CgResult[4] = MapBindableModuleResult
		CgResult[5] = JsxResult
		CgResult[6] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(ReactModule.forwardRef(AvatarIcon))