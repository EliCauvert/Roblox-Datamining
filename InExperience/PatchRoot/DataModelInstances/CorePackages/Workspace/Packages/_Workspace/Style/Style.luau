-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local UIBloxModule = require(Parent.UIBlox)
local FFlagAppNavBarPerItemThemeOverride = require(Parent.SharedFlags).FFlagAppNavBarPerItemThemeOverride
local DesignTokensModule = require(script.DesignTokens)

return {
	AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider,
	Colors = require(script.Colors),
	Constants = UIBloxModule.App.Style.Constants,
	Themes = {
		DarkTheme = UIBloxModule.App.Style.Themes.DarkTheme,
		LightTheme = UIBloxModule.App.Style.Themes.LightTheme
	},
	DesignTokenProvider = DesignTokensModule.DesignTokenProvider,
	UiModeStyleProvider = require(script.UiModeStyleProvider),
	useDesignTokens = DesignTokensModule.useDesignTokens,
	mapTypographyVariantToFontEnum = DesignTokensModule.mapTypographyVariantToFontEnum,
	GetTextSize = require(script.Utils.GetTextSize),
	StyleProviderWithDefaultTheme = require(script.StyleProviderWithDefaultTheme),
	AppFoundationThemeName = require(script.AppFoundationThemeName),
	FFlagAppClassicThemeGreenButtonColors = require(script.FFlagAppClassicThemeGreenButtonColors),
	getClassicThemeTokenOverrides = require(script.getClassicThemeTokenOverrides),
	AppFonts = require(script.AppFonts),
	AppearanceContext = require(script.AppearanceContext),
	UiModeBrandThemeContext = if FFlagAppNavBarPerItemThemeOverride then require(script.UiModeBrandThemeContext) else nil,
	getSceneOverridesStore = require(script.getSceneOverridesStore),
	["jest.config"] = script["jest.config"]
}