-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local ReactModule = require(Parent.React)
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local NewLocalization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)

return function(p1)
	-- upvalues: ReactModule (copy), LocalizationProvider (copy), NewLocalization (copy), FoundationProvider (copy)
	return ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, {
		foundationProvider = ReactModule.createElement(FoundationProvider, {}, p1.children)
	})
end