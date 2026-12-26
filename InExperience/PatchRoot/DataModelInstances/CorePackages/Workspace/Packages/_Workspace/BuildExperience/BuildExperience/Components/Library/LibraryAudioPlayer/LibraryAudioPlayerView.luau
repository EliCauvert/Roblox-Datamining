-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local LibraryAudioPlayerContentViewModule = require(script.Parent.LibraryAudioPlayerContentView)

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), LibraryAudioPlayerContentViewModule (copy)
	local UseScaledValueResult = FoundationModule.Hooks.useScaledValue(168)
	
	if p1.status == "Failed" then
		return ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium content-default",
			Text = p1.unavailableText
		})
	elseif p1.status == "Ready" then
		return ReactModule.createElement(LibraryAudioPlayerContentViewModule, {
			isCompact = p1.isCompact,
			title = p1.title,
			artist = p1.artist,
			isPlaying = p1.isPlaying,
			elapsed = p1.elapsed,
			progress = p1.progress,
			duration = p1.duration,
			onTogglePlayback = p1.onTogglePlayback,
			onSeek = p1.onSeek,
			onSeekStarted = p1.onSeekStarted,
			onSeekEnded = p1.onSeekEnded,
			scrubWithPointer = p1.scrubWithPointer
		})
	else
		return ReactModule.createElement(FoundationModule.Skeleton, {
			testId = "Library.Preview.SoundLoading",
			Size = UDim2.fromOffset(UseScaledValueResult, UseScaledValueResult),
			radius = FoundationModule.Enums.Radius.Medium
		})
	end
end