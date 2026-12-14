local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AvatarIconModule = require(Foundation.Components.AvatarIcon)
local InternalAvatarGroupModule = require(Foundation.Components.InternalAvatarGroup)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local AvatarIconSizeModule = require(Foundation.Enums.AvatarIconSize)
local AvatarGroupTypeModule = require(Foundation.Enums.AvatarGroupType)
local UseAvatarIconVariantsModule = require(Foundation.Components.AvatarIcon.useAvatarIconVariants)

local function renderAvatarIcon(UserId, Frame, Size)
	-- upvalues: ReactModule (copy), AvatarIconModule (copy)
	return ReactModule.createElement(AvatarIconModule, {
		userId = UserId,
		key = Frame.key,
		backgroundStyle = Frame.backgroundStyle,
		backplateStyle = Frame.backplateStyle,
		size = Size,
		LayoutOrder = Frame.LayoutOrder,
		Position = Frame.Position,
		ZIndex = Frame.ZIndex,
		testId = Frame.testId
	})
end

local config = {
	max = 1e999,
	testId = "--foundation-avatar-icon-group",
	type = AvatarGroupTypeModule.Spread,
	size = AvatarIconSizeModule.Medium
}

local function AvatarIconGroup(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), AvatarIconGroup (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseAvatarIconVariantsModule (copy), AvatarGroupTypeModule (copy), AvatarIconSizeModule (copy), renderAvatarIcon (copy), WithCommonPropsModule (copy), ReactModule (copy), InternalAvatarGroupModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(4, AvatarIconGroup)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local Size = UseAvatarIconVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult1.size).container.size
	local Size1 = WithDefaultsModuleResult1.size
	local Size200 = nil
	
	if WithDefaultsModuleResult1.type == AvatarGroupTypeModule.Spread then
		Size200 = UseTokensModuleResult.Size.Size_200
	else
		local IsSizeMatch: boolean = Size1 == AvatarIconSizeModule.Large or Size1 == AvatarIconSizeModule.Medium
		Size200 = if IsSizeMatch then -UseTokensModuleResult.Size.Size_50 else -UseTokensModuleResult.Size.Size_0
	end
	local Type = WithDefaultsModuleResult1.type
	local Max = WithDefaultsModuleResult1.max
	local BackplateStyle = WithDefaultsModuleResult1.backplateStyle
	local Avatars = WithDefaultsModuleResult1.avatars
	local Size2 = WithDefaultsModuleResult.size
	local CgResultEntry: (any, any) -> any = CgResult[2]
	
	if CgResult[1] ~= Size2 then
		CgResultEntry = function(UserId, Frame)
			-- upvalues: renderAvatarIcon (upval), WithDefaultsModuleResult1 (ref)
			return renderAvatarIcon(UserId, Frame, WithDefaultsModuleResult1.size)
		end
		
		CgResult[1] = Size2
		CgResult[2] = CgResultEntry
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		isEllipsedOverflow = true,
		ref = Ref,
		type = Type,
		max = Max,
		resolvedSize = Size,
		gap = Size200,
		backplateStyle = BackplateStyle,
		avatars = Avatars,
		renderAvatar = CgResultEntry
	})
	local CgResultEntry1 = CgResult[4]
	
	if CgResult[3] ~= WithCommonPropsModuleResult then
		CgResultEntry1 = ReactModule.createElement(InternalAvatarGroupModule, WithCommonPropsModuleResult)
		CgResult[3] = WithCommonPropsModuleResult
		CgResult[4] = CgResultEntry1
	end
	return CgResultEntry1
end

return ReactModule.memo(ReactModule.forwardRef(AvatarIconGroup))