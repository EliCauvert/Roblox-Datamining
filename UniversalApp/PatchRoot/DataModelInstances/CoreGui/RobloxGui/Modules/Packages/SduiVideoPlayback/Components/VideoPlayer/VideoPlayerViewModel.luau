local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CreateVideoEditPlaybackModule = require(Components.Parent.createVideoEditPlayback)
local GetAuthorizedVideoUriModule = require(Components.Parent.getAuthorizedVideoUri)
local GetVideoEditsModule = require(Components.Parent.getVideoEdits)
local CreateVideoPlayerHoldModule = require(script.Parent.createVideoPlayerHold)
local SduiVideoPlaybackErrorsModule = require(Components.Parent.Generated.SduiVideoPlaybackErrors)

local function noCleanup() end

local function _(p1, p2): boolean
	local Trim = if p1 then p1.trim else nil
	local Trim1 = if p2 then p2.trim else nil
	
	return if Trim == nil or Trim1 == nil then Trim == Trim1 else Trim.startTime == Trim1.startTime and Trim.endTime == Trim1.endTime
end

local _ = function(p1, p2): boolean
	local Music = if p1 then p1.music else nil
	local Music1 = if p2 then p2.music else nil
	
	return if Music == nil or Music1 == nil then Music == Music1 else Music.assetId == Music1.assetId and Music.startTime == Music1.startTime
end

local function nodeEquals(p1, p2): boolean
	local Flag = false
	
	if p1.assetUri == p2.assetUri then
		Flag = false
		
		if p1.videoUri == p2.videoUri then
			Flag = false
			
			if p1.isEditsValid == p2.isEditsValid then
				Flag = false
				
				if p1.edits == nil == (p2.edits == nil) then
					local Edits = p1.edits
					local Edits1 = p2.edits
					local Trim = if Edits then Edits.trim else nil
					local Trim1 = if Edits1 then Edits1.trim else nil
					Flag = if Trim == nil or Trim1 == nil then Trim == Trim1 else Trim.startTime == Trim1.startTime and Trim.endTime == Trim1.endTime
					
					if Flag then
						local Edits2 = p1.edits
						local Edits21 = p2.edits
						local Music = if Edits2 then Edits2.music else nil
						local Music1 = if Edits21 then Edits21.music else nil
						Flag = if Music == nil or Music1 == nil then Music == Music1 and (p1.isBehaviorSupported == p2.isBehaviorSupported and (p1.isPlaybackWanted == p2.isPlaybackWanted and (p1.isLooped == p2.isLooped and (p1.isMuted == p2.isMuted and (p1.isSilent == p2.isSilent and (p1.loadingImage == p2.loadingImage and p1.scaleType == p2.scaleType))))) and p1.cornerRadius == p2.cornerRadius) else Music.assetId == Music1.assetId and Music.startTime == Music1.startTime and (p1.isBehaviorSupported == p2.isBehaviorSupported and (p1.isPlaybackWanted == p2.isPlaybackWanted and (p1.isLooped == p2.isLooped and (p1.isMuted == p2.isMuted and (p1.isSilent == p2.isSilent and (p1.loadingImage == p2.loadingImage and p1.scaleType == p2.scaleType))))) and p1.cornerRadius == p2.cornerRadius)
					end
				end
			end
		end
	end
	return Flag
end

local _ = function(Text: string)
	return if Text == nil or Text == "" then nil elseif string.find(Text, "://", 1, true) then Text else `rbxassetid://{Text}`
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), GetVideoEditsModule (copy), GetAuthorizedVideoUriModule (copy), nodeEquals (copy), CreateVideoPlayerHoldModule (copy), SduiVideoPlaybackErrorsModule (copy), noCleanup (copy), CreateVideoEditPlaybackModule (copy)
	local Clock = GetRuntimeHostFunction().clock
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Flag = false
	local TrimStartTime = nil
	local TrimEndTime = nil
	local MusicAssetId = nil
	local MusicStartTime = nil
	local v1 = nil
	local IsEditsValid = true
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), Flag (ref), TrimStartTime (ref), TrimEndTime (ref), MusicAssetId (ref), MusicStartTime (ref), v1 (ref), IsEditsValid (ref), GetVideoEditsModule (upval), GetAuthorizedVideoUriModule (upval)
		local InputsResult = p1.inputs(p2)
		local TrimStartTime1 = InputsResult.trimStartTime
		local TrimEndTime1 = InputsResult.trimEndTime
		local MusicAssetId1 = InputsResult.musicAssetId
		local MusicStartTime1 = InputsResult.musicStartTime
		
		if not Flag or TrimStartTime ~= TrimStartTime1 or TrimEndTime ~= TrimEndTime1 or MusicAssetId ~= MusicAssetId1 or MusicStartTime ~= MusicStartTime1 then
			Flag = true
			TrimStartTime = TrimStartTime1
			TrimEndTime = TrimEndTime1
			MusicAssetId = MusicAssetId1
			MusicStartTime = MusicStartTime1
			v1, IsEditsValid = GetVideoEditsModule.getVideoEdits({
				trimStartTime = TrimStartTime1,
				trimEndTime = TrimEndTime1,
				musicAssetId = MusicAssetId1,
				musicStartTime = MusicStartTime1
			})
		end
		local Edits = v1
		local VideoAssetId: string = InputsResult.videoAssetId
		local VideoAssetId1 = if VideoAssetId == nil or VideoAssetId == "" then nil elseif string.find(VideoAssetId, "://", 1, true) then VideoAssetId else `rbxassetid://{VideoAssetId}`
		local HasIsPlaybackEnabledByClient: boolean = InputsResult.isPlaybackEnabledByClient ~= nil or (InputsResult.playbackBehavior == nil or InputsResult.playbackBehavior == "PlayWhenReady")
		local IsMuted = InputsResult.muted ~= false
		
		return {
			assetUri = VideoAssetId1,
			videoUri = if VideoAssetId1 == nil then "" else GetAuthorizedVideoUriModule(VideoAssetId1, InputsResult.accessContext),
			edits = Edits,
			isEditsValid = IsEditsValid,
			isBehaviorSupported = HasIsPlaybackEnabledByClient,
			isPlaybackWanted = if InputsResult.isPlaybackEnabledByClient == nil then HasIsPlaybackEnabledByClient else InputsResult.isPlaybackEnabledByClient,
			isLooped = not (Edits ~= nil and Edits.trim ~= nil) and InputsResult.loop == true,
			isMuted = IsMuted,
			isSilent = IsMuted or Edits ~= nil and Edits.music ~= nil,
			loadingImage = InputsResult.loadingImage,
			scaleType = InputsResult.scaleType or Enum.ScaleType.Crop,
			cornerRadius = InputsResult.cornerRadius
		}
	end, nodeEquals)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy)
		return Computed(p2).videoUri
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy)
		return Computed(p2).edits
	end, function(p2, p3): boolean
		local IsEndTimeMatch = false
		
		if p2 == nil == (p3 == nil) then
			local Trim = if p2 then p2.trim else nil
			local Trim1 = if p3 then p3.trim else nil
			IsEndTimeMatch = if Trim == nil or Trim1 == nil then Trim == Trim1 else Trim.startTime == Trim1.startTime and Trim.endTime == Trim1.endTime
			
			if IsEndTimeMatch then
				local Music = if p2 then p2.music else nil
				local Music1 = if p3 then p3.music else nil
				
				if Music == nil or Music1 == nil then
					return Music == Music1
				end
				IsEndTimeMatch = Music.assetId == Music1.assetId and Music.startTime == Music1.startTime
			end
		end
		return IsEndTimeMatch
	end)
	local VideoPlayerHoldModule = CreateVideoPlayerHoldModule(p1, Computed)
	local Computed3 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy), VideoPlayerHoldModule (copy)
		local ComputedResult = Computed(p2)
		
		return ComputedResult.assetUri ~= nil and (ComputedResult.isPlaybackWanted and (ComputedResult.isEditsValid and (VideoPlayerHoldModule.isHoldPlaying == nil or VideoPlayerHoldModule.isHoldPlaying(p2))))
	end)
	local Computed4 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Computed3 (copy), Signal3 (copy)
		return Computed3(p2) and not Signal3(p2)
	end)
	local NowResult = nil
	local Callback: (() -> ())? = nil
	
	local function _()
		-- upvalues: Callback (ref)
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
	end
	
	local function failLoad(Reason)
		-- upvalues: VideoPlayerHoldModule (copy), p1 (copy), Computed (copy), SduiVideoPlaybackErrorsModule (upval)
		VideoPlayerHoldModule.stop()
		local PeekInputsResult = p1.peekInputs()
		local Match: string = string.match(Computed(false).assetUri or "", "^rbxassetid://(%d+)") or "unknown"
		SduiVideoPlaybackErrorsModule.report("videoLoadFailure", `Video asset {Match} failed to load: {Reason}`, {
			videoAssetId = Match,
			reason = Reason,
			hasAccessContext = tostring(PeekInputsResult.accessContext ~= nil and PeekInputsResult.accessContext ~= ""),
			source = PeekInputsResult.source,
			sourceId = PeekInputsResult.sourceId
		})
	end
	
	local function onFrameLoaded(Sound)
		-- upvalues: Signal3 (copy), Clock (copy), NowResult (ref), p1 (copy), Computed (copy), GetVideoEditsModule (upval), Callback (ref), Signal2_1 (copy)
		if Signal3(false) then return end
		local NowResult1 = Clock.now()
		local NowResultDelta = if NowResult == nil or NowResult > NowResult1 then -1 else NowResult1 - NowResult
		local OnVideoLoadedFunction: (any, any) -> () = p1.peekInputs().onVideoLoaded
		
		if OnVideoLoadedFunction ~= nil then
			local Edits = Computed(false).edits
			local TimeLength = Sound.TimeLength
			
			if Edits ~= nil and Edits.trim ~= nil then
				local PlaybackRange, PlaybackRange2 = GetVideoEditsModule.getPlaybackRange(TimeLength, Edits.trim)
				TimeLength = PlaybackRange2 - PlaybackRange
			end
			OnVideoLoadedFunction(TimeLength, NowResultDelta)
		end
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		Signal2_1(true)
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), Computed (copy), SduiVideoPlaybackErrorsModule (upval), failLoad (copy), Computed1 (copy), Computed3 (copy), NowResult (ref), Signal2_2 (copy), noCleanup (upval), Clock (copy), GetRuntimeHostFunction (upval), Callback (ref), Signal (copy), Computed4 (copy), Computed2 (copy), onFrameLoaded (copy), VideoPlayerHoldModule (copy), CreateVideoEditPlaybackModule (upval)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval), Computed (upval)
			local InputsResult = p1.inputs(p3)
			
			return Computed(p3).assetUri ~= nil, InputsResult.isPlaybackEnabledByClient == nil and not Computed(p3).isBehaviorSupported, InputsResult.source == "" or InputsResult.sourceId == ""
		end, function(p3, p4, p5)
			-- upvalues: p1 (upval), SduiVideoPlaybackErrorsModule (upval)
			local PeekInputsResult = p1.peekInputs()
			
			if not p3 then
				SduiVideoPlaybackErrorsModule.report("missingVideoAssetId", "Missing videoAssetId for video player", { value = PeekInputsResult.videoAssetId or "" })
			end
			if p4 then
				SduiVideoPlaybackErrorsModule.report("unsupportedPlaybackBehavior", "Unsupported playbackBehavior for video player", { value = PeekInputsResult.playbackBehavior or "" })
			end
			if p5 then
				SduiVideoPlaybackErrorsModule.report("missingAnalyticsData", "Missing source or sourceId for video player analytics", {})
			end
			return nil
		end)
		p2.effectOnChange(function(p3)
			-- upvalues: Computed (upval)
			local ComputedResult = Computed(p3)
			
			return ComputedResult.isEditsValid, ComputedResult.isPlaybackWanted, ComputedResult.videoUri
		end, function(p3, p4)
			-- upvalues: SduiVideoPlaybackErrorsModule (upval), failLoad (upval)
			if not p3 and p4 then
				SduiVideoPlaybackErrorsModule.report("invalidVideoEdits", "The video's trim or music edits are invalid", {})
				failLoad("InvalidEdits")
			end
			return nil
		end)
		p2.effect(function(p3)
			-- upvalues: Computed1 (upval), Computed3 (upval), NowResult (upval), Signal2_2 (upval), noCleanup (upval), Clock (upval), GetRuntimeHostFunction (upval), failLoad (upval), Callback (upval)
			local ComputedResult = Computed1(p3)
			
			if not Computed3(p3) or ComputedResult == "" then
				NowResult = nil
				Signal2_2(false)
				
				return noCleanup
			end
			if NowResult == nil then
				NowResult = Clock.now()
			end
			Signal2_2(false)
			local WatchAssetFetchFailureResult = GetRuntimeHostFunction().content.watchAssetFetchFailure(ComputedResult, function(Reason)
				-- upvalues: Signal2_2 (upval), failLoad (upval)
				Signal2_2(true)
				failLoad(Reason)
			end)
			Callback = WatchAssetFetchFailureResult
			
			return function()
				-- upvalues: WatchAssetFetchFailureResult (copy), NowResult (upval), Callback (upval)
				WatchAssetFetchFailureResult()
				NowResult = nil
				
				if Callback == WatchAssetFetchFailureResult then
					Callback = nil
				end
			end
		end)
		local v2 = nil
		p2.effect(function(p3)
			-- upvalues: Signal (upval), Computed1 (upval), Computed4 (upval), Computed2 (upval), noCleanup (upval), onFrameLoaded (upval), p1 (upval), VideoPlayerHoldModule (upval), v2 (ref), CreateVideoEditPlaybackModule (upval), Computed (upval)
			local SignalResult = Signal(p3)
			local ComputedResult = Computed1(p3)
			local ComputedResult1 = Computed4(p3)
			local ComputedResult2 = Computed2(p3)
			
			if SignalResult == nil or not ComputedResult1 or ComputedResult == "" then
				return noCleanup
			end
			SignalResult.Video = ComputedResult
			local List = {}
			local Flag = false
			table.insert(List, SignalResult.Loaded:Connect(function()
				-- upvalues: Flag (ref), onFrameLoaded (upval), SignalResult (copy)
				if not Flag then
					Flag = true
					onFrameLoaded(SignalResult)
					
					return
				end
			end))
			
			local function onVideoLooped()
				-- upvalues: p1 (upval)
				local OnVideoLoopedFunction: () -> () = p1.peekInputs().onVideoLooped
				
				if OnVideoLoopedFunction ~= nil then
					OnVideoLoopedFunction()
				end
			end
			
			local function onVideoEnded()
				-- upvalues: p1 (upval), VideoPlayerHoldModule (upval)
				local OnVideoEndedFunction: () -> () = p1.peekInputs().onVideoEnded
				VideoPlayerHoldModule.stop()
				
				if OnVideoEndedFunction ~= nil then
					OnVideoEndedFunction()
				end
			end
			
			if ComputedResult2 == nil then
				table.insert(List, SignalResult.DidLoop:Connect(onVideoLooped))
				table.insert(List, SignalResult.Ended:Connect(onVideoEnded))
			else
				v2 = CreateVideoEditPlaybackModule(SignalResult, ComputedResult2, function(): boolean
					-- upvalues: p1 (upval)
					return p1.peekInputs().loop == true
				end, function()
					-- upvalues: onVideoEnded (copy), onVideoLooped (copy)
					return { onEnded = onVideoEnded, onLooped = onVideoLooped }
				end)
				v2.setMuted(Computed(false).isMuted)
			end
			if SignalResult.IsLoaded and not Flag then
				Flag = true
				onFrameLoaded(SignalResult)
			end
			return function()
				-- upvalues: List (copy), v2 (upval), SignalResult (copy)
				for _, Connection in List do
					Connection:Disconnect()
				end
				if v2 ~= nil then
					v2.destroy()
					v2 = nil
				end
				SignalResult.Video = ""
			end
		end)
		p2.effect(function(p4)
			-- upvalues: Computed (upval), v2 (ref), noCleanup (upval)
			local IsMuted = Computed(p4).isMuted
			
			if v2 ~= nil then
				v2.setMuted(IsMuted)
			end
			return noCleanup
		end)
	end)
	
	return {
		hasVideo = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: Computed (copy)
			return Computed(p3).assetUri ~= nil
		end),
		videoUri = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed4 (copy), Computed (copy)
			return if Computed4(p3) then Computed(p3).videoUri else ""
		end),
		isPlaying = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: Computed4 (copy), Computed (copy)
			return Computed4(p3) and Computed(p3).edits == nil
		end),
		isLooped = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).isLooped
		end),
		isSilent = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).isSilent
		end),
		isSkeletonShown = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: Computed4 (copy), Signal1 (copy)
			return Computed4(p3) and not Signal1(p3)
		end),
		thumbnail = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).loadingImage
		end),
		scaleType = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).scaleType
		end),
		cornerRadius = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).cornerRadius
		end),
		onVideoFrameChanged = function(p3)
			-- upvalues: Signal2 (copy)
			Signal2(p3)
		end
	}
end