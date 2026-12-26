-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.2ms ]]

local TeleportService = game:GetService("TeleportService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")
local ExperienceStateReplayPreloadAssets = game:DefineFastFlag("ExperienceStateReplayPreloadAssets", false)
local FFlagExperienceStateReplaySourceClockPlaybackModule = require(script.Parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)
local FFlagExperienceStateReplayRecordedViewportEventModule = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local ExperienceStateReplayCaptureMetadataUrl = game:DefineFastString("ExperienceStateReplayCaptureMetadataUrl", "https://apis.roblox.com/data-model-capture-service/v1/GetCaptureMetadataByEngineContextGuid")

function debugPrint(_) end

local function SetLoadedState(p1, p2)
	debugPrint("playResult minFrameNumber " .. tostring(p2.minFrameNumber) .. " maxFrameNumber " .. tostring(p2.maxFrameNumber) .. " minEpoch " .. tostring(p2.minEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(p2.minEpoch):ToIsoDate()) .. " maxEpoch " .. tostring(p2.maxEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(p2.maxEpoch):ToIsoDate()))
	p1.minLoadedFrameNumber = p2.minFrameNumber
	p1.maxLoadedFrameNumber = p2.maxFrameNumber
	p1.minLoadedEpoch = p2.minEpoch
	p1.maxLoadedEpoch = p2.maxEpoch
	
	if p1.minOverallEpoch == nil then
		p1.minOverallEpoch = p1.minLoadedEpoch
		p1.maxOverallEpoch = p1.maxLoadedEpoch
	elseif p1.sourceType == Enum.ExperienceStateRecordingLoadSourceType.File then
		p1.minOverallEpoch = math.min(p1.minLoadedEpoch, p1.minOverallEpoch)
		p1.maxOverallEpoch = math.max(p1.maxLoadedEpoch, p1.maxOverallEpoch)
	end
	p1.loadedLengthSeconds = (p1.maxLoadedEpoch - p1.minLoadedEpoch) / 1000
	p1.overallLengthSeconds = (p1.maxOverallEpoch - p1.minOverallEpoch) / 1000
	p1.replayToLoadedStartSeconds = (p1.minLoadedEpoch - p1.minOverallEpoch) / 1000
	debugPrint("minOverallEpoch " .. tostring(p1.minOverallEpoch) .. " maxOverallEpoch " .. tostring(p1.maxOverallEpoch) .. " overallLengthSeconds " .. tostring(p1.overallLengthSeconds) .. " loadedLengthSeconds " .. tostring(p1.loadedLengthSeconds))
	local LoadedLengthSecondsRatio = p1.loadedLengthSeconds / p1.overallLengthSeconds
	p1.ScrubberLoadProgress.Size = UDim2.new(LoadedLengthSecondsRatio, 0, 1, 0)
	local ReplayToLoadedStartSecondsRatio = p1.replayToLoadedStartSeconds / p1.overallLengthSeconds
	p1.ScrubberLoadProgress.Position = UDim2.new(ReplayToLoadedStartSecondsRatio, 0, 0, 0)
	debugPrint("loadedPercent " .. tostring(LoadedLengthSecondsRatio) .. " loadedStartPercent " .. tostring(ReplayToLoadedStartSecondsRatio))
end

function _getMetadataForUser(p1)
	-- upvalues: ExperienceStateRecordingService (copy)
	print((ExperienceStateRecordingService:ListRecordingsAsync(p1, "")))
end

local Module = {
	SetLoadedState = SetLoadedState,
	decodeCaptureMetadata = function(Input)
		-- upvalues: HttpService (copy)
		local Data = HttpService:JSONDecode(Input)
		local Metadata = Data and Data.metadata
		
		if type(Metadata) ~= "table" then
			error("capture metadata response has no metadata object")
		end
		local Number: number? = tonumber(Metadata.placeId)
		local Number1: number? = tonumber(Metadata.placeVersion)
		local RecordingStartUtcTime = Metadata.recordingStartUtcTime
		local RecordingEndUtcTime = Metadata.recordingEndUtcTime
		
		if Number == nil or Number1 == nil then
			error("capture metadata is missing placeId/placeVersion")
		end
		return Number, Number1, RecordingStartUtcTime, RecordingEndUtcTime
	end
}

function getMetadataForGuid(EngineContextGuid, Callback1, Callback, p1)
	-- upvalues: ExperienceStateReplayCaptureMetadataUrl (copy), HttpService (copy), Module (copy)
	local function fail(Str) --[[ Line: 123 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Callback (copy)
		if Callback == nil then
			warn(Str)
		else
			Callback(Str)
		end
	end
	
	return (p1 or function(Options, p2)
		-- upvalues: HttpService (upval)
		return HttpService:RequestInternal(Options):Start(p2)
	end)({
		Method = "POST",
		Url = ExperienceStateReplayCaptureMetadataUrl,
		Body = HttpService:JSONEncode({ engineContextGuid = EngineContextGuid }),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}, function(p2, List)
		-- upvalues: Callback (copy), HttpService (upval), Callback1 (copy), Module (upval), EngineContextGuid (copy), fail (copy)
		if p2 then
			if Callback == nil then
				print(List.Body)
				local Metadata = HttpService:JSONDecode(List.Body).metadata
				Callback1(tonumber(Metadata.placeId), (tonumber(Metadata.placeVersion)))
				
				return nil
			end
			local Success, Result, Result3, Result4, Result5 = pcall(Module.decodeCaptureMetadata, List.Body)
			
			if Success then
				local Success1, Result1 = pcall(Callback1, Result, Result3, Result4, Result5)
				
				if not Success1 then
					local Text2 = "Failed to process metadata for GUID " .. tostring(EngineContextGuid) .. ": " .. tostring(Result1)
					fail(Text2)
				end
				return nil
			else
				local Text1 = "Failed to decode metadata for GUID " .. tostring(EngineContextGuid) .. ": " .. tostring(Result)
				fail(Text1)
				return nil
			end
		else
			local Text = "Failed to get metadata for GUID: " .. tostring(EngineContextGuid) .. " Error: " .. tostring(List and List.Status)
			
			if Callback == nil then
				warn(Text)
				
				for i, Value in pairs(List) do
					print(i, Value)
				end
			else
				fail(Text)
			end
			return nil
		end
	end)
end

Module.getMetadataForGuid = getMetadataForGuid

local function reportCaptureLoadFailure(p2, p3, Callback: (any) -> ()) --[[ Line: 179 | Recovered 6 calls inlined by the compiler ]]
	p2.LoadingOverlay.Visible = false
	p2.state.Loading = false
	warn(p3)
	
	if Callback ~= nil then
		Callback(p3)
	end
end

local function setLoading(p2, Loading) --[[ Line: 188 | Recovered 10 calls inlined by the compiler ]]
	p2.LoadingOverlay.Visible = Loading
	p2.state.Loading = Loading
end

local function resetReplayState(p2) --[[ Line: 193 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: FFlagExperienceStateReplayRecordedViewportEventModule (copy)
	p2.minLoadedFrameNumber = 0
	p2.maxLoadedFrameNumber = 0
	p2.minLoadedEpoch = 0
	p2.maxLoadedEpoch = 0
	p2.minOverallEpoch = nil
	p2.maxOverallEpoch = nil
	p2.nextSliceToLoad = nil
	p2.noncontiguousSliceToLoad = nil
	
	if FFlagExperienceStateReplayRecordedViewportEventModule and p2.resetRecordedScreenContext then
		p2.resetRecordedScreenContext()
	end
end

local function prepareReplay(p2, RecordingsToPlayback, PlaceURL, SourceType) --[[ Line: 208 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagExperienceStateReplayRecordedViewportEventModule (copy), resetReplayState (copy), setLoading (copy)
	setLoading(p2, true)
	resetReplayState(p2)
	p2.recordingsToPlayback = RecordingsToPlayback
	p2.placeURL = PlaceURL
	p2.sourceType = SourceType
end

function Module:loadGUIDSlices(p2, _, _)
	print((getMetadataForGuid(p2)))
end

function Module.loadGUID(p2, DirectGuid, Callback1, Callback, Callback2, p3, p4)
	-- upvalues: ExperienceStateRecordingService (copy), Module (copy), FFlagExperienceStateReplayRecordedViewportEventModule (copy), resetReplayState (copy), setLoading (copy), reportCaptureLoadFailure (copy), prepareReplay (copy)
	debugPrint("Loading slices for GUID: " .. tostring(DirectGuid))
	local RecordingService = if p4 and p4.recordingService then p4.recordingService else ExperienceStateRecordingService
	local Spawn = if p4 and p4.spawn then p4.spawn else task.spawn
	local SetLoadedState = if p4 and p4.setLoadedState then p4.setLoadedState else Module.SetLoadedState
	local LoadSlicesAfterFirst = if p4 and p4.loadSlicesAfterFirst then p4.loadSlicesAfterFirst else Module.loadSlicesAfterFirst
	local _ = (if p4 and p4.getMetadataForGuid then p4.getMetadataForGuid else getMetadataForGuid)(DirectGuid, function(p5, p6, p7, p8)
		-- upvalues: Callback1 (copy), RecordingService (copy), DirectGuid (copy), p2 (copy), FFlagExperienceStateReplayRecordedViewportEventModule (upval), Spawn (copy), SetLoadedState (copy), Callback2 (copy), LoadSlicesAfterFirst (copy), Callback (copy), p3 (copy), resetReplayState (upval), setLoading (upval), prepareReplay (upval)
		debugPrint("Received metadata - PlaceId: " .. tostring(p5) .. " PlaceVersion: " .. tostring(p6))
		
		if Callback1 ~= nil and (type(p7) ~= "string" or type(p8) ~= "string") then
			error("capture metadata is missing recording timestamps")
		end
		local ListCaptureURLsAsyncResult = RecordingService:ListCaptureURLsAsync(DirectGuid, if Callback1 == nil or type(p7) ~= "string" then "2024-12-10T00:20:14.556Z" else p7, if Callback1 == nil or type(p8) ~= "string" then "2026-12-18T00:25:59.412Z" else p8)
		local PlaceFileURLAsync = RecordingService:GetPlaceFileURLAsync(p6, p5)
		local Urls = ListCaptureURLsAsyncResult.urls
		local S3Url = Enum.ExperienceStateRecordingLoadSourceType.S3Url
		prepareReplay(p2, Urls, PlaceFileURLAsync, S3Url)
		for i, Value in p2.recordingsToPlayback do
			debugPrint("Recording " .. tostring(i) .. " " .. Value)
		end
		Spawn(function()
			-- upvalues: RecordingService (upval), p2 (upval), SetLoadedState (upval), Callback1 (upval), Callback2 (upval), Spawn (upval), LoadSlicesAfterFirst (upval), Callback (upval), p3 (upval), setLoading (upval)
			local Success, Result = pcall(function()
				-- upvalues: RecordingService (upval), p2 (upval), SetLoadedState (upval), Callback1 (upval), Callback2 (upval), Spawn (upval), LoadSlicesAfterFirst (upval), Callback (upval), p3 (upval), setLoading (upval)
				SetLoadedState(p2, (RecordingService:LoadPlaybackAsync(p2.recordingsToPlayback[1], p2.placeURL, Enum.ExperienceStateRecordingLoadMode.NewReplay, p2.sourceType)))
				p2.nextSliceToLoad = 2
				setLoading(p2, false)
				
				if Callback1 == nil then
					p2.ControlButtons(p2.PlayButton)
				else
					Callback1()
				end
				if #p2.recordingsToPlayback == 1 and Callback2 ~= nil then
					Callback2()
				else
					Spawn(function()
						-- upvalues: LoadSlicesAfterFirst (upval), p2 (upval), Callback2 (upval), Callback (upval), p3 (upval)
						LoadSlicesAfterFirst(p2, Callback2, Callback, p3)
					end)
				end
			end)
			
			if not Success then
				local Text = "Failed to load initial slice because " .. tostring(Result)
				p2.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
				
				if Callback == nil then
					warn(Text)
				else
					p2.LoadingOverlay.Visible = false
					p2.state.Loading = false
					warn(Text)
					
					if Callback ~= nil then
						Callback(Text)
					end
				end
			end
		end)
	end, if Callback == nil then nil else function(p9)
		-- upvalues: p2 (copy), Callback (copy), reportCaptureLoadFailure (upval)
		reportCaptureLoadFailure(p2, p9, Callback)
	end)
end

function Module.preloadAssets(p5)
	-- upvalues: Players (copy), ContentProvider (copy)
	local List = {}
	local ContentProvider1 = if p5 and p5.contentProvider then p5.contentProvider else ContentProvider
	
	for _, Value in if p5 and p5.roots then p5.roots else { workspace, Players } do
		for _, Descendant in Value:GetDescendants() do
			if Descendant:IsA("MeshPart") or Descendant:IsA("ImageLabel") or Descendant:IsA("ImageButton") or Descendant:IsA("Decal") or Descendant:IsA("Texture") or Descendant:IsA("SpecialMesh") or Descendant:IsA("Sound") or Descendant:IsA("ParticleEmitter") or Descendant:IsA("Beam") then
				table.insert(List, Descendant)
			end
		end
	end
	if #List > 0 then
		print("[PreloadAsync] preloading " .. tostring(#List) .. " asset instances")
		ContentProvider1:PreloadAsync(List)
		print("[PreloadAsync] completed")
	end
end

function Module.loadFileForCapture(p6, Dir, Callback, p7: (any) -> (), SliceCount: number, p8)
	-- upvalues: ExperienceStateRecordingService (copy), Module (copy), FFlagExperienceStateReplayRecordedViewportEventModule (copy), ExperienceStateReplayPreloadAssets (copy), reportCaptureLoadFailure (copy), resetReplayState (copy), setLoading (copy), prepareReplay (copy)
	local RecordingService = if p8 and p8.recordingService then p8.recordingService else ExperienceStateRecordingService
	local Spawn: (any) -> () = if p8 and p8.spawn then p8.spawn else task.spawn
	local SetLoadedState = if p8 and p8.setLoadedState then p8.setLoadedState else Module.SetLoadedState
	local PreloadAssets = if p8 and p8.preloadAssets then p8.preloadAssets else Module.preloadAssets
	local File = Enum.ExperienceStateRecordingLoadSourceType.File
	prepareReplay(p6, nil, nil, File)
	if SliceCount == nil then
		reportCaptureLoadFailure(p6, "FILE capture source is missing its exact slice count", p7)
	elseif SliceCount <= 0 then
		local Text = "FILE capture source has invalid slice count " .. tostring(SliceCount) .. "; expected a positive integer"
		reportCaptureLoadFailure(p6, Text, p7)
	else
		local function finishCapture() --[[ Line: 382 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: ExperienceStateReplayPreloadAssets (upval), PreloadAssets (copy), p6 (copy), Callback (copy), setLoading (upval)
			if ExperienceStateReplayPreloadAssets then
				PreloadAssets()
			end
			setLoading(p6, false)
			Callback()
		end
		
		Spawn(function()
			-- upvalues: SliceCount (copy), Dir (copy), RecordingService (copy), p6 (copy), SetLoadedState (copy), ExperienceStateReplayPreloadAssets (upval), PreloadAssets (copy), Callback (copy), p7 (copy), finishCapture (copy), reportCaptureLoadFailure (upval)
			local Text = "load local DMR"
			local Success, Result = pcall(function()
				-- upvalues: SliceCount (upval), Dir (upval), Text (ref), RecordingService (upval), p6 (upval), SetLoadedState (upval), ExperienceStateReplayPreloadAssets (upval), PreloadAssets (upval), Callback (upval), finishCapture (upval)
				local Count = 0
				while Count < SliceCount do
					local Formatted = string.format("%s/slices/slice_%02d.dmct", Dir, Count)
					Text = "load DMR slice " .. Formatted
					Text = "update loaded state for " .. Formatted
					SetLoadedState(p6, (RecordingService:LoadPlaybackAsync(Formatted, nil, if Count == 0 then Enum.ExperienceStateRecordingLoadMode.NewReplay else Enum.ExperienceStateRecordingLoadMode.ContiguousSlice, p6.sourceType)))
					Count += 1
				end
				Text = "finish local DMR capture load"
				finishCapture()
			end)
			
			if not Success then
				local Text1 = "Failed to " .. Text .. " because " .. tostring(Result)
				reportCaptureLoadFailure(p6, Text1, p7)
			end
		end)
	end
end

function Module.loadRwsForCapture(p9, Dir, Callback, p10: (any) -> (), p11)
	-- upvalues: ExperienceStateRecordingService (copy), Module (copy), FFlagExperienceStateReplayRecordedViewportEventModule (copy), ExperienceStateReplayPreloadAssets (copy), reportCaptureLoadFailure (copy), resetReplayState (copy), setLoading (copy), prepareReplay (copy)
	local RecordingService = if p11 and p11.recordingService then p11.recordingService else ExperienceStateRecordingService
	local Spawn: (any) -> () = if p11 and p11.spawn then p11.spawn else task.spawn
	local SetLoadedState = if p11 and p11.setLoadedState then p11.setLoadedState else Module.SetLoadedState
	local PreloadAssets = if p11 and p11.preloadAssets then p11.preloadAssets else Module.preloadAssets
	local RwsSourceType = if p11 and p11.rwsSourceType then p11.rwsSourceType else Enum.ExperienceStateRecordingLoadSourceType.Rws
	
	if Dir == "" then
		reportCaptureLoadFailure(p9, "RWS capture source has an empty directory", p10)
	else
		local RecordingsToPlayback = { Dir }
		prepareReplay(p9, RecordingsToPlayback, nil, RwsSourceType)
		Spawn(function()
			-- upvalues: RecordingService (copy), Dir (copy), p9 (copy), SetLoadedState (copy), ExperienceStateReplayPreloadAssets (upval), PreloadAssets (copy), Callback (copy), p10 (copy), reportCaptureLoadFailure (upval), setLoading (upval)
			local Success, Result = pcall(function()
				-- upvalues: RecordingService (upval), Dir (upval), p9 (upval), SetLoadedState (upval), ExperienceStateReplayPreloadAssets (upval), PreloadAssets (upval), Callback (upval), setLoading (upval)
				SetLoadedState(p9, (RecordingService:LoadPlaybackAsync(Dir, nil, Enum.ExperienceStateRecordingLoadMode.NewReplay, p9.sourceType)))
				
				if ExperienceStateReplayPreloadAssets then
					PreloadAssets()
				end
				setLoading(p9, false)
				Callback()
			end)
			
			if not Success then
				local Text = "Failed to load local RWS capture because " .. tostring(Result)
				reportCaptureLoadFailure(p9, Text, p10)
			end
		end)
	end
end

function Module.loadForCapture(p9, p10, Callback2, Callback: (any) -> (), Callback1, p11)
	-- upvalues: FFlagExperienceStateReplaySourceClockPlaybackModule (copy), Module (copy), ExperienceStateReplayPreloadAssets (copy)
	local ResolveResult = require(script.Parent.ResolveReplaySource).resolve(p10)
	
	if ResolveResult.kind == "rws" then
		if FFlagExperienceStateReplaySourceClockPlaybackModule then
			Module.loadRwsForCapture(p9, ResolveResult.dir, function()
				-- upvalues: Callback1 (copy), Callback2 (copy)
				Callback1()
				Callback2()
			end, Callback)
		else
			Callback("RWS capture source requires source-clock playback")
		end
	elseif ResolveResult.kind == "file" then
		Module.loadFileForCapture(p9, ResolveResult.dir, function()
			-- upvalues: Callback1 (copy), Callback2 (copy)
			Callback1()
			Callback2()
		end, Callback, ResolveResult.sliceCount)
	else
		Module.loadGUID(p9, ResolveResult.guid, function()
			-- upvalues: ExperienceStateReplayPreloadAssets (upval), Module (upval), Callback2 (copy)
			if ExperienceStateReplayPreloadAssets then
				Module.preloadAssets()
			end
			Callback2()
		end, Callback, function()
			-- upvalues: Callback1 (copy)
			Callback1()
		end, p11)
	end
end

function Module.experienceCallback(p9)
	-- upvalues: TeleportService (copy), Module (copy)
	local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
	
	if LocalPlayerTeleportData then
		if LocalPlayerTeleportData.directGuid then
			Module.loadGUID(p9, LocalPlayerTeleportData.directGuid)
			
			return
		end
		debugPrint("No direct GUID found in teleport data, falling back to loading slices")
		Module.loadSlices(p9)
	end
end

function Module.loadSlices(p9)
	-- upvalues: FFlagExperienceStateReplayRecordedViewportEventModule (copy), TeleportService (copy), ExperienceStateRecordingService (copy), Module (copy), resetReplayState (copy), setLoading (copy)
	setLoading(p9, true)
	resetReplayState(p9)
	local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
	p9.recordingsToPlayback = { "/path/to/default/file" }
	p9.sourceType = Enum.ExperienceStateRecordingLoadSourceType.File
	
	if LocalPlayerTeleportData then
		p9.recordingsToPlayback = LocalPlayerTeleportData.captureURLs
		
		if LocalPlayerTeleportData.startTime then
			p9.minOverallEpoch = LocalPlayerTeleportData.startTime.UnixTimestampMillis
		end
		if LocalPlayerTeleportData.endTime then
			p9.maxOverallEpoch = LocalPlayerTeleportData.endTime.UnixTimestampMillis
		end
		p9.sourceType = Enum.ExperienceStateRecordingLoadSourceType:FromValue(LocalPlayerTeleportData.sourceType)
		p9.placeURL = LocalPlayerTeleportData.placeURL
	end
	for i, Value in p9.recordingsToPlayback do
		debugPrint("Recording " .. tostring(i) .. " " .. Value)
	end
	task.spawn(function()
		-- upvalues: ExperienceStateRecordingService (upval), p9 (copy), Module (upval), setLoading (upval)
		local Success, Result = pcall(function()
			-- upvalues: ExperienceStateRecordingService (upval), p9 (upval), Module (upval), setLoading (upval)
			Module.SetLoadedState(p9, (ExperienceStateRecordingService:LoadPlaybackAsync(p9.recordingsToPlayback[1], p9.placeURL, Enum.ExperienceStateRecordingLoadMode.NewReplay, p9.sourceType)))
			p9.nextSliceToLoad = 2
			setLoading(p9, false)
			p9.ControlButtons(p9.PlayButton)
			task.spawn(Module.loadSlicesAfterFirst, p9)
		end)
		
		if not Success then
			p9.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
			warn("Failed to load initial slice because " .. tostring(Result))
		end
	end)
end

function Module.loadSlicesAfterFirst(p10, Callback2, Callback: (any) -> (), Callback1, p11)
	-- upvalues: ExperienceStateRecordingService (copy), Module (copy), setLoading (copy)
	local RecordingService = if p11 and p11.recordingService then p11.recordingService else ExperienceStateRecordingService
	local Wait = if p11 and p11.wait then p11.wait else task.wait
	local SetLoadedState = if p11 and p11.setLoadedState then p11.setLoadedState else Module.SetLoadedState
	local Success, Result = pcall(function()
		-- upvalues: Wait (copy), Callback2 (copy), p10 (copy), RecordingService (copy), SetLoadedState (copy), Callback1 (copy), setLoading (upval)
		local Count = 0
		while true do
			Wait(1)
			if Callback2 ~= nil and #p10.recordingsToPlayback < p10.nextSliceToLoad then
				break
			elseif p10.noncontiguousSliceToLoad == nil then
				if p10.nextSliceToLoad <= #p10.recordingsToPlayback and Count >= 4 then
					local RecordingsToPlaybackEntry = p10.recordingsToPlayback[p10.nextSliceToLoad]
					debugPrint("loading contiguous " .. tostring(p10.nextSliceToLoad) .. " url " .. RecordingsToPlaybackEntry)
					SetLoadedState(p10, (RecordingService:LoadPlaybackAsync(RecordingsToPlaybackEntry, nil, Enum.ExperienceStateRecordingLoadMode.ContiguousSlice, p10.sourceType)))
					p10.nextSliceToLoad += 1
					
					if Callback1 ~= nil then
						Callback1()
					end
					Count = 0
				else
					Count += 1
				end
				continue
			else
				local RecordingsToPlaybackEntry = p10.recordingsToPlayback[p10.noncontiguousSliceToLoad]
				debugPrint("loading noncontiguous " .. tostring(p10.noncontiguousSliceToLoad) .. " url " .. RecordingsToPlaybackEntry)
				SetLoadedState(p10, (RecordingService:LoadPlaybackAsync(RecordingsToPlaybackEntry, nil, Enum.ExperienceStateRecordingLoadMode.NoncontiguousSlice, p10.sourceType)))
				RecordingService:SetPlaybackPercentage((p10.playbackSecondToFetch - p10.replayToLoadedStartSeconds) / p10.loadedLengthSeconds)
				setLoading(p10, false)
				Count = 0
				p10.nextSliceToLoad = p10.noncontiguousSliceToLoad + 1
				p10.noncontiguousSliceToLoad = nil
			end
		end
		Callback2()
	end)
	
	if not Success then
		local Text = "Failed to load later slice because " .. tostring(Result)
		p10.LoadingLabel.Text = "Failed To Load Later Slice, See Logs"
		
		if Callback == nil then
			warn(Text)
		else
			p10.LoadingOverlay.Visible = false
			p10.state.Loading = false
			warn(Text)
			
			if Callback ~= nil then
				Callback(Text)
			end
		end
	end
end

function Module.loadNoncontiguousSlice(p12, p13)
	if p12.noncontiguousSliceToLoad ~= nil then
		warn("skipping non-contiguous slice load as still waiting for last jump")
	end
	p12.LoadingOverlay.Visible = true
	p12.state.Loading = true
	local ScaledOverallLengthSeconds = p13 * p12.overallLengthSeconds
	local Floored = math.floor(ScaledOverallLengthSeconds / 60)
	p12.noncontiguousSliceToLoad = math.min(Floored + 1, #p12.recordingsToPlayback)
	p12.playbackSecondToFetch = ScaledOverallLengthSeconds
	debugPrint("percentOverallLength " .. tostring(p13) .. " playbackSecondToFetch " .. tostring(ScaledOverallLengthSeconds) .. " playbackMinuteToFetch " .. tostring(Floored) .. " nextSliceToLoad " .. tostring(p12.nextSliceToLoad))
end

return Module