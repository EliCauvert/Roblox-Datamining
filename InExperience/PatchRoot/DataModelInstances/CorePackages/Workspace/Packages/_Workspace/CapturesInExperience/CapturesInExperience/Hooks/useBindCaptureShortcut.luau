local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local SocialStopwatchModule = require(Parent1.SocialStopwatch)
local ConstantsModule = require(Parent.Constants)
local EventNamesModule = require(Parent.Analytics.EventNames)
local GetCaptureShortcutSetupKeysModule = require(Parent.Utils.getCaptureShortcutSetupKeys)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local FFlagCapturesInExpLoadUIOnFirstUseModule = require(Parent.Flags.FFlagCapturesInExpLoadUIOnFirstUse)
local TakeCaptureModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Thunks.TakeCapture)
local UseAnalyticsModule = require(Parent.Analytics.useAnalytics)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseEffectFunction = ReactModule.useEffect
local UseKeyboardEnabledModule = require(Parent.Hooks.useKeyboardEnabled)
local UsePlayShutterSoundModule = require(Parent.Hooks.usePlayShutterSound)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local FFlagCapturesGalleryScene3DViewerModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewer)

local function _(): boolean
	-- upvalues: GetCaptureShortcutSetupKeysModule (copy), UserInputService (copy)
	for _, value in GetCaptureShortcutSetupKeysModule() do
		if UserInputService:IsKeyDown(value) then
			return true
		end
	end
	return false
end

return function()
	-- upvalues: UseAnalyticsModule (copy), UseDispatchFunction (copy), UseSelectorFunction (copy), ConstantsModule (copy), UsePlayShutterSoundModule (copy), UseKeyboardEnabledModule (copy), UseEffectFunction (copy), SocialStopwatchModule (copy), EventNamesModule (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (copy), Parent (copy), TakeCaptureModule (copy), ContextActionService (copy), FFlagCapturesGalleryScene3DViewerModule (copy), GetScene3DViewerStoreModule (copy), GetCaptureShortcutSetupKeysModule (copy), UserInputService (copy)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseDispatchResult = UseDispatchFunction()
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].IsActive
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].IsCapturesCoreGuiEnabled
	end)
	local UsePlayShutterSoundModuleResult = UsePlayShutterSoundModule()
	local UseKeyboardEnabledModuleResult = UseKeyboardEnabledModule()
	UseEffectFunction(function()
		-- upvalues: UseKeyboardEnabledModuleResult (copy), UseSelectorResult1 (copy), UsePlayShutterSoundModuleResult (copy), SocialStopwatchModule (upval), UseAnalyticsModuleResult (copy), EventNamesModule (upval), UseDispatchResult (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), Parent (upval), TakeCaptureModule (upval), ContextActionService (upval), FFlagCapturesGalleryScene3DViewerModule (upval), GetScene3DViewerStoreModule (upval), GetCaptureShortcutSetupKeysModule (upval), UserInputService (upval)
		if not UseKeyboardEnabledModuleResult then return end
		if not UseSelectorResult1 then return end
		local function v24()
			-- upvalues: UsePlayShutterSoundModuleResult (upval), SocialStopwatchModule (upval), UseAnalyticsModuleResult (upval), EventNamesModule (upval), UseDispatchResult (upval), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), Parent (upval), TakeCaptureModule (upval)
			UsePlayShutterSoundModuleResult()
			
			if not SocialStopwatchModule.Stopwatch.get(SocialStopwatchModule.Events.CaptureTaken) then
				SocialStopwatchModule.Stopwatch.start(SocialStopwatchModule.Events.CaptureTaken)
			end
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.CapturesEntrypointActivated)
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.CapturesDesktopHotkeyCaptureTriggered)
			UseDispatchResult((if FFlagCapturesInExpLoadUIOnFirstUseModule then require(Parent.Thunks.TakeCapture) else TakeCaptureModule)())
		end
		
		ContextActionService:BindCoreAction("CaptureShortcutAction", function(_, UserInputState)
			-- upvalues: FFlagCapturesGalleryScene3DViewerModule (upval), GetScene3DViewerStoreModule (upval), GetCaptureShortcutSetupKeysModule (upval), UserInputService (upval), v24 (copy)
			if FFlagCapturesGalleryScene3DViewerModule and GetScene3DViewerStoreModule(false).getShownCapture(false) ~= nil then
				if UserInputState == Enum.UserInputState.Begin then
					local Flag = false
					
					for _, value in GetCaptureShortcutSetupKeysModule() do
						if UserInputService:IsKeyDown(value) then
							Flag = true
							break
						end
					end
					if Flag then
						return Enum.ContextActionResult.Sink
					end
				end
				return Enum.ContextActionResult.Pass
			else
				if UserInputState == Enum.UserInputState.Begin then
					local Flag = false
					
					for _, value1 in GetCaptureShortcutSetupKeysModule() do
						if UserInputService:IsKeyDown(value1) then
							Flag = true
							break
						end
					end
					if Flag then
						v24()
						
						return Enum.ContextActionResult.Sink
					end
				end
				return Enum.ContextActionResult.Pass
			end
		end, false, Enum.KeyCode.One)
		
		return function()
			-- upvalues: ContextActionService (upval)
			ContextActionService:UnbindCoreAction("CaptureShortcutAction")
		end
	end, {
		UseSelectorResult,
		UseSelectorResult1,
		UseKeyboardEnabledModuleResult
	})
end