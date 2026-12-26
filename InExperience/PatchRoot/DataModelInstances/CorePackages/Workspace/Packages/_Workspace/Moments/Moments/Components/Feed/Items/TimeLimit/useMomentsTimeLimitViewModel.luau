-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local SignalsReactModule = require(Parent.SignalsReact)
local GetMomentsUsageStoreModule = require(Moments.Stores.GetMomentsUsageStore)
local LogMomentsTimeLimitShownModule = require(Moments.Analytics.logMomentsTimeLimitShown)
local _ = require(script.Parent.MomentsTimeLimitView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	title = "Feature.Moments.Label.TimeLimitReachedTitle",
	description = "Feature.Moments.Description.TimeLimitReachedBody"
}
local Config1 = {
	title = "Feature.Moments.Label.MomentsOffTitle",
	description = "Feature.Moments.Description.MomentsOffBody"
}

local function isLimitChange(p1): boolean --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	local SettingsChanged = if type(p1) == "table" then p1.SettingsChanged else nil
	
	return type(SettingsChanged) == "table" and table.find(SettingsChanged, "MomentsUsageLimit") ~= nil
end

return function()
	-- upvalues: GetMomentsUsageStoreModule (copy), SignalsReactModule (copy), UseLocalizationFunction (copy), Config1 (copy), Config (copy), ReactModule (copy), LogMomentsTimeLimitShownModule (copy), RealtimeDeliveryModule (copy), isLimitChange (copy)
	local MomentsUsageStoreModule = GetMomentsUsageStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(MomentsUsageStoreModule.getLimitSeconds)
	local IsUseSignalStateResultMatch = UseSignalStateResult == 0
	local UseLocalizationResult = UseLocalizationFunction(if IsUseSignalStateResultMatch then Config1 else Config)
	ReactModule.useEffect(function()
		-- upvalues: LogMomentsTimeLimitShownModule (upval), UseSignalStateResult (copy)
		LogMomentsTimeLimitShownModule(UseSignalStateResult)
	end, { IsUseSignalStateResultMatch })
	RealtimeDeliveryModule.useRealtimeNamespace("UserSettingsChanged", function(p1)
		-- upvalues: MomentsUsageStoreModule (copy), isLimitChange (upval)
		if isLimitChange(p1) then
			MomentsUsageStoreModule.checkForMoreTime()
		end
	end, { MomentsUsageStoreModule })
	RealtimeDeliveryModule.useRealtimeConnectionStateChanged("UserSettingsChanged", function(_, p1)
		-- upvalues: MomentsUsageStoreModule (copy)
		if p1 then
			MomentsUsageStoreModule.checkForMoreTime()
		end
	end, { MomentsUsageStoreModule })
	
	return {
		title = UseLocalizationResult.title,
		description = UseLocalizationResult.description
	}
end