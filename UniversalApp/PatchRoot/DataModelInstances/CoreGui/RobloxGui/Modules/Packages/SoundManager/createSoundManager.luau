local Parent = script:FindFirstAncestor("SoundManager").Parent
local SoundInstanceModule = require(script.Parent.soundInstance)
local SoundManagerErrorsModule = require(script.Parent.Generated.SoundManagerErrors)
local HeartbeatFunction = require(Parent.EngineSignals.engineMembers).heartbeat
local SoundManager = require(Parent.Host.createLogger)("SoundManager")

local function _(p1, p2, p3)
	return if p1 == nil then if p2 == nil then p3 else p2 else p1
end

return function(p1)
	-- upvalues: SoundInstanceModule (copy), HeartbeatFunction (copy), SoundManager (copy), SoundManagerErrorsModule (copy)
	local NewSoundInstance = SoundInstanceModule.create()
	local GetResults = {}
	local Connections = {}
	
	local function _(Key)
		-- upvalues: Connections (copy)
		local Connection = Connections[Key]
		
		if Connection ~= nil then
			Connection:Disconnect()
			Connections[Key] = nil
		end
	end
	
	local function fadeVolume(Key, Sound: Sound, FadeInTime: number, Volume, p2)
		-- upvalues: Connections (copy), HeartbeatFunction (upval)
		local Connection = Connections[Key]
		
		if Connection ~= nil then
			Connection:Disconnect()
			Connections[Key] = nil
		end
		local IsVolumeBelow = Sound.Volume < Volume
		local VolumeRatio = if FadeInTime > 0 then (Volume - Sound.Volume) / FadeInTime else nil
		
		local function step(p3)
			-- upvalues: VolumeRatio (copy), Sound (copy), Volume (copy), IsVolumeBelow (copy), Key (copy), Connections (upval), p2 (copy)
			local Volume1 = if VolumeRatio == nil then Volume else Sound.Volume + VolumeRatio * p3
			
			if if IsVolumeBelow then Volume <= Volume1 else Volume1 <= Volume then
				Sound.Volume = Volume
				local Connection = Connections[Key]
				
				if Connection ~= nil then
					Connection:Disconnect()
					Connections[Key] = nil
				end
				if p2 then
					Sound:Stop()
					
					return
				end
			else
				Sound.Volume = Volume1
			end
		end
		
		if VolumeRatio ~= nil then
			Connections[Key] = HeartbeatFunction():Connect(step)
			
			return
		end
		local Volume1 = if VolumeRatio == nil then Volume else Sound.Volume + VolumeRatio * 0
		
		if if IsVolumeBelow then Volume <= Volume1 else Volume >= Volume1 then
			Sound.Volume = Volume
			local Connection1 = Connections[Key]
			
			if Connection1 ~= nil then
				Connection1:Disconnect()
				Connections[Key] = nil
			end
			if p2 then
				Sound:Stop()
				
				return
			end
		else
			Sound.Volume = Volume1
		end
	end
	
	local function rejectNegative(Name, FadeInTime: number): boolean
		-- upvalues: SoundManager (upval), SoundManagerErrorsModule (upval)
		if FadeInTime == nil or FadeInTime >= 0 then
			return false
		else
			local Message: string = `{Name} cannot have a negative fade time`
			SoundManager.warning(Message, { name = Name })
			SoundManagerErrorsModule.report("negativeFadeTime", Message, nil)
			
			return true
		end
	end
	
	return table.freeze({
		playSound = function(Key, p2)
			-- upvalues: p1 (copy), SoundManager (upval), SoundManagerErrorsModule (upval), rejectNegative (copy), NewSoundInstance (copy), GetResults (copy), Connections (copy), fadeVolume (copy)
			local v1 = p1[Key]
			
			if v1 == nil then
				local Message: string = `{Key} does not exist in library of Sounds`
				SoundManager.warning(Message, { name = Key })
				SoundManagerErrorsModule.report("unknownSound", Message, nil)
				
				return
			end
			local P14 = p2 or {}
			local Playback = v1.playback or {}
			local FadeInTime = if P14.FadeInTime == nil then Playback.FadeInTime else P14.FadeInTime
			
			if rejectNegative(Key, FadeInTime) then return end
			local GetResult = NewSoundInstance.get(Key, v1.soundId)
			GetResults[Key] = GetResult
			local Connection = Connections[Key]
			
			if Connection ~= nil then
				Connection:Disconnect()
				Connections[Key] = nil
			end
			local Looped = P14.Looped
			local Looped1 = Playback.Looped
			GetResult.Looped = if Looped == nil then Looped1 ~= nil and Looped1 else Looped
			local PlaybackSpeed = P14.PlaybackSpeed
			local PlaybackSpeed1 = Playback.PlaybackSpeed
			GetResult.PlaybackSpeed = if PlaybackSpeed == nil then if PlaybackSpeed1 == nil then 1 else PlaybackSpeed1 else PlaybackSpeed
			local Volume = P14.Volume
			local Volume1 = Playback.Volume
			local Volume2 = if Volume == nil then if Volume1 == nil then 1 else Volume1 else Volume
			GetResult.Volume = Volume2
			
			if FadeInTime ~= nil then
				GetResult.Volume = 0
				fadeVolume(Key, GetResult, FadeInTime, Volume2, false)
			end
			GetResult:Play()
		end,
		stopSound = function(Name)
			-- upvalues: p1 (copy), SoundManager (upval), SoundManagerErrorsModule (upval), GetResults (copy), rejectNegative (copy), fadeVolume (copy), Connections (copy)
			local v1 = p1[Name]
			
			if v1 == nil then
				local Message: string = `{Name} does not exist in library of Sounds`
				SoundManager.warning(Message, { name = Name })
				SoundManagerErrorsModule.report("unknownSound", Message, nil)
				
				return
			end
			local GetResult = GetResults[Name]
			
			if GetResult == nil then
				local Message: string = `{Name} has not been played`
				SoundManager.warning(Message, { name = Name })
				SoundManagerErrorsModule.report("soundNotPlayed", Message, nil)
				
				return
			end
			local FadeOutTime = if v1.playback == nil then nil else v1.playback.FadeOutTime
			
			if rejectNegative(Name, FadeOutTime) then return end
			if FadeOutTime ~= nil then
				fadeVolume(Name, GetResult, FadeOutTime, 0, true)
				
				return
			end
			local Connection = Connections[Name]
			
			if Connection ~= nil then
				Connection:Disconnect()
				Connections[Name] = nil
			end
			GetResult:Stop()
		end,
		destroy = function()
			-- upvalues: Connections (copy), GetResults (copy), NewSoundInstance (copy)
			for connection in Connections do
				local Connection = Connections[connection]
				
				if Connection ~= nil then
					Connection:Disconnect()
					Connections[connection] = nil
				end
			end
			table.clear(GetResults)
			NewSoundInstance.destroy()
		end
	})
end