local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local _ = require(script.Parent.BuildPromoSheet)
local UseActivePromoModule = require(script.Parent.useActivePromo)

local function _(p1)
	-- upvalues: LocalizationStringsModule (copy)
	local _DateTime = DateTime.fromIsoDate(p1)
	
	return if _DateTime == nil then nil else LocalizationStringsModule.formatCampaignDate(_DateTime.UnixTimestampMillis)
end

return function(p1, Callback)
	-- upvalues: UseActivePromoModule (copy), ReactModule (copy), LocalizationStringsModule (copy), SendBuildExperienceEventModule (copy), UseClosableFocusRootModule (copy), FocusNavigationUtilsModule (copy), ResponsiveModule (copy)
	local UseActivePromoModuleResult = UseActivePromoModule()
	local Promo = UseActivePromoModuleResult.promo
	local IsResolved = UseActivePromoModuleResult.isResolved
	local MarkSeenFunction = UseActivePromoModuleResult.markSeen
	local AccountGeneration = UseActivePromoModuleResult.accountGeneration
	local PromoId = if Promo == nil then nil else Promo.promoId
	local EndUtc = if Promo == nil then nil else Promo.endUtc
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, { AccountGeneration })
	local NoSeen: boolean = p1 and (Promo ~= nil and not Promo.seen)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: EndUtc (copy), LocalizationStringsModule (upval)
		if EndUtc == nil then
			return nil
		else
			local _DateTime = DateTime.fromIsoDate(EndUtc)
			
			return if _DateTime == nil then nil else LocalizationStringsModule.formatCampaignDate(_DateTime.UnixTimestampMillis)
		end
	end, { EndUtc })
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: PromoId (copy), AccountGeneration (copy), NoSeen (copy), UseRefResult (copy), SendBuildExperienceEventModule (upval)
		local Text = if PromoId == nil then nil else `{AccountGeneration}:{PromoId}`
		
		if NoSeen and PromoId ~= nil and Text ~= nil and UseRefResult.current ~= Text then
			UseRefResult.current = Text
			SendBuildExperienceEventModule("BUILD_PROMO_SHEET_IMPRESSION", {}, { promoId = PromoId })
		end
	end, { NoSeen, PromoId, AccountGeneration })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PromoId (copy), SendBuildExperienceEventModule (upval), UseStateResult2 (copy), MarkSeenFunction (copy)
		if PromoId ~= nil then
			SendBuildExperienceEventModule("BUILD_PROMO_SHEET_CLOSE", {}, { promoId = PromoId })
			UseStateResult2(true)
			MarkSeenFunction(PromoId)
			
			return
		end
	end, { PromoId, MarkSeenFunction })
	
	return {
		sheetProps = {
			isOpen = NoSeen,
			focusRootRef = UseClosableFocusRootModule({
				surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp,
				isOpen = NoSeen,
				onClose = UseResult
			}),
			showCloseButton = ResponsiveModule.usePreferredInput() ~= ResponsiveModule.Input.Directional,
			endDateText = UseMemoResult,
			onClose = UseResult,
			onPrimaryAction = ReactModule.useCallback(function()
				-- upvalues: PromoId (copy), SendBuildExperienceEventModule (upval), MarkSeenFunction (copy)
				if PromoId ~= nil then
					SendBuildExperienceEventModule("BUILD_PROMO_SHEET_CTA_CLICK", {}, { promoId = PromoId })
					MarkSeenFunction(PromoId)
					
					return
				end
			end, { PromoId, MarkSeenFunction }),
			onViewBoost = ReactModule.useCallback(function()
				-- upvalues: PromoId (copy), SendBuildExperienceEventModule (upval), UseStateResult2 (copy), Callback (copy), MarkSeenFunction (copy)
				if PromoId ~= nil then
					SendBuildExperienceEventModule("BUILD_PROMO_SHEET_VIEW_BOOST_CLICK", {}, { promoId = PromoId })
					UseStateResult2(true)
					Callback()
					MarkSeenFunction(PromoId)
					
					return
				end
			end, { PromoId, MarkSeenFunction, Callback })
		},
		suppressAutoOpen = not IsResolved or (NoSeen or UseStateResult)
	}
end