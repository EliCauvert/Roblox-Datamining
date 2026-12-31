local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CaptureServiceModule = require(Parent.Services.CaptureService)
local CanCreateMomentsModule = require(Parent.Utils.canCreateMoments)
local CaptureGenerationsModule = require(Parent.Utils.captureGenerations)
local CaptureSnapshotTree = require(Parent.Scene3DSnapshot.captureSnapshotTree).captureSnapshotTree
local CapturesToastTypeModule = require(Parent.Enums.CapturesToastType)
local CheckMomentsEligibilityModule = require(Parent.Thunks.CheckMomentsEligibility)
local ConstantsModule = require(Parent.Constants)
local GetAvatarAssetsModule = require(Parent.Utils.getAvatarAssets)
local GetScreenshotHudModule = require(Parent.Utils.getScreenshotHud)
local GetUserMetadataModule = require(Parent.Utils.getUserMetadata)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local IsEligibleForMomentsModule = require(Parent.Utils.isEligibleForMoments)
local IXPServiceWrapper = require(Parent1.IXPServiceWrapper).IXPServiceWrapper
local LogCaptureEndLayerExposureModule = require(Parent.Utils.logCaptureEndLayerExposure)
local LogCaptureEndExposureWhenEligibleModule = require(Parent.Thunks.LogCaptureEndExposureWhenEligible)
local OverlayActivatedModule = require(Parent.Actions.OverlayActivated)
local OverlayDeactivatedModule = require(Parent.Actions.OverlayDeactivated)
local OverlayFlashActivatedModule = require(Parent.Actions.OverlayFlashActivated)
local OverlayFlashDeactivatedModule = require(Parent.Actions.OverlayFlashDeactivated)
local PendingCaptureToastActionModule = require(Parent.Utils.pendingCaptureToastAction)
local RemoveCoreUIModule = require(Parent.Utils.removeCoreUI)
local SaveSnapshotWithScreenshotModule = require(Parent.Scene3DSnapshot.saveSnapshotWithScreenshot)
local ToastTriggeredModule = require(Parent.Actions.ToastTriggered)
local _ = require(Parent.Types)
local FStringSocialCaptureTakenIXPLayer = require(Parent1.SharedFlags).FStringSocialCaptureTakenIXPLayer
local FFlagBuildExperienceInGameCaptureToChat = require(Parent1.SharedFlags).FFlagBuildExperienceInGameCaptureToChat
local FFlagMomentsCaptureEndIxpEnabledModule = require(Parent.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpAttachScene3DSnapshotModule = require(Parent.Flags.FFlagCapturesInExpAttachScene3DSnapshot)
local FFlagCapturesInExpLazyMomentsEligibilityModule = require(Parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagCapturesGalleryScene3DViewerModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewer)
local FFlagCapturesInExpScene3DSnapshotEnvironmentModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotEnvironment)
local FFlagCapturesInExpScene3DSnapshotTerrainModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotTerrain)
local FFlagCapturesInExpScene3DSnapshotExperienceGuiModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotExperienceGui)
local FFlagCapturesInExpScene3DSnapshotAdornedGuisModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotAdornedGuis)
local FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboards)
local DebugAPPEXP4747B = game:DefineFastFlag("DebugAPPEXP4747B", false)

local function saveScreenshotCapture(Json)
	-- upvalues: FFlagCapturesInExpAttachScene3DSnapshotModule (copy), CaptureServiceModule (copy), SaveSnapshotWithScreenshotModule (copy)
	if FFlagCapturesInExpAttachScene3DSnapshotModule then
		return SaveSnapshotWithScreenshotModule.listen(if Json == nil then CaptureServiceModule:SaveScreenshotCaptureWithId() else CaptureServiceModule:SaveScreenshotCaptureWithId(Json))
	end
	if Json == nil then
		CaptureServiceModule:SaveScreenshotCapture()
	else
		CaptureServiceModule:SaveScreenshotCapture(Json)
	end
	return nil
end

local function _(GuiType)
	-- upvalues: GuiService (copy)
	if GuiService:GetGuiIsVisible(GuiType) then
		GuiService:ToggleGuiIsVisibleForCaptures(GuiType)
	end
end

local _ = function(GuiType)
	-- upvalues: GuiService (copy)
	if not GuiService:GetGuiIsVisible(GuiType) then
		GuiService:ToggleGuiIsVisibleForCaptures(GuiType)
	end
end

local _ = function()
	-- upvalues: GuiService (copy)
	if GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
		GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
	end
end

local _ = function()
	-- upvalues: GuiService (copy)
	if not GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
		GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
	end
end

return function(p1)
	-- upvalues: FFlagCapturesGalleryScene3DViewerModule (copy), GetScene3DViewerStoreModule (copy), FFlagBuildExperienceInGameCaptureToChat (copy), PendingCaptureToastActionModule (copy), ToastTriggeredModule (copy), CapturesToastTypeModule (copy), FFlagCapturesInExpLazyMomentsEligibilityModule (copy), CaptureGenerationsModule (copy), CanCreateMomentsModule (copy), CheckMomentsEligibilityModule (copy), UserInputService (copy), GetScreenshotHudModule (copy), DebugAPPEXP4747B (copy), GuiService (copy), RemoveCoreUIModule (copy), OverlayActivatedModule (copy), CaptureServiceModule (copy), GetAvatarAssetsModule (copy), GetUserMetadataModule (copy), FFlagCapturesInExpAttachScene3DSnapshotModule (copy), SaveSnapshotWithScreenshotModule (copy), saveScreenshotCapture (copy), HttpService (copy), OverlayFlashActivatedModule (copy), FFlagCapturesInExpScene3DSnapshotExperienceGuiModule (copy), FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule (copy), FFlagCapturesInExpScene3DSnapshotAdornedGuisModule (copy), FFlagCapturesInExpScene3DSnapshotEnvironmentModule (copy), FFlagCapturesInExpScene3DSnapshotTerrainModule (copy), CaptureSnapshotTree (copy), OverlayFlashDeactivatedModule (copy), OverlayDeactivatedModule (copy), IXPServiceWrapper (copy), FStringSocialCaptureTakenIXPLayer (copy), FFlagMomentsCaptureEndIxpEnabledModule (copy), LogCaptureEndExposureWhenEligibleModule (copy), IsEligibleForMomentsModule (copy), ConstantsModule (copy), LogCaptureEndLayerExposureModule (copy)
	return function(p2)
		-- upvalues: FFlagCapturesGalleryScene3DViewerModule (upval), GetScene3DViewerStoreModule (upval), FFlagBuildExperienceInGameCaptureToChat (upval), PendingCaptureToastActionModule (upval), p1 (copy), ToastTriggeredModule (upval), CapturesToastTypeModule (upval), FFlagCapturesInExpLazyMomentsEligibilityModule (upval), CaptureGenerationsModule (upval), CanCreateMomentsModule (upval), CheckMomentsEligibilityModule (upval), UserInputService (upval), GetScreenshotHudModule (upval), DebugAPPEXP4747B (upval), GuiService (upval), RemoveCoreUIModule (upval), OverlayActivatedModule (upval), CaptureServiceModule (upval), GetAvatarAssetsModule (upval), GetUserMetadataModule (upval), FFlagCapturesInExpAttachScene3DSnapshotModule (upval), SaveSnapshotWithScreenshotModule (upval), saveScreenshotCapture (upval), HttpService (upval), OverlayFlashActivatedModule (upval), FFlagCapturesInExpScene3DSnapshotExperienceGuiModule (upval), FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule (upval), FFlagCapturesInExpScene3DSnapshotAdornedGuisModule (upval), FFlagCapturesInExpScene3DSnapshotEnvironmentModule (upval), FFlagCapturesInExpScene3DSnapshotTerrainModule (upval), CaptureSnapshotTree (upval), OverlayFlashDeactivatedModule (upval), OverlayDeactivatedModule (upval), IXPServiceWrapper (upval), FStringSocialCaptureTakenIXPLayer (upval), FFlagMomentsCaptureEndIxpEnabledModule (upval), LogCaptureEndExposureWhenEligibleModule (upval), IsEligibleForMomentsModule (upval), ConstantsModule (upval), LogCaptureEndLayerExposureModule (upval)
		if FFlagCapturesGalleryScene3DViewerModule and GetScene3DViewerStoreModule(false).getShownCapture(false) ~= nil then return end
		local Flag = false
		local Flag1 = false
		
		if FFlagBuildExperienceInGameCaptureToChat then
			PendingCaptureToastActionModule.set(if p1 then p1.toastAction else nil)
		end
		p2:dispatch(ToastTriggeredModule(CapturesToastTypeModule.None))
		local StartScreenshotResult = nil
		
		if FFlagCapturesInExpLazyMomentsEligibilityModule then
			StartScreenshotResult = CaptureGenerationsModule.startScreenshot()
			
			if CanCreateMomentsModule() then
				p2:dispatch(CheckMomentsEligibilityModule(game.GameId))
			end
		end
		local OverrideMouseIconBehavior = UserInputService.OverrideMouseIconBehavior
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
		local ScreenshotHudModule = GetScreenshotHudModule()
		
		if not DebugAPPEXP4747B and (not ScreenshotHudModule or ScreenshotHudModule.HidePlayerGuiForCaptures) then
			if GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
				GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
			end
			Flag1 = true
		end
		local Callback: () -> () = nil
		
		if not DebugAPPEXP4747B then
			if not ScreenshotHudModule or ScreenshotHudModule.HideCoreGuiForCaptures then
				Callback = RemoveCoreUIModule()
				Flag = true
			end
			local CustomBillboards = Enum.GuiType.CustomBillboards
			
			if GuiService:GetGuiIsVisible(CustomBillboards) then
				GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards)
			end
			local PlayerNameplates = Enum.GuiType.PlayerNameplates
			
			if GuiService:GetGuiIsVisible(PlayerNameplates) then
				GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates)
			end
		end
		p2:dispatch(OverlayActivatedModule())
		CaptureServiceModule:OnCaptureBegan()
		task.wait(0.1)
		local AvatarAssetsModule = GetAvatarAssetsModule()
		local UserMetadataModule = GetUserMetadataModule()
		local SaveScreenshotCaptureResult = nil
		
		if next(AvatarAssetsModule) == nil and next(UserMetadataModule) == nil then
			if FFlagCapturesInExpAttachScene3DSnapshotModule then
				SaveScreenshotCaptureResult = SaveSnapshotWithScreenshotModule.listen((CaptureServiceModule:SaveScreenshotCaptureWithId()))
			else
				CaptureServiceModule:SaveScreenshotCapture()
				SaveScreenshotCaptureResult = nil
			end
		else
			SaveScreenshotCaptureResult = saveScreenshotCapture(HttpService:JSONEncode({
				avatarItems = if next(AvatarAssetsModule) == nil then nil else AvatarAssetsModule,
				userMetadata = if next(UserMetadataModule) == nil then nil else UserMetadataModule
			}))
		end
		task.wait()
		p2:dispatch(OverlayFlashActivatedModule())
		
		if FFlagCapturesInExpAttachScene3DSnapshotModule and SaveScreenshotCaptureResult ~= nil then
			task.wait()
			task.wait()
			local t = {}
			
			if FFlagCapturesInExpScene3DSnapshotExperienceGuiModule then
				t.includeExperienceGui = not Flag1 and GuiService:GetGuiIsVisible(Enum.GuiType.Custom)
			end
			if FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule then
				t.hideNameplatesAndBillboards = not DebugAPPEXP4747B
			end
			if FFlagCapturesInExpScene3DSnapshotAdornedGuisModule then
				t.includeAdornedGuis = true
			end
			if FFlagCapturesInExpScene3DSnapshotEnvironmentModule then
				t.includeEnvironment = true
			end
			if FFlagCapturesInExpScene3DSnapshotTerrainModule then
				t.includeTerrain = true
			end
			local Success, Result = pcall(CaptureSnapshotTree, t)
			
			if not Success then
				warn("captureSnapshotTree failed with error:", Result)
				Result = nil
			end
			SaveScreenshotCaptureResult.attach(Result)
		end
		task.wait(0.5)
		CaptureServiceModule:OnCaptureEnded()
		p2:dispatch(OverlayFlashDeactivatedModule())
		p2:dispatch(OverlayDeactivatedModule())
		UserInputService.OverrideMouseIconBehavior = OverrideMouseIconBehavior
		
		if Flag1 and not GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
			GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
		end
		if Flag then
			Callback()
		end
		local CustomBillboards = Enum.GuiType.CustomBillboards
		
		if not GuiService:GetGuiIsVisible(CustomBillboards) then
			GuiService:ToggleGuiIsVisibleForCaptures(CustomBillboards)
		end
		local PlayerNameplates = Enum.GuiType.PlayerNameplates
		
		if not GuiService:GetGuiIsVisible(PlayerNameplates) then
			GuiService:ToggleGuiIsVisibleForCaptures(PlayerNameplates)
		end
		IXPServiceWrapper:LogUserLayerExposure(FStringSocialCaptureTakenIXPLayer)
		
		if FFlagCapturesInExpLazyMomentsEligibilityModule then
			if FFlagMomentsCaptureEndIxpEnabledModule then
				p2:dispatch(LogCaptureEndExposureWhenEligibleModule(StartScreenshotResult))
				
				return
			end
		elseif FFlagMomentsCaptureEndIxpEnabledModule and IsEligibleForMomentsModule(p2:getState()[ConstantsModule.RoduxKey].MomentsEligibility) then
			LogCaptureEndLayerExposureModule()
		end
	end
end