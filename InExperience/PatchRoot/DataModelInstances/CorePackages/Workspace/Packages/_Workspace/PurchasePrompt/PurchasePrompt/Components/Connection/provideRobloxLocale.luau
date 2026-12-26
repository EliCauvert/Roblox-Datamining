-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local Roact = require(Parent.PurchasePromptDeps).Roact
local LocalizationContextProviderModule = require(script.Parent.LocalizationContextProvider)
local Localization = require(Parent.RobloxAppLocales).Localization

return function(Callback)
	-- upvalues: Localization (copy), LocalizationService (copy), Roact (copy), LocalizationContextProviderModule (copy)
	return Roact.createElement(LocalizationContextProviderModule, {
		localizationContext = Localization.new(LocalizationService.RobloxLocaleId)
	}, { PurchasePromptApp = Callback() })
end