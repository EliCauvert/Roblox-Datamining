-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local TransferContextModule = require(CurrencyTransfers.Contexts.TransferContext)
local FoundationModule = require(Parent.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider

return function(p1)
	-- upvalues: Localization (copy), LocalizationService (copy), ReactModule (copy), LocalizationProvider (copy), FoundationProvider (copy), FoundationModule (copy), TransferContextModule (copy)
	local NewLocalization = Localization.new(LocalizationService.RobloxLocaleId)
	
	return function(p2)
		-- upvalues: ReactModule (upval), LocalizationProvider (upval), NewLocalization (copy), FoundationProvider (upval), FoundationModule (upval), TransferContextModule (upval), p1 (copy)
		return ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, {
			ReactModule.createElement(FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
				ReactModule.createElement(TransferContextModule.Provider, { value = p1.transferStore }, p2.children)
			})
		})
	end
end