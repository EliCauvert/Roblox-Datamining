-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local AppContextModule = require(PurchasePrompt.Utils.AppContext)
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface

return function(p1)
	-- upvalues: AppContextModule (copy), ProductPurchaseSurface (copy)
	return if p1 and p1.surface then p1.surface elseif AppContextModule.get() == AppContextModule.Enum.IN_EXPERIENCE then ProductPurchaseSurface.InExperience else ProductPurchaseSurface.Unknown
end