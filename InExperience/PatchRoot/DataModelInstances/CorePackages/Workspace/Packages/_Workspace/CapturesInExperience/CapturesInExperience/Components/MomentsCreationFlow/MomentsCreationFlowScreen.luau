local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local _ = require(Parent1.MomentsTypes)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local SignalsModule = require(Parent1.Signals)
local CoreGui = game:GetService("CoreGui")
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UseStoreFunction = RoactUtilsModule.Hooks.RoactRodux.useStore
local UsePreferredInputFunction = require(Parent1.Responsive).usePreferredInput
local ConstantsModule = require(Parent.Constants)
local FFlagCapturesInExpMomentsCreationPortraitModule = require(Parent.Flags.FFlagCapturesInExpMomentsCreationPortrait)
local FFlagCapturesInExpStickersAndVoiceModule = require(Parent.Flags.FFlagCapturesInExpStickersAndVoice)
local IsCompactTouchInPortraitModule = require(Parent.Utils.isCompactTouchInPortrait)
local MomentsCreationFlowClosedModule = require(Parent.Actions.MomentsCreationFlowClosed)
local UseAnalyticsModule = require(Parent.Analytics.useAnalytics)
local UsePortraitOrientationWhileOpenModule = require(Parent.Hooks.usePortraitOrientationWhileOpen)
local EventNames = require(Parent1.MomentsCommon).Analytics.EventNames
local config = {
	[EventNames.EditingFlowNextButtonPressed] = true,
	[EventNames.EditingFlowReturnButtonPressed] = true
}

local function isTextFiltered(_): boolean
	return false
end

local function MomentsCreationScreen(p1)
	-- upvalues: Parent1 (copy), Parent (copy), ReactModule (copy), SignalsModule (copy), FFlagCapturesInExpMomentsCreationPortraitModule (copy), UseStoreFunction (copy), UsePreferredInputFunction (copy), IsCompactTouchInPortraitModule (copy), UsePortraitOrientationWhileOpenModule (copy), UseDispatchFunction (copy), UseAnalyticsModule (copy), UseSelectorFunction (copy), ConstantsModule (copy), config (copy), MomentsCreationFlowClosedModule (copy), FFlagCapturesInExpStickersAndVoiceModule (copy), isTextFiltered (copy), CoreGui (copy)
	local MomentsCreationModule = require(Parent1.MomentsCreation)
	local CreateMomentModule = require(Parent.Thunks.CreateMoment)
	local CreationFlowScreen = MomentsCreationModule.CreationFlowScreen
	local GetCreationFlowStoreFunction = MomentsCreationModule.Stores.GetCreationFlowStore
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: GetCreationFlowStoreFunction (copy)
		return GetCreationFlowStoreFunction(false).getSelectedCapture(false)
	end)
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseStateResult2 (copy), GetCreationFlowStoreFunction (copy)
		return SignalsModule.createEffect(function(p2)
			-- upvalues: UseStateResult2 (upval), GetCreationFlowStoreFunction (upval)
			UseStateResult2(GetCreationFlowStoreFunction(p2).getSelectedCapture(p2))
		end)
	end, { GetCreationFlowStoreFunction })
	local IsUseStateResultMatch = UseStateResult == p1.expectedCapture
	
	if FFlagCapturesInExpMomentsCreationPortraitModule then
		local UseStoreResult = UseStoreFunction()
		local UsePreferredInputResult = UsePreferredInputFunction()
		local UseStateResult1 = ReactModule.useState(function()
			-- upvalues: IsCompactTouchInPortraitModule (upval), UsePreferredInputResult (copy), UseStoreResult (copy)
			return IsCompactTouchInPortraitModule(UsePreferredInputResult, UseStoreResult:getState().ScreenSize)
		end)
		UsePortraitOrientationWhileOpenModule(IsUseStateResultMatch and UseStateResult1)
	end
	local UseDispatchResult = UseDispatchFunction()
	local FireEventFunction = UseAnalyticsModule().fireEvent
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: ConstantsModule (upval)
		return p2[ConstantsModule.RoduxKey].MomentsCreationFlow.SessionId
	end)
	local RegisterAnalyticsListenerFunction = MomentsCreationModule.registerAnalyticsListener
	ReactModule.useLayoutEffect(function()
		-- upvalues: RegisterAnalyticsListenerFunction (copy), UseSelectorResult (copy), config (upval), GetCreationFlowStoreFunction (copy), FireEventFunction (copy)
		return RegisterAnalyticsListenerFunction(function(Text, p2)
			-- upvalues: UseSelectorResult (upval), config (upval), GetCreationFlowStoreFunction (upval), FireEventFunction (upval)
			local Copy = table.clone(p2 or {})
			Copy.creationSessionId = UseSelectorResult
			
			if config[Text] then
				Copy.editFlowState = GetCreationFlowStoreFunction(false).getStep(false)
			end
			FireEventFunction("XExp" .. Text, Copy)
		end)
	end, {
		GetCreationFlowStoreFunction,
		FireEventFunction,
		RegisterAnalyticsListenerFunction,
		UseSelectorResult
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), MomentsCreationFlowClosedModule (upval)
		UseDispatchResult(MomentsCreationFlowClosedModule())
	end, { UseDispatchResult })
	local UseResult1 = ReactModule.useCallback(function(p2, p3, p4, p5, _, p6)
		-- upvalues: UseDispatchResult (copy), CreateMomentModule (copy)
		UseDispatchResult(CreateMomentModule(p2, p3, p4, p5, nil, p6))
	end, { UseDispatchResult, CreateMomentModule })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseResult1 (copy), FFlagCapturesInExpStickersAndVoiceModule (upval), UseResult (copy), isTextFiltered (upval), CoreGui (upval)
		return {
			disableDrafts = true,
			publishDebounceSeconds = 0.5,
			createMoment = UseResult1,
			disableExperimentExposure = not FFlagCapturesInExpStickersAndVoiceModule,
			exitCreationFlow = UseResult,
			isTextFiltered = isTextFiltered,
			toolKinds = if FFlagCapturesInExpStickersAndVoiceModule then nil else { "trim", "music", "text" },
			excludeToolKinds = { "reframe" },
			ttsAudioParent = if FFlagCapturesInExpStickersAndVoiceModule then CoreGui else nil
		}
	end, { UseResult1, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: IsUseStateResultMatch (copy), FFlagCapturesInExpStickersAndVoiceModule (upval), MomentsCreationModule (copy), UseDispatchResult (copy), MomentsCreationFlowClosedModule (upval)
		if not IsUseStateResultMatch then
			if FFlagCapturesInExpStickersAndVoiceModule then
				MomentsCreationModule.resetCreationFlow(MomentsCreationModule.Enums.CreationFlowState.Preview)
			end
			UseDispatchResult(MomentsCreationFlowClosedModule())
		end
	end, {
		IsUseStateResultMatch,
		UseDispatchResult,
		MomentsCreationModule
	})
	
	return if IsUseStateResultMatch then ReactModule.createElement(CreationFlowScreen, { excludeGallery = true, host = UseMemoResult }) else nil
end

return function()
	-- upvalues: UseSelectorFunction (copy), ConstantsModule (copy), ReactModule (copy), MomentsCreationScreen (copy)
	local UseSelectorResult = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].MomentsCreationFlow.IsOpen
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		-- upvalues: ConstantsModule (upval)
		return p1[ConstantsModule.RoduxKey].MomentsCreationFlow.Capture
	end)
	
	return if UseSelectorResult and UseSelectorResult1 ~= nil then ReactModule.createElement(MomentsCreationScreen, { expectedCapture = UseSelectorResult1 }) else nil
end