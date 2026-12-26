-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local _ = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local FIntRobloxPlusTrialDiscountBaseDaysModule = require(RobloxSubscriptionPurchaseApp.Flags.FIntRobloxPlusTrialDiscountBaseDays)
local Config = { week = 7, month = 30, year = 365 }

local function periodToDays(Scale, p1)
	-- upvalues: Config (copy)
	return Scale * (Config[string.lower(p1 or "")] or 30)
end

return function(p1, p2, p3)
	-- upvalues: Config (copy), FIntRobloxPlusTrialDiscountBaseDaysModule (copy)
	return (if p2 == nil then FIntRobloxPlusTrialDiscountBaseDaysModule else p2 * (Config[string.lower(p3 or "")] or Config.month)) + (if p1 == nil then 0 else p1.Duration * (Config[string.lower(p1.PeriodType or "")] or Config.month))
end