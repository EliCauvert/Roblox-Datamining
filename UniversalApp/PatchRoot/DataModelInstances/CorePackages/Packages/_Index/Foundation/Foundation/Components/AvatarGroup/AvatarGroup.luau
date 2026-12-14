local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AvatarModule = require(Foundation.Components.Avatar)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InternalAvatarGroupModule = require(Foundation.Components.InternalAvatarGroup)
local _ = require(Foundation.Components.Types)
local _ = require(Foundation.Enums.UserPresence)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local AvatarGroupTypeModule = require(Foundation.Enums.AvatarGroupType)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local GetAvatarSizeModule = require(Foundation.Components.Avatar.getAvatarSize)
local config = {
	max = 1e999,
	testId = "--foundation-avatar-group",
	type = AvatarGroupTypeModule.Spread,
	size = InputSizeModule.Medium
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UsePresentationContextFunction (copy), UseTokensModule (copy), AvatarGroupTypeModule (copy), InputSizeModule (copy), GetAvatarSizeModule (copy), ReactModule (copy), AvatarModule (copy), WithCommonPropsModule (copy), InternalAvatarGroupModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(4)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseTokensModuleResult = UseTokensModule()
	local Size = WithDefaultsModuleResult1.size
	local Size200 = nil
	
	if WithDefaultsModuleResult1.type == AvatarGroupTypeModule.Spread then
		Size200 = UseTokensModuleResult.Size.Size_200
	else
		local Negated = nil
		if UsePresentationContextResult.isIconSize then
			local IsSizeMatch: boolean = Size == InputSizeModule.Large or Size == InputSizeModule.Medium
			Negated = if IsSizeMatch then -UseTokensModuleResult.Size.Size_50 else -UseTokensModuleResult.Size.Size_0
		else
			Negated = if Size == InputSizeModule.XSmall then -UseTokensModuleResult.Size.Size_50 else -UseTokensModuleResult.Size.Size_100
		end
		Size200 = Negated
	end
	local AvatarSizeModule = GetAvatarSizeModule(UseTokensModuleResult, Size, UsePresentationContextResult.isIconSize)
	local BackplateStyle = WithDefaultsModuleResult1.backplateStyle or UseTokensModuleResult.Color.Surface.Surface_0
	local Size1 = WithDefaultsModuleResult.size
	local CResultEntry: (any, any) -> any = CResult[2]
	
	if CResult[1] ~= Size1 then
		CResultEntry = function(p2, Frame)
			-- upvalues: ReactModule (upval), AvatarModule (upval), WithDefaultsModuleResult1 (ref)
			local UserPresence = nil
			local UserId = nil
			
			if typeof(p2) == "table" then
				UserPresence = p2.userPresence
				UserId = p2.userId
			else
				UserId = p2
			end
			return ReactModule.createElement(AvatarModule, {
				userId = UserId,
				key = Frame.key,
				backgroundStyle = Frame.backgroundStyle,
				backplateStyle = Frame.backplateStyle,
				size = WithDefaultsModuleResult1.size,
				userPresence = UserPresence,
				LayoutOrder = Frame.LayoutOrder,
				Position = Frame.Position,
				ZIndex = Frame.ZIndex,
				testId = Frame.testId
			})
		end
		
		CResult[1] = Size1
		CResult[2] = CResultEntry
	end
	local IsSizeMatch = Size == InputSizeModule.XSmall
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		ref = Ref,
		type = WithDefaultsModuleResult1.type,
		max = WithDefaultsModuleResult1.max,
		resolvedSize = AvatarSizeModule,
		isEllipsedOverflow = if IsSizeMatch then IsSizeMatch else UsePresentationContextResult.isIconSize and Size == InputSizeModule.Small,
		gap = Size200,
		backplateStyle = BackplateStyle,
		avatars = WithDefaultsModuleResult1.avatars,
		renderAvatar = CResultEntry
	})
	local CResultEntry1 = CResult[4]
	
	if CResult[3] ~= WithCommonPropsModuleResult then
		CResultEntry1 = ReactModule.createElement(InternalAvatarGroupModule, WithCommonPropsModuleResult)
		CResult[3] = WithCommonPropsModuleResult
		CResult[4] = CResultEntry1
	end
	return CResultEntry1
end))