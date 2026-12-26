-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseDictationInputBarModule = require(Parent.DictationCore.useDictationInputBar)
local ConstantsModule = require(Parent.DictationCore.Constants)
local GetDictationInputModeModule = require(script.Parent.getDictationInputMode)
local FFlagMessageComposerDictationNotices = require(Parent.SharedFlags).FFlagMessageComposerDictationNotices
local UseDictationNoticesModule = if FFlagMessageComposerDictationNotices then require(script.Parent.useDictationNotices) else nil
local DictationState = ConstantsModule.DictationState

return function(p1, p2, OnSubmit, p3, p4)
	-- upvalues: ReactModule (copy), FFlagMessageComposerDictationNotices (copy), UseDictationNoticesModule (copy), UseDictationInputBarModule (copy), GetDictationInputModeModule (copy), DictationState (copy), SignalsReactModule (copy)
	local Enabled = p1 ~= nil
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(not p3)
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2 (copy), p3 (copy)
		UseBindingResult2(not p3)
	end, { p3 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p2 (copy)
		local Current = p2.current
		
		return if Current then Current.Text else nil
	end, { p2 })
	local UseResult1 = ReactModule.useCallback(function(Text)
		-- upvalues: p2 (copy)
		local Current = p2.current
		
		if Current then
			Current.Text = Text
		end
	end, { p2 })
	local OnError = if p1 then p1.onError else nil
	local UseDictationNoticesModuleResult = if FFlagMessageComposerDictationNotices then UseDictationNoticesModule(Enabled and OnError == nil) else nil
	
	if FFlagMessageComposerDictationNotices and OnError == nil then
		OnError = UseDictationNoticesModuleResult.onError
	end
	local UseDictationInputBarModuleResult = UseDictationInputBarModule({
		getText = UseResult,
		setText = UseResult1,
		onSubmit = OnSubmit,
		hasText = UseBindingResult,
		inputMode = GetDictationInputModeModule(if p1 then p1.handsFreeEnabled else nil),
		onError = OnError,
		onPermissionResolved = if FFlagMessageComposerDictationNotices then UseDictationNoticesModuleResult.onPermissionResolved else nil,
		containerName = if p1 then p1.surfaceName else nil,
		logger = if p1 then p1.logger else nil
	})
	local GetDictationStateFunction = UseDictationInputBarModuleResult.dictation.getDictationState
	local CancelFunction = UseDictationInputBarModuleResult.dictation.cancel
	ReactModule.useEffect(function()
		-- upvalues: p4 (copy), Enabled (copy), GetDictationStateFunction (copy), DictationState (upval), CancelFunction (copy)
		if (not p4 or not Enabled) and GetDictationStateFunction(false) ~= DictationState.Idle then
			CancelFunction()
		end
	end, { p4, Enabled, GetDictationStateFunction, CancelFunction })
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetDictationStateFunction)
	local IsUseSignalStateResultMatch: boolean = Enabled and (UseSignalStateResult == DictationState.Recording or UseSignalStateResult == DictationState.Transcribing)
	local IsNotUseSignalStateResultMatch: boolean = Enabled and UseSignalStateResult ~= DictationState.Idle
	local OnActiveChanged = if p1 then p1.onActiveChanged else nil
	ReactModule.useEffect(function()
		-- upvalues: OnActiveChanged (copy), IsNotUseSignalStateResultMatch (copy)
		if OnActiveChanged == nil or not IsNotUseSignalStateResultMatch then
			return nil
		else
			OnActiveChanged(true)
			
			return function()
				-- upvalues: OnActiveChanged (upval)
				OnActiveChanged(false)
			end
		end
	end, { IsNotUseSignalStateResultMatch, OnActiveChanged })
	
	if FFlagMessageComposerDictationNotices then
		local OnSessionStartedFunction = UseDictationNoticesModuleResult.onSessionStarted
		ReactModule.useEffect(function()
			-- upvalues: IsNotUseSignalStateResultMatch (copy), OnSessionStartedFunction (copy)
			if IsNotUseSignalStateResultMatch then
				OnSessionStartedFunction()
			end
		end, { IsNotUseSignalStateResultMatch, OnSessionStartedFunction })
	end
	return Enabled, UseDictationInputBarModuleResult, IsUseSignalStateResultMatch
end