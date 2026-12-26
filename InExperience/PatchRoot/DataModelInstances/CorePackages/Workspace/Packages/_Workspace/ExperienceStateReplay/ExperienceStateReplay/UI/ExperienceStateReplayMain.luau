-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Module = {}
local DmctPlaybackClientAppEngineFeature = game:GetEngineFeature("DmctPlaybackClientApp")
local FFlagDmctVideoCapturePlaybackClientEnabledModule = require(script.Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagAnonymizeExperienceStatePlaybackModule = require(script.Parent.Parent.Flags.FFlagAnonymizeExperienceStatePlayback)
local FFlagDmctVideoCapturePlaybackClientEnabledModule1 = DmctPlaybackClientAppEngineFeature and FFlagDmctVideoCapturePlaybackClientEnabledModule

if not game:GetEngineFeature("RecordingServicePlaybackApiLua") then
	return Module
end
if not DmctPlaybackClientAppEngineFeature and game.PlaceId ~= 123012592984338 then
	return Module
end
local FailureReason = nil

if FFlagDmctVideoCapturePlaybackClientEnabledModule1 and FFlagAnonymizeExperienceStatePlaybackModule then
	local PlaybackAnonymizerModule = require(script.Parent.PlaybackAnonymizer)
	local Success, Result = pcall(PlaybackAnonymizerModule.start)
	
	if not Success then
		warn("[VIDEOCAPTURE] failed reason=playback anonymizer failed to start: " .. tostring(Result))
		
		return Module
	end
	FailureReason = PlaybackAnonymizerModule.failureReason
end
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Parent = script.Parent
Module.state = require(Parent.PlaybackState).new(false, false, false)
Module.screenGui = Instance.new("ScreenGui")
Module.screenGui.Parent = RobloxGui
require(Parent.CreateControlBar).createControlBar(Module)
require(Parent.CreateLoadingOverlay).createLoadingOverlay(Module)
require(Parent.CreateButtonsTime).createButtonsTime(Module)
require(Parent.CreateScrubber).createScrubber(Module)
require(Parent.CreateHelpText).createHelpText(Module)
require(Parent.ControlButtonsTime).setupControl(Module)
require(Parent.ControlVisibility).setupControl(Module)
local LoadSlicesModule = require(Parent.LoadSlices)

if not DmctPlaybackClientAppEngineFeature then
	LoadSlicesModule.experienceCallback(Module)
end
require(Parent.ControlScrubber).setupControl(Module)
require(Parent.ListenPlaybackStatusUpdated).setupListener(Module)
require(Parent.CreateSpectatorCamera).createSpectatorCamera(Module)

if FFlagDmctVideoCapturePlaybackClientEnabledModule1 then
	local GetFStringPlaybackGuidModule = require(Parent.Parent.Flags.GetFStringPlaybackGuid)
	require(Parent.VideoCapturePlaybackController).start(Module, GetFStringPlaybackGuidModule(), { anonymizationFailure = FailureReason })
	
	return Module
end
if DmctPlaybackClientAppEngineFeature then
	require(Parent.ReplaySelector).create(Module, function(p1)
		-- upvalues: LoadSlicesModule (copy), Module (copy)
		LoadSlicesModule.loadGUID(Module, p1)
	end)
end
return Module