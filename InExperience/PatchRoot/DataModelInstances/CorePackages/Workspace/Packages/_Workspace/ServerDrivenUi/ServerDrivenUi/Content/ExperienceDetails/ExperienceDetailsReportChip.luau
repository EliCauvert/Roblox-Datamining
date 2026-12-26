-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local Game = require(Parent.DataHydration).Game
local RoactUtilsModule = require(Parent.RoactUtils)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local SharedFlagsModule = require(Parent.SharedFlags)
local CentralOverlayModule = require(Parent.CentralOverlay)
local LocalizationModule = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseAppPolicyFunction = UniversalAppPolicyModule.useAppPolicy
local CloseCentralOverlayFunction = CentralOverlayModule.Thunks.CloseCentralOverlay
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local AbuseVectorModule = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReportModule = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local FFlagAddThumbnailSelectorReport = SharedFlagsModule.FFlagAddThumbnailSelectorReport

return ReactModule.memo(function(p1)
	-- upvalues: UseDispatchFunction (copy), UseAppPolicyFunction (copy), UseLocalizationFunction (copy), SignalsReactModule (copy), Game (copy), ReactModule (copy), OpenDynamicAbuseReportModule (copy), AbuseVectorModule (copy), FFlagAddThumbnailSelectorReport (copy), CloseCentralOverlayFunction (copy), SduiChip (copy), FoundationModule (copy)
	local LayoutOrder = p1.layoutOrder
	local UniverseId = p1.universeId
	local UseDispatchResult = UseDispatchFunction()
	local UseAppPolicyResult = UseAppPolicyFunction(function(p2)
		return p2.getGameReportingDisabled()
	end)
	local UseLocalizationResult = UseLocalizationFunction({ report = "Feature.GameDetails.Action.Report" })
	local UseSignalStateResult = SignalsReactModule.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(UniverseId).data)
	local RootPlaceId = UseSignalStateResult and UseSignalStateResult.rootPlaceId
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: RootPlaceId (copy), UseDispatchResult (copy), OpenDynamicAbuseReportModule (upval), AbuseVectorModule (upval), FFlagAddThumbnailSelectorReport (upval), UniverseId (copy), CloseCentralOverlayFunction (upval)
		if RootPlaceId then
			UseDispatchResult(OpenDynamicAbuseReportModule({
				abuseVector = AbuseVectorModule.Place,
				targetId = RootPlaceId,
				custom = if FFlagAddThumbnailSelectorReport then { universeId = UniverseId } else nil,
				onClose = function()
					-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					UseDispatchResult(CloseCentralOverlayFunction())
				end
			}))
		end
	end, { UniverseId, RootPlaceId, UseDispatchResult })
	
	if UseAppPolicyResult then
		return nil
	else
		return ReactModule.createElement(SduiChip, {
			text = UseLocalizationResult.report,
			leadingIconName = FoundationModule.Enums.IconName.Flag,
			onActivated = UseResult,
			layoutOrder = LayoutOrder
		})
	end
end)