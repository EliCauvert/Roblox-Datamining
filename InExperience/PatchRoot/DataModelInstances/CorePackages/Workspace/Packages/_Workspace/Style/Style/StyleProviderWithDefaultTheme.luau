-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Style = script:FindFirstAncestor("Style")
local Parent = Style.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UIBloxModule = require(Parent.UIBlox)
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Constants = UIBloxModule.App.Style.Constants
local UiModeStyleProviderModule = require(Style.UiModeStyleProvider)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Set = { withUiModeSupport = true, withDarkTheme = true }

return function(p1)
	-- upvalues: CryoModule (copy), Set (copy), UseTokensFunction (copy), ReactModule (copy), UiModeStyleProviderModule (copy), AppStyleProvider (copy), ColorMode (copy), Constants (copy), FoundationProvider (copy)
	local JoinResult = CryoModule.Dictionary.join(Set, p1)
	local HasConfig = UseTokensFunction().Config ~= nil
	local Element = ReactModule.createElement(if p1.withUiModeSupport then UiModeStyleProviderModule else AppStyleProvider, {
		style = {
			themeName = if JoinResult.withDarkTheme then ColorMode.Dark else ColorMode.Light,
			fontName = Constants.FontName.Gotham
		}
	}, JoinResult.children)
	
	if p1.withUiModeSupport or HasConfig then
		return Element
	else
		return ReactModule.createElement(FoundationProvider, {
			colorMode = if JoinResult.withDarkTheme then ColorMode.Dark else ColorMode.Light
		}, Element)
	end
end