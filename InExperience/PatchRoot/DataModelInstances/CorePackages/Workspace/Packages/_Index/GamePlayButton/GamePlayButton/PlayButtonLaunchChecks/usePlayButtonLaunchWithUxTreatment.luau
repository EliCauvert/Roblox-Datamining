-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local _ = require(GamePlayButton.PlayButtonTypes)
local Parent = GamePlayButton.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local UnlockPlayIntentFunction = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local OpenPlayButtonUpsellDialogFunction = require(Parent.DiscoveryRouting).OpenPlayButtonUpsellDialog
local CloseCentralOverlayFunction = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local PlayableUxTreatmentEnum = DiscoveryTypesModule.PlayableUxTreatmentEnum
local PlayabilityStatusEnum = DiscoveryTypesModule.PlayabilityStatusEnum
local _ = require(Parent.PlayabilityRodux)
local FFlagLuaAppCloudClientPlayButtonOffer = require(Parent.SharedFlags).FFlagLuaAppCloudClientPlayButtonOffer

local function asReconfirmLaunchModalData(p1) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return if p1 and (type(p1.titleText) == "string" and type(p1.bodyText) == "string" and type(p1.primaryActionText) == "string" and type(p1.secondaryActionText) == "string") then p1 else nil
end

return function(p1, UniverseId, Callback, PageName)
	-- upvalues: UseRoactServiceFunction (copy), AppEventIngestService (copy), UseDispatchFunction (copy), ReactModule (copy), UnlockPlayIntentFunction (copy), PlayabilityStatusEnum (copy), FFlagLuaAppCloudClientPlayButtonOffer (copy), PlayableUxTreatmentEnum (copy), FlaggedMutedErrorFunction (copy), OpenPlayButtonUpsellDialogFunction (copy), CloseCentralOverlayFunction (copy), asReconfirmLaunchModalData (copy)
	local UseRoactServiceResult = UseRoactServiceFunction(AppEventIngestService)
	local UseDispatchResult = UseDispatchFunction()
	local UseResult = ReactModule.useCallback(function(UpsellName)
		-- upvalues: UnlockPlayIntentFunction (upval), UseRoactServiceResult (copy), UniverseId (copy), p1 (copy), PageName (copy)
		UnlockPlayIntentFunction(UseRoactServiceResult, {
			universeId = UniverseId,
			upsellName = UpsellName,
			playabilityStatus = p1 and p1.playabilityStatus or nil,
			pageName = PageName
		})
	end, { UseRoactServiceResult, UniverseId, p1, PageName })
	
	return ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: p1 (copy), PlayabilityStatusEnum (upval), FFlagLuaAppCloudClientPlayButtonOffer (upval), Callback (copy), PlayableUxTreatmentEnum (upval), FlaggedMutedErrorFunction (upval), UniverseId (copy), UseResult (copy), UseDispatchResult (copy), OpenPlayButtonUpsellDialogFunction (upval), CloseCentralOverlayFunction (upval), asReconfirmLaunchModalData (upval)
		if p1 and p1.playableUxTreatment and p1.playableUxTreatment.treatment and p1.playabilityStatus == PlayabilityStatusEnum.Playable then
			if p1.playableUxTreatment.treatment == PlayableUxTreatmentEnum.ReconfirmLaunchModal then
				local Data = p1.playableUxTreatment.data
				local AsReconfirmLaunchModalDataResult = asReconfirmLaunchModalData(Data)
				
				if AsReconfirmLaunchModalDataResult then
					UseDispatchResult(OpenPlayButtonUpsellDialogFunction(AsReconfirmLaunchModalDataResult.titleText, AsReconfirmLaunchModalDataResult.bodyText, AsReconfirmLaunchModalDataResult.primaryActionText, AsReconfirmLaunchModalDataResult.secondaryActionText, function()
						-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval), FFlagLuaAppCloudClientPlayButtonOffer (upval), Callback (upval), p2 (copy), p3 (copy)
						UseDispatchResult(CloseCentralOverlayFunction())
						
						if FFlagLuaAppCloudClientPlayButtonOffer then
							Callback(p2, p3, { hasShownUpsell = true })
						else
							Callback(p2, p3)
						end
					end, function()
						-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
						UseDispatchResult(CloseCentralOverlayFunction())
					end, function()
						-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
						UseDispatchResult(CloseCentralOverlayFunction())
					end))
					UseResult("ReconfirmLaunchModal")
					
					return
				end
				FlaggedMutedErrorFunction("PlayableUxTreatmentMissingData", `playableUxTreatment data is missing for treatment {PlayableUxTreatmentEnum.ReconfirmLaunchModal} on universeId {UniverseId}`)
				
				if FFlagLuaAppCloudClientPlayButtonOffer and p4 ~= nil then
					Callback(p2, p3, p4)
				else
					Callback(p2, p3)
				end
				UseResult("GameLaunch")
			else
				FlaggedMutedErrorFunction("PlayableUxTreatmentUnsupported", `playableUxTreatment treatment {p1.playableUxTreatment.treatment} is unsupported for universeId {UniverseId}`)
				
				if FFlagLuaAppCloudClientPlayButtonOffer and p4 ~= nil then
					Callback(p2, p3, p4)
				else
					Callback(p2, p3)
				end
				UseResult("GameLaunch")
			end
		elseif FFlagLuaAppCloudClientPlayButtonOffer and p4 ~= nil then
			Callback(p2, p3, p4)
		else
			Callback(p2, p3)
		end
	end, {
		p1,
		UniverseId,
		Callback,
		UseResult,
		UseDispatchResult
	})
end