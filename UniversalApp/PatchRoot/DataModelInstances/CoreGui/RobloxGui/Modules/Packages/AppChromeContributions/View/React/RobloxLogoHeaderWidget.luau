local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local BrandLogoModule = require(Parent.AppTheme.brandLogo)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return TypedReactModule.memo(function()
	-- upvalues: UseTokensFunction (copy), BrandLogoModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local UseTokensResult = UseTokensFunction()
	local BrandLogoModuleResult = BrandLogoModule(UseTokensResult)
	
	return TypedReactModule.createElement(FoundationModule.Image, {
		testId = "--topbar-roblox-logo",
		Image = BrandLogoModuleResult.image,
		imageStyle = if BrandLogoModuleResult.isTinted then UseTokensResult.Color.Content.Emphasis else nil,
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.fromOffset(BrandLogoModuleResult.size.X, BrandLogoModuleResult.size.Y)
	})
end)