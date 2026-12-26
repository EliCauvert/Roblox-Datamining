-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local MediaPlaybackModule = require(Parent.MediaPlayback)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.LibraryAudioPlayerView)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceLibraryAudioScrubModule = require(BuildExperience.Flags.FFlagBuildExperienceLibraryAudioScrub)
local UseLibraryAudioScrubModule = require(script.Parent.useLibraryAudioScrub)

return function(p1)
	-- upvalues: MediaPlaybackModule (copy), NavigationModule (copy), ReactModule (copy), RoactNavigationModule (copy), SignalsReactModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceLibraryAudioScrubModule (copy), UseLibraryAudioScrubModule (copy)
	local IsIsActive = p1.isActive ~= false
	local UseAudioStoreResult = MediaPlaybackModule.useAudioStore(p1.soundId, false)
	local UseNavigationResult = NavigationModule.useNavigation()
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseNavigationResult == nil or UseNavigationResult.isFocused())
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseNavigationResult (copy), RoactNavigationModule (upval)
		UseStateResult2(UseNavigationResult == nil or UseNavigationResult.isFocused())
		
		if UseNavigationResult == nil then
			return nil
		else
			local AddListenerResult = UseNavigationResult.addListener(RoactNavigationModule.Events.WillFocus, function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(true)
			end)
			local AddListenerResult1 = UseNavigationResult.addListener(RoactNavigationModule.Events.WillBlur, function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(false)
			end)
			
			return function()
				-- upvalues: AddListenerResult (copy), AddListenerResult1 (copy)
				AddListenerResult.remove()
				AddListenerResult1.remove()
			end
		end
	end, { UseNavigationResult or false })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseAudioStoreResult.getIsPlaying)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseAudioStoreResult.getIsLoaded)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(UseAudioStoreResult.getDuration)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseAudioStoreResult.getElapsed)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_1 (copy), UseSignalStateResult1 (copy), SendBuildExperienceEventModule (upval)
		UseStateResult2_1(false)
		
		if UseSignalStateResult1 then
			return nil
		else
			local DelayedThread = task.delay(15, function()
				-- upvalues: UseStateResult2_1 (upval), SendBuildExperienceEventModule (upval)
				UseStateResult2_1(true)
				SendBuildExperienceEventModule("LIBRARY_FETCH_FAILED", { universeId = game.GameId, placeId = game.PlaceId }, {
					surface = "Detail",
					kind = "Sound",
					reason = "audio_load_timeout"
				})
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		end
	end, { UseAudioStoreResult, UseSignalStateResult1 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult1 (copy), UseStateResult (copy), IsIsActive (copy), UseSignalStateResult (copy), UseAudioStoreResult (copy), MediaPlaybackModule (upval), SendBuildExperienceEventModule (upval)
		if not UseSignalStateResult1 or not UseStateResult or not IsIsActive then return end
		if UseSignalStateResult then
			UseAudioStoreResult.pause()
		else
			MediaPlaybackModule.getAudioPlaybackStore(false).pauseAll()
			UseAudioStoreResult.play()
		end
		SendBuildExperienceEventModule("LIBRARY_ASSET_CLICK", { universeId = game.GameId, placeId = game.PlaceId }, {
			surface = "Detail",
			kind = "Sound",
			action = if UseSignalStateResult then "pause" else "play"
		})
	end, {
		UseAudioStoreResult,
		UseSignalStateResult1,
		UseSignalStateResult,
		UseStateResult,
		IsIsActive
	})
	local UseRefResult = ReactModule.useRef(false)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseSignalStateResult1 (copy), IsIsActive (copy), UseStateResult (copy), UseSignalStateResult (copy), UseAudioStoreResult (copy)
		UseRefResult.current = UseSignalStateResult1 and (IsIsActive and (UseStateResult and UseSignalStateResult))
		UseAudioStoreResult.pause()
	end, {
		UseAudioStoreResult,
		UseSignalStateResult1,
		IsIsActive,
		UseStateResult,
		UseSignalStateResult
	})
	local UseResult2 = ReactModule.useCallback(function(Value: number)
		-- upvalues: UseSignalStateResult1 (copy), IsIsActive (copy), UseStateResult (copy), UseAudioStoreResult (copy), UseSignalStateResult2 (copy)
		if UseSignalStateResult1 and IsIsActive and UseStateResult then
			UseAudioStoreResult.seek(math.clamp(Value, 0, 1) * UseSignalStateResult2)
		end
	end, {
		UseAudioStoreResult,
		UseSignalStateResult2,
		UseSignalStateResult1,
		IsIsActive,
		UseStateResult
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), IsIsActive (copy), UseStateResult (copy), UseAudioStoreResult (copy)
		if UseRefResult.current and IsIsActive and UseStateResult then
			UseAudioStoreResult.play()
		end
		UseRefResult.current = false
	end, { UseAudioStoreResult, IsIsActive, UseStateResult })
	local UseLibraryAudioScrubModuleResult = if FFlagBuildExperienceLibraryAudioScrubModule then UseLibraryAudioScrubModule({
		audioStore = UseAudioStoreResult,
		elapsed = UseSignalBindingResult,
		duration = UseSignalStateResult2,
		canSeek = UseSignalStateResult1 and (IsIsActive and UseStateResult)
	}) else nil
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseAudioStoreResult (copy), IsIsActive (copy)
		if not UseStateResult then
			UseAudioStoreResult.stop()
			
			return
		end
		if not IsIsActive then
			UseAudioStoreResult.pause()
		end
	end, { UseAudioStoreResult, UseStateResult, IsIsActive })
	ReactModule.useEffect(function()
		-- upvalues: UseAudioStoreResult (copy)
		return function()
			-- upvalues: UseAudioStoreResult (upval)
			UseAudioStoreResult.stop()
		end
	end, { UseAudioStoreResult })
	
	return {
		isCompact = p1.isCompact,
		title = p1.title,
		artist = p1.soundLabel or "",
		isPlaying = UseSignalStateResult,
		elapsed = if UseLibraryAudioScrubModuleResult == nil then UseSignalBindingResult else UseLibraryAudioScrubModuleResult.elapsed,
		progress = if UseLibraryAudioScrubModuleResult == nil then nil else UseLibraryAudioScrubModuleResult.progress,
		duration = UseSignalStateResult2,
		onTogglePlayback = UseResult,
		onSeek = if UseLibraryAudioScrubModuleResult == nil then UseResult2 else UseLibraryAudioScrubModuleResult.onScrub,
		onSeekStarted = if UseLibraryAudioScrubModuleResult == nil then UseResult1 else UseLibraryAudioScrubModuleResult.onScrubStarted,
		onSeekEnded = if UseLibraryAudioScrubModuleResult == nil then UseResult3 else UseLibraryAudioScrubModuleResult.onScrubEnded,
		scrubWithPointer = UseLibraryAudioScrubModuleResult ~= nil or nil,
		unavailableText = p1.unavailableText,
		status = if UseSignalStateResult1 then "Ready" elseif UseStateResult1 then "Failed" else "Loading"
	}
end