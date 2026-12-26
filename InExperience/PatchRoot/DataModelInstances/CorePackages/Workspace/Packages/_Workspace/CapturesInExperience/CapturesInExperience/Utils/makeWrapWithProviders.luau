-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local FoundationModule = require(Parent1.Foundation)
local Localization = require(Parent1.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent1.Localization).LocalizationProvider
local ReactModule = require(Parent1.React)
local RoactModule = require(Parent1.Roact)
local RoactRoduxModule = require(Parent1.RoactRodux)
local StyleModule = require(Parent1.Style)
local FoundationProvider = FoundationModule.FoundationProvider
local StyleProviderWithDefaultTheme = StyleModule.StyleProviderWithDefaultTheme
local CapturesContextModule = require(Parent.Context.CapturesContext)
local CapturesPolicyModule = require(Parent.App.CapturesPolicy)
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.Types)

return function(Store, p1)
	-- upvalues: ReactModule (copy), FoundationProvider (copy), FoundationModule (copy), RoactModule (copy), RoactRoduxModule (copy), CapturesPolicyModule (copy), StyleProviderWithDefaultTheme (copy), LocalizationProvider (copy), Localization (copy), CapturesContextModule (copy), ConstantsModule (copy)
	local function v15(Name, p2)
		-- upvalues: ReactModule (upval)
		if Name then
			return ReactModule.createElement("Folder", { Name = Name }, p2)
		else
			return p2
		end
	end
	
	return function(Target, Value, p2, Name, p3)
		-- upvalues: ReactModule (upval), FoundationProvider (upval), FoundationModule (upval), RoactModule (upval), RoactRoduxModule (upval), Store (copy), CapturesPolicyModule (upval), StyleProviderWithDefaultTheme (upval), LocalizationProvider (upval), Localization (upval), p1 (copy), CapturesContextModule (upval), v15 (copy), ConstantsModule (upval)
		return RoactModule.mount(ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = Store }, {
			PolicyProvider = RoactModule.createElement(CapturesPolicyModule.Provider, { policy = { CapturesPolicyModule.Mapper } }, {
				StyleProvider = ReactModule.createElement(StyleProviderWithDefaultTheme, { withDarkTheme = true }, {
					LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
						localization = Localization.new(p1.LocalizationService.RobloxLocaleId)
					}, {
						ContextProvider = RoactModule.createElement(CapturesContextModule.Provider, { value = Value }, {
							Portal = RoactModule.createElement(RoactModule.Portal, { target = Target }, v15(Name, if p3 and p3.withFoundationProvider == false then p2 else {
								FoundationProvider = ReactModule.createElement(FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, { p2 })
							}))
						})
					})
				})
			})
		}), nil, ConstantsModule.ReactName)
	end
end