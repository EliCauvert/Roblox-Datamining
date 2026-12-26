-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Roact = require(script:FindFirstAncestor("PurchasePrompt").Parent.PurchasePromptDeps).Roact
local LocalizationContextModule = require(script.Parent.LocalizationContext)

return function(p1)
	-- upvalues: Roact (copy), LocalizationContextModule (copy)
	return Roact.createElement(LocalizationContextModule.Provider, { value = p1.localizationContext }, Roact.oneChild(p1[Roact.Children]))
end