local Parent = script:FindFirstAncestor("SponsoredTiles").Parent
local FoundationModule = require(Parent.Foundation)
local ButtonSize = FoundationModule.Enums.ButtonSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ResponsiveModule = require(Parent.Responsive)

return function()
	-- upvalues: UseTokensFunction (copy), ResponsiveModule (copy), ButtonSize (copy)
	local UseTokensResult = UseTokensFunction()
	local IsUseResponsiveResultMatch = ResponsiveModule.useResponsive({ ResponsiveModule.BreakpointConfig.sizes.Small }) == ResponsiveModule.Keys.Small
	
	return {
		padding = if IsUseResponsiveResultMatch then UseTokensResult.Padding.Medium else UseTokensResult.Padding.Large,
		headlineTypography = if IsUseResponsiveResultMatch then UseTokensResult.Typography.TitleLarge else UseTokensResult.Typography.HeadingMedium,
		subtitleTypography = if IsUseResponsiveResultMatch then UseTokensResult.Typography.BodySmall else UseTokensResult.Typography.BodyMedium,
		headlineLineHeight = if IsUseResponsiveResultMatch then UseTokensResult.Size.Size_600 else UseTokensResult.Size.Size_800,
		subtitleLineHeight = UseTokensResult.Size.Size_500,
		textGap = if IsUseResponsiveResultMatch then UseTokensResult.Gap.XXSmall else UseTokensResult.Gap.XSmall,
		buttonSize = if IsUseResponsiveResultMatch then ButtonSize.Small else ButtonSize.Medium,
		buttonHeight = if IsUseResponsiveResultMatch then UseTokensResult.Size.Size_800 else UseTokensResult.Size.Size_1000,
		buttonTypography = if IsUseResponsiveResultMatch then UseTokensResult.Typography.TitleSmall else UseTokensResult.Typography.TitleMedium
	}
end