-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local _ = require(MomentsCommon.Media.MediaTypes)
local _ = require(MomentsCommon.Media.mediaNodeRegistry)

local function toAssetUri(Text: string): string --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	return if typeof(Text) == "string" and string.find(Text, "://") ~= nil then Text else `rbxassetid://{Text}`
end

return {
	kind = "music",
	create = function(p1, p2)
		-- upvalues: toAssetUri (copy)
		local Parent = p1.parent
		assert(Parent ~= nil, "createMusicNode: spec.parent (the item media folder) is required")
		local AssetId: string = p1.assetId
		local Content1 = Content.fromUri(toAssetUri(AssetId))
		local StartTime = p1.startTime or 0
		local TrimmedLen = p1.trimmedLen
		local Data = {
			startTime = StartTime,
			endTime = if TrimmedLen == nil then nil else StartTime + TrimmedLen
		}
		local Volume = p1.volume or 1
		local AudioPlayer = Instance.new("AudioPlayer")
		AudioPlayer.Name = `Music_{p1.id}`
		AudioPlayer.AudioContent = Content1
		AudioPlayer.PlaybackSpeed = 0
		AudioPlayer.TimePosition = StartTime
		AudioPlayer.Parent = Parent
		local Flag = false
		
		return {
			kind = "music",
			usesDecoder = false,
			id = p1.id,
			assets = function()
				-- upvalues: Content1 (copy)
				return { Content1 }
			end,
			download = function()
				-- upvalues: Flag (ref), p2 (copy), Content1 (copy)
				if not Flag then
					p2.contentProvider:PreloadAsync({ Content1.Uri })
				end
			end,
			getAudioSource = function()
				-- upvalues: AudioPlayer (copy)
				return AudioPlayer
			end,
			audioStem = { stemId = p1.id, defaultVolume = Volume },
			play = function()
				-- upvalues: Flag (ref), AudioPlayer (copy)
				if Flag then return end
				AudioPlayer.PlaybackSpeed = 1
				
				if not AudioPlayer.IsPlaying then
					AudioPlayer:Play()
				end
			end,
			pause = function()
				-- upvalues: Flag (ref), AudioPlayer (copy)
				if not Flag then
					AudioPlayer.PlaybackSpeed = 0
				end
			end,
			seek = function(p3)
				-- upvalues: Flag (ref), StartTime (copy), AudioPlayer (copy)
				if Flag then return end
				local NewStartTime = StartTime + p3
				local TimeLength: number = AudioPlayer.TimeLength
				
				if TimeLength > 0 then
					NewStartTime = math.clamp(NewStartTime, 0, TimeLength)
				end
				AudioPlayer.TimePosition = NewStartTime
			end,
			realignToRegionStart = function()
				-- upvalues: Flag (ref), AudioPlayer (copy), StartTime (copy)
				if not Flag then
					AudioPlayer.TimePosition = StartTime
				end
			end,
			getRegion = function()
				-- upvalues: Data (copy)
				return Data
			end,
			dispose = function()
				-- upvalues: Flag (ref), AudioPlayer (copy)
				if not Flag then
					Flag = true
					AudioPlayer:Destroy()
				end
			end
		}
	end
}