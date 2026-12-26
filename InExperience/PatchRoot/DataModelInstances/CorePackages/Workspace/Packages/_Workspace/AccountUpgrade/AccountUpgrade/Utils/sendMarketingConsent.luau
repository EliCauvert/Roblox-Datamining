-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local PromiseModule = require(Parent.Promise)
local LegallySensitiveContentModule = require(Parent.LegallySensitiveContent)
local AccountUpgradeAnalyticsModule = require(AccountUpgrade.Analytics.AccountUpgradeAnalytics)
local _ = require(AccountUpgrade.AccountUpgradeFlow)
local _ = require(AccountUpgrade.AccountUpgradeSurface)
local FIntAccountUpgradeMarketingConsentWriteDelayMsModule = require(AccountUpgrade.Flags.FIntAccountUpgradeMarketingConsentWriteDelayMs)
local UserSetting = LegallySensitiveContentModule.UserSetting
local Config = {
	channelSettings = { { channelName = "Email", setting = "Enabled" } }
}

local function noop() end

local function getStatusCode(p1) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	return if type(p1) == "table" then p1.statusCode else nil
end

local function getErrorMessage(p1) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	return if type(p1) == "table" and type(p1.message) == "string" then p1.message else tostring(p1)
end

local function waitForWriteDelay()
	-- upvalues: FIntAccountUpgradeMarketingConsentWriteDelayMsModule (copy), PromiseModule (copy)
	if FIntAccountUpgradeMarketingConsentWriteDelayMsModule <= 0 then
		return PromiseModule.resolve()
	else
		return PromiseModule.delay(FIntAccountUpgradeMarketingConsentWriteDelayMsModule / 1000)
	end
end

return function(Callback, p1, p2)
	-- upvalues: PromiseModule (copy), FIntAccountUpgradeMarketingConsentWriteDelayMsModule (copy), LegallySensitiveContentModule (copy), UserSetting (copy), Config (copy), AccountUpgradeAnalyticsModule (copy), noop (copy), getErrorMessage (copy), getStatusCode (copy)
	PromiseModule.try(function()
		-- upvalues: Callback (copy), FIntAccountUpgradeMarketingConsentWriteDelayMsModule (upval), PromiseModule (upval), LegallySensitiveContentModule (upval), UserSetting (upval), Config (upval)
		local CallbackResult = Callback()
		
		return (if FIntAccountUpgradeMarketingConsentWriteDelayMsModule <= 0 then PromiseModule.resolve() else PromiseModule.delay(FIntAccountUpgradeMarketingConsentWriteDelayMsModule / 1000)):andThen(function()
			-- upvalues: LegallySensitiveContentModule (upval), UserSetting (upval), Config (upval), CallbackResult (copy)
			return LegallySensitiveContentModule.updateUserSettingV2(UserSetting.allowPromotionalOffersNotifications, Config, CallbackResult)
		end)
	end):andThen(function()
		-- upvalues: AccountUpgradeAnalyticsModule (upval), p1 (copy), p2 (copy)
		AccountUpgradeAnalyticsModule.reportMarketingConsentWriteSucceeded(p1, p2)
	end, function(p3)
		-- upvalues: AccountUpgradeAnalyticsModule (upval), p1 (copy), p2 (copy), getErrorMessage (upval), getStatusCode (upval)
		warn(`AccountUpgrade: marketing consent write failed, {getErrorMessage(p3)}`)
		AccountUpgradeAnalyticsModule.reportMarketingConsentWriteFailed(p1, p2, getStatusCode(p3))
	end):catch(noop)
end