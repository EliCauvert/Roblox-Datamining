-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local RoduxModule = require(Parent.Rodux)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoactServices = require(Parent.RoactServices).RoactServices
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local Style = {
	themeName = ColorMode.Dark,
	fontName = require(Parent.Style).Constants.FontName.Gotham,
	Tokens = { Global = { Size_350 = 28, Size_500 = 40 } }
}
local Config = {
	ScreenSize = Vector2.new(500, 500),
	SetAlias = { Aliases = { byUserId = { ["1"] = "foo" } } }
}

local function v13(p1, p2)
	-- upvalues: RoduxModule (copy)
	return RoduxModule.Store.new(p2 or function(p3)
		return p3
	end, p1 or {}, { RoduxModule.thunkMiddleware })
end

local EnUs = Localization.new("en-us")

return {
	mockServices = function(p1)
		-- upvalues: ReactModule (copy), RoactRoduxModule (copy), v13 (copy), Config (copy), FoundationProvider (copy), ColorMode (copy), AppStyleProvider (copy), Style (copy), LocalizationProvider (copy), EnUs (copy), RoactServices (copy)
		return (ReactModule.createElement(RoactServices.ServiceProvider, {}, {
			storeProvider = ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = v13(Config) }, {
				foundationProvider = ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, {
					styleProvider = ReactModule.createElement(AppStyleProvider, { style = Style }, {
						localizationProvider = ReactModule.createElement(LocalizationProvider, { localization = EnUs }, p1)
					})
				})
			})
		}))
	end
}