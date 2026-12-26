-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local AppContextModule = require(PurchasePrompt.Utils.AppContext)
local TypesModule = require(PurchasePrompt.types)

return function(p1, p2, p3)
	-- upvalues: LoggingProtocolModule (copy), AppContextModule (copy), ProductPurchaseSurface (copy), TypesModule (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(p1, 1, {
		appContext = AppContextModule.get(),
		surface = p2 or ProductPurchaseSurface.Unknown,
		productType = p3 or TypesModule.ProductTypeEnum.Unknown
	})
end