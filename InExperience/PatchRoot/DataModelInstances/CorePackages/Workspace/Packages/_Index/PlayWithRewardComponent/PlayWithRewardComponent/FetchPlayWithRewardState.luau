-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local HttpService = game:GetService("HttpService")
local PlayWithRewardComponent = script:FindFirstAncestor("PlayWithRewardComponent")
local PlayWithRewardTelemetryModule = require(PlayWithRewardComponent.PlayWithRewardTelemetry)
local Parent = PlayWithRewardComponent.Parent
local PromiseModule = require(Parent.Promise)
local Logger = require(Parent.Loggers).Logger
local MutedErrorFunction = require(Parent.Loggers).mutedError
local TModule = require(Parent.t)
local PlayWithRewardStateModule = require(Parent.PlayWithRewardState)
local PlayWithRewardAdData = PlayWithRewardStateModule.PlayWithRewardAdData
local SetPlayWithRewardStateFunction = PlayWithRewardStateModule.SetPlayWithRewardState
local InterfaceResult = TModule.interface({
	AdAvailabilityResult = TModule.userdata,
	ProductId = TModule.optional(TModule.string),
	ProductName = TModule.optional(TModule.string),
	ProductImageAssetId = TModule.optional(TModule.string),
	ExperimentVariantData = TModule.optional(TModule.string)
})
local InterfaceResult1 = TModule.interface({ IsEligible = TModule.boolean })

local function getDurationSinceStartFetchMs(ClockTime): number --[[ Line: 28 | Recovered 3 calls inlined by the compiler ]]
	return (os.clock() - ClockTime) * 1000
end

local function fetchAd(AdService, p1, _) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	local AdAvailabilityNowForUniverseAsync = AdService:GetAdAvailabilityNowForUniverseAsync(Enum.AdFormat.RewardedVideo, tonumber(p1), true)
	
	return if AdAvailabilityNowForUniverseAsync then AdAvailabilityNowForUniverseAsync else nil
end

local function fetchPlayWithRewardStateAsync(p1, p2, _, Guid)
	-- upvalues: Logger (copy), PlayWithRewardTelemetryModule (copy), InterfaceResult (copy), MutedErrorFunction (copy), PlayWithRewardAdData (copy), fetchAd (copy), getDurationSinceStartFetchMs (copy)
	if not p1 then
		Logger:warning(`AdService is not available. Cannot fetch Play with Reward data for universe ID {p2}.`)
		
		return nil
	end
	local ClockTime = os.clock()
	PlayWithRewardTelemetryModule.logPlayWithRewardAdRequested(Guid, p2)
	local Ad = fetchAd(p1, p2)
	
	if Ad == nil then
		Logger:warning(`Could not fetch Play with Reward ad for universe ID {p2}.`)
		PlayWithRewardTelemetryModule.logPlayWithRewardAdReceived(Guid, p2, false, nil, getDurationSinceStartFetchMs(ClockTime), nil)
		
		return nil
	end
	local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult(Ad)
	
	if InterfaceResultResult then
		local AdAvailabilityResult = Ad.AdAvailabilityResult
		local ProductId = Ad.ProductId
		local ProductName = Ad.ProductName
		local ProductImageAssetId = Ad.ProductImageAssetId
		local ExperimentVariantData = Ad.ExperimentVariantData
		PlayWithRewardTelemetryModule.logPlayWithRewardAdReceived(Guid, p2, true, tostring(AdAvailabilityResult), getDurationSinceStartFetchMs(ClockTime), ProductId)
		
		return PlayWithRewardAdData.new(AdAvailabilityResult, ProductId, ProductName, ProductImageAssetId, ExperimentVariantData)
	else
		MutedErrorFunction(`PlayWithRewardAdData invalid: {tostring(InterfaceResultResult2)}`)
		PlayWithRewardTelemetryModule.logPlayWithRewardAdReceived(Guid, p2, false, nil, getDurationSinceStartFetchMs(ClockTime), nil)
		
		return nil
	end
end

local function shouldShowShimmer(AdService, p3): boolean
	-- upvalues: Logger (copy), InterfaceResult1 (copy)
	if not AdService then
		Logger:warning(`AdService is not available. Cannot determine whether to show shimmer for universe ID {p3}.`)
		
		return false
	end
	local Success, Result = pcall(function()
		-- upvalues: AdService (copy)
		return AdService:GetUniversalAppAdsEligibility()
	end)
	
	if Success and Result then
		local InterfaceResultResult, _ = InterfaceResult1(Result)
		
		return if InterfaceResultResult and Result.IsEligible then true else false
	else
		return false
	end
end

return function(p4, p5, p6)
	-- upvalues: HttpService (copy), shouldShowShimmer (copy), PlayWithRewardTelemetryModule (copy), SetPlayWithRewardStateFunction (copy), PromiseModule (copy), fetchPlayWithRewardStateAsync (copy), Logger (copy)
	return function(p7)
		-- upvalues: HttpService (upval), shouldShowShimmer (upval), p4 (copy), p5 (copy), PlayWithRewardTelemetryModule (upval), SetPlayWithRewardStateFunction (upval), PromiseModule (upval), fetchPlayWithRewardStateAsync (upval), p6 (copy), Logger (upval)
		local Guid = HttpService:GenerateGUID(false)
		
		if shouldShowShimmer(p4, p5) then
			PlayWithRewardTelemetryModule.logPlayWithRewardShimmerShown(Guid, p5)
			p7:dispatch(SetPlayWithRewardStateFunction(Guid, p5, true, nil))
		end
		return PromiseModule.new(function(Callback1: () -> (), Callback: (any) -> ())
			-- upvalues: fetchPlayWithRewardStateAsync (upval), p4 (upval), p5 (upval), p6 (upval), Guid (copy), p7 (copy), SetPlayWithRewardStateFunction (upval)
			local Success, Result = pcall(function()
				-- upvalues: fetchPlayWithRewardStateAsync (upval), p4 (upval), p5 (upval), p6 (upval), Guid (upval)
				return fetchPlayWithRewardStateAsync(p4, p5, p6, Guid)
			end)
			
			if Success and Result then
				p7:dispatch(SetPlayWithRewardStateFunction(Guid, p5, false, Result))
				Callback1()
			else
				p7:dispatch(SetPlayWithRewardStateFunction(Guid, p5, false, nil))
				Callback(Result)
			end
		end):catch(function(Err)
			-- upvalues: Logger (upval), p5 (upval)
			Logger:warning(`Promise for fetching Play With Reward data rejected for universe ID {p5}: {tostring(Err)}`)
		end)
	end
end