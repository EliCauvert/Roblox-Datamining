-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local ReactModule = require(Parent.React)
local StyleModule = require(Parent.Style)
local FoundationModule = require(Parent.Foundation)
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), StyleModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy)
	return ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = p1.theme, overlayGui = p1.overlayGui }, {
		AppStyleProvider = ReactModule.createElement(StyleModule.AppStyleProvider, { style = { fontName = "Gotham", themeName = p1.theme } }, {
			LocalizationProvider = ReactModule.createElement(LocalizationProvider, {
				localization = Localization.new(LocalizationService.RobloxLocaleId)
			}, p1.children)
		})
	})
end