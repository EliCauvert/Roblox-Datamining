-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local PlayButtonStatesModule = require(GamePlayButton.PlayButtonStates)
local _ = require(Parent.PlayabilityRodux)
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local LaunchErrorLocalizationKeys = require(Parent.GameLaunch).LaunchErrorLocalizationKeys
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GameHydrationReactModule = require(Parent.GameHydrationReact)
local FFlagEnableGameJoinEarlyAccess = require(Parent.SharedFlags).FFlagEnableGameJoinEarlyAccess
local UseGameProductInfoSelectorFunction = require(Parent.GameProductInfoRodux).useGameProductInfoSelector
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ExperienceDetailsNoticeType = require(Parent.DiscoveryTypes).ExperienceDetailsNoticeType

local function v9(p1, p2, p3)
	-- upvalues: PlayabilityStatusEnum (copy), GetAppFeaturePoliciesFunction (copy), LaunchErrorLocalizationKeys (copy)
	if not p2 then
		return nil
	end
	if p1 == nil or (p2.playabilityStatus == PlayabilityStatusEnum.PurchaseRequired or p2.playabilityStatus == PlayabilityStatusEnum.FiatPurchaseRequired) and (p3 == nil or p3.isForSale == false) then
		return "Feature.ExperienceDetails.UnplayableError.UnplayableOther"
	end
	if p2.playabilityStatus == PlayabilityStatusEnum.DeviceRestricted then
		local PlatformDisplayName = GetAppFeaturePoliciesFunction().getPlatformDisplayName() or ""
		
		if PlatformDisplayName ~= "" then
			return "Feature.ExperienceDetails.UnplayableError.DeviceRestrictedCustom", { device = PlatformDisplayName }
		end
	end
	return LaunchErrorLocalizationKeys[p2.playabilityStatus]
end

local function v10(RootPlaceId, p1, p2) --[[ Line: 59 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v9 (copy)
	local v1, Tbl = v9(RootPlaceId, p1, p2)
	
	if v1 == nil then
		return nil
	elseif Tbl then
		local Copy = table.clone(Tbl)
		Copy[1] = v1
		
		return Copy
	else
		return v1
	end
end

return function(p1, UnplayableOther, p2)
	-- upvalues: UseAppPolicyFunction (copy), UseSelectorFunction (copy), GameHydrationReactModule (copy), UseGameProductInfoSelectorFunction (copy), UseLocalizationFunction (copy), PlayButtonStatesModule (copy), v9 (copy), ExperienceDetailsNoticeType (copy), FFlagEnableGameJoinEarlyAccess (copy), PlayabilityStatusEnum (copy), v10 (copy)
	local UseAppPolicyResult = UseAppPolicyFunction(function(p3)
		return {
			experienceDetailsNoticeType = p3.getExperienceDetailsNoticeType()
		}
	end)
	local UseSelectorResult = UseSelectorFunction(function(p3)
		-- upvalues: p1 (copy)
		return p3.PlayabilityStatus and p3.PlayabilityStatus[p1] and p3.PlayabilityStatus[p1].unplayableDisplayText or nil
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p3)
		-- upvalues: p1 (copy)
		return p3.GameDetails[p1]
	end)
	local UseGameInfoResult = GameHydrationReactModule.useGameInfo(p1)
	local RootPlaceId = UseSelectorResult1 and UseSelectorResult1.rootPlaceId or (UseGameInfoResult and UseGameInfoResult.rootPlaceId or nil)
	local UseGameProductInfoSelectorResult = UseGameProductInfoSelectorFunction(p1)
	local Config = {
		agreeToNotice = "Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice"
	}
	local UnplayableOtherFallback = nil
	
	if UnplayableOther == PlayButtonStatesModule.UnplayableOther then
		UnplayableOtherFallback = v10(RootPlaceId, p2, UseGameProductInfoSelectorResult)
	else
		UnplayableOtherFallback = nil
	end
	Config.unplayableOtherFallback = UnplayableOtherFallback
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	return if (UnplayableOther == PlayButtonStatesModule.Playable or UnplayableOther == PlayButtonStatesModule.PlayableWithParty or UnplayableOther == PlayButtonStatesModule.WaitingForParty) and UseAppPolicyResult.experienceDetailsNoticeType == ExperienceDetailsNoticeType.InExperiencePurchase then UseLocalizationResult.agreeToNotice elseif FFlagEnableGameJoinEarlyAccess and p2 ~= nil and p2.playabilityStatus == PlayabilityStatusEnum.PlusSubscriptionRequired then nil elseif UseSelectorResult and UseSelectorResult ~= "" then UseSelectorResult elseif UnplayableOther == PlayButtonStatesModule.UnplayableOther then UseLocalizationResult.unplayableOtherFallback else nil
end