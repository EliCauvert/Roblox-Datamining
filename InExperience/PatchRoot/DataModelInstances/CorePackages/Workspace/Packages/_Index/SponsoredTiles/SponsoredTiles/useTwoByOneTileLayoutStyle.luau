local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local FoundationModule = require(Parent.Foundation)
local ButtonSize = FoundationModule.Enums.ButtonSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ResponsiveModule = require(Parent.Responsive)
local FIntLuaAppTwoByOneTileSmallScreenBreakpointModule = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileSmallScreenBreakpoint)

return function()
	-- upvalues: UseTokensFunction (copy), ResponsiveModule (copy), FIntLuaAppTwoByOneTileSmallScreenBreakpointModule (copy), ButtonSize (copy)
	local UseTokensResult = UseTokensFunction()
	local IsSmaller = ResponsiveModule.useResponsive({
		{
			Key = "Smaller",
			maxWidth = FIntLuaAppTwoByOneTileSmallScreenBreakpointModule
		}
	}) == "Smaller"
	
	return {
		leftAndRightPadding = if IsSmaller then UseTokensResult.Padding.Medium else UseTokensResult.Padding.Large,
		topAndBottomPadding = if IsSmaller then UseTokensResult.Padding.Medium else UseTokensResult.Padding.Large,
		headlineTypography = if IsSmaller then UseTokensResult.Typography.TitleLarge else UseTokensResult.Typography.HeadingMedium,
		subtitleTypography = if IsSmaller then UseTokensResult.Typography.BodySmall else UseTokensResult.Typography.BodyMedium,
		labelTypography = if IsSmaller then UseTokensResult.Typography.CaptionSmall else UseTokensResult.Typography.CaptionMedium,
		textGap = if IsSmaller then UseTokensResult.Gap.XXSmall else UseTokensResult.Gap.XSmall,
		buttonSize = if IsSmaller then ButtonSize.Small else ButtonSize.Medium,
		buttonHeight = if IsSmaller then UseTokensResult.Size.Size_800 else UseTokensResult.Size.Size_1000,
		buttonTypography = if IsSmaller then UseTokensResult.Typography.TitleSmall else UseTokensResult.Typography.TitleMedium
	}
end