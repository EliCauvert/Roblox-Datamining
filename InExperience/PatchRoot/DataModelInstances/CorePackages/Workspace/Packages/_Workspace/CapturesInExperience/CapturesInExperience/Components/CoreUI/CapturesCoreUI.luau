local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactUtilsModule = require(Parent1.ReactUtils)
local CaptureService = game:GetService("CaptureService")
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local SignalsModule = require(Parent1.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent1.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local GetSideSheetVisibilityModule = require(Parent1.InExperienceSideSheetStore.getSideSheetVisibility)
local CaptureControlsViewModule = require(Parent.Components.CoreUI.CaptureControlsView)
local ConstantsModule = require(Parent.Constants)
local MakeVideoCaptureFailedHandlerModule = require(Parent.Utils.makeVideoCaptureFailedHandler)
local MakeVideoCaptureStartFailedHandlerModule = require(Parent.Utils.makeVideoCaptureStartFailedHandler)
local ToastContainerModule = require(Parent.Components.Common.ToastContainer)
local UseScene3DShownCaptureModule = require(Parent.Hooks.useScene3DShownCapture)
local FFlagCapturesGalleryScene3DViewerModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewer)
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local FFlagCapturesInExpLoadUIOnFirstUseModule = require(Parent.Flags.FFlagCapturesInExpLoadUIOnFirstUse)

return function()
	-- upvalues: UseDispatchFunction (copy), FFlagKeepSideSheetOpenBesideMenu (copy), ReactModule (copy), GetSideSheetVisibilityModule (copy), SignalsModule (copy), UseSelectorFunction (copy), ConstantsModule (copy), FFlagCapturesGalleryScene3DViewerModule (copy), UseScene3DShownCaptureModule (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (copy), UseCallbackFunction (copy), MakeVideoCaptureStartFailedHandlerModule (copy), UseEventConnectionFunction (copy), CaptureService (copy), MakeVideoCaptureFailedHandlerModule (copy), CaptureControlsViewModule (copy), ToastContainerModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local v1 = false
	
	if FFlagKeepSideSheetOpenBesideMenu then
		local UseStateResult2 = nil
		v1, UseStateResult2 = ReactModule.useState(function()
			-- upvalues: GetSideSheetVisibilityModule (upval)
			return GetSideSheetVisibilityModule(false)
		end)
		ReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), UseStateResult2 (ref), GetSideSheetVisibilityModule (upval)
			return SignalsModule.createEffect(function(p1)
				-- upvalues: UseStateResult2 (upval), GetSideSheetVisibilityModule (upval)
				UseStateResult2(GetSideSheetVisibilityModule(p1))
			end)
		end, {})
	end
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].Carousel.IsOpen
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].IsCapturesCoreGuiEnabled
	end)
	local HasUseScene3DShownCaptureModuleResult: boolean = if FFlagCapturesGalleryScene3DViewerModule then UseScene3DShownCaptureModule() ~= nil else false
	
	if not FFlagCapturesInExpLoadUIOnFirstUseModule then
		UseEventConnectionFunction(CaptureService.UserVideoCaptureStartFailed, (UseCallbackFunction(MakeVideoCaptureStartFailedHandlerModule(UseDispatchResult), {})))
		UseEventConnectionFunction(CaptureService.UserVideoCaptureFailed, (UseCallbackFunction(MakeVideoCaptureFailedHandlerModule(UseDispatchResult), {})))
	end
	return ReactModule.createElement(ReactModule.Fragment, {}, {
		CaptureControlsView = if UseSelectorResult1 then ReactModule.createElement(CaptureControlsViewModule, if FFlagKeepSideSheetOpenBesideMenu or FFlagCapturesGalleryScene3DViewerModule then {
			isHidden = if FFlagKeepSideSheetOpenBesideMenu then v1 else nil,
			isHiddenForScene3D = if FFlagCapturesGalleryScene3DViewerModule then HasUseScene3DShownCaptureModuleResult else nil
		} else nil) else nil,
		ToastsFrame = if UseSelectorResult then nil else ReactModule.createElement("Frame", {
			Active = false,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = ConstantsModule.ZIndex.Toasts
		}, {
			ToastContainer = ReactModule.createElement(ToastContainerModule)
		})
	})
end