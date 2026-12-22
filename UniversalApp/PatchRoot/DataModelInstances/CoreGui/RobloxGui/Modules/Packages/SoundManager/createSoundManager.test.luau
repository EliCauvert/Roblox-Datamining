local SoundManager = script:FindFirstAncestor("SoundManager")
local Parent = SoundManager.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)

local function _(p1)
	-- upvalues: v1 (copy)
	v1.heartbeat:Fire(p1)
	task.wait()
end

local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local List = {}
JestGlobalsModule.afterEach(function()
	-- upvalues: List (copy)
	table.clear(List)
end)
local FnResult = Jest.fn()
Jest.mock(SoundManager.soundInstance, function()
	-- upvalues: List (copy), Jest (copy), FnResult (copy)
	return {
		create = function()
			-- upvalues: List (upval), Jest (upval), FnResult (upval)
			return {
				get = function(Name, SoundId)
					-- upvalues: List (upval), Jest (upval)
					for _, value in List do
						if value.name == Name then
							return value.sound
						end
					end
					local Sound = {
						Volume = 0,
						Looped = true,
						PlaybackSpeed = 0,
						Play = Jest.fn(),
						Stop = Jest.fn()
					}
					table.insert(List, { name = Name, soundId = SoundId, sound = Sound })
					
					return Sound
				end,
				destroy = FnResult
			}
		end
	}
end)
local CreateSoundManagerModule = require(SoundManager.createSoundManager)
ItFunction("plays the app's library sound with its playback, warns on an unknown name, destroys its Sounds", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), ExpectFunction (copy), List (copy), FnResult (copy)
	local CallbackResult = Callback()
	local SoundManagerModule = CreateSoundManagerModule({
		Click = { soundId = "test-sound-1", playback = { Volume = 0.12 } }
	})
	SoundManagerModule.playSound("Click", { PlaybackSpeed = 2 })
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1].soundId).toBe("test-sound-1")
	local Sound = List[1].sound
	ExpectFunction(Sound.Volume).toBe(0.12)
	ExpectFunction(Sound.Looped).toBe(false)
	ExpectFunction(Sound.PlaybackSpeed).toBe(2)
	ExpectFunction(Sound.Play).toHaveBeenCalledTimes(1)
	SoundManagerModule.playSound("Missing")
	ExpectFunction(#List).toBe(1)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	SoundManagerModule.destroy()
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
end)
ItFunction("fades in from 0 to the playback volume, then disconnects", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), ExpectFunction (copy), v1 (copy)
	Callback()
	local SoundManagerModule = CreateSoundManagerModule({ Music = { soundId = "m", playback = { Volume = 0.5 } } })
	SoundManagerModule.playSound("Music", { FadeInTime = 2 })
	local Sound = List[#List].sound
	ExpectFunction(Sound.Volume).toBe(0)
	ExpectFunction(Sound.Play).toHaveBeenCalledTimes(1)
	v1.heartbeat:Fire(1)
	task.wait()
	ExpectFunction(Sound.Volume).toBeCloseTo(0.25)
	v1.heartbeat:Fire(5)
	task.wait()
	ExpectFunction(Sound.Volume).toBe(0.5)
	v1.heartbeat:Fire(1)
	task.wait()
	ExpectFunction(Sound.Volume).toBe(0.5)
	SoundManagerModule.destroy()
end)
ItFunction("stopSound fades to 0 over the entry's FadeOutTime, then stops; without one it stops at once", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), v1 (copy), ExpectFunction (copy)
	Callback()
	local SoundManagerModule = CreateSoundManagerModule({
		Music = {
			soundId = "m",
			playback = { Volume = 1, FadeOutTime = 2 }
		},
		Click = { soundId = "c" }
	})
	SoundManagerModule.playSound("Music")
	local Sound = List[#List].sound
	SoundManagerModule.stopSound("Music")
	v1.heartbeat:Fire(1)
	task.wait()
	ExpectFunction(Sound.Volume).toBeCloseTo(0.5)
	ExpectFunction(Sound.Stop).toHaveBeenCalledTimes(0)
	v1.heartbeat:Fire(1.5)
	task.wait()
	ExpectFunction(Sound.Volume).toBe(0)
	ExpectFunction(Sound.Stop).toHaveBeenCalledTimes(1)
	SoundManagerModule.playSound("Click")
	local Sound1 = List[#List].sound
	SoundManagerModule.stopSound("Click")
	ExpectFunction(Sound1.Stop).toHaveBeenCalledTimes(1)
	SoundManagerModule.destroy()
end)
ItFunction("a new fade replaces the sound's running fade; destroy disconnects the rest", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), v1 (copy), ExpectFunction (copy)
	Callback()
	local SoundManagerModule = CreateSoundManagerModule({ Music = { soundId = "m", playback = { Volume = 1 } } })
	SoundManagerModule.playSound("Music", { FadeInTime = 4 })
	local Sound = List[#List].sound
	v1.heartbeat:Fire(1)
	task.wait()
	SoundManagerModule.playSound("Music", { FadeInTime = 1 })
	ExpectFunction(Sound.Volume).toBe(0)
	v1.heartbeat:Fire(0.5)
	task.wait()
	ExpectFunction(Sound.Volume).toBeCloseTo(0.5)
	SoundManagerModule.destroy()
	v1.heartbeat:Fire(10)
	task.wait()
	ExpectFunction(Sound.Volume).toBeCloseTo(0.5)
end)
ItFunction("warns and plays nothing for a negative fade time; stopSound warns for a sound never played", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local SoundManagerModule = CreateSoundManagerModule({
		Music = { soundId = "m", playback = { FadeOutTime = -1 } }
	})
	local CountList = #List
	SoundManagerModule.playSound("Music", { FadeInTime = -2 })
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	ExpectFunction(#List).toBe(CountList)
	SoundManagerModule.stopSound("Music")
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	SoundManagerModule.stopSound("Nope")
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	SoundManagerModule.destroy()
end)
ItFunction("replaying a sound mid fade-out keeps it playing; stopping mid fade-in stops it with no ramp left", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), v1 (copy), ExpectFunction (copy)
	Callback()
	local SoundManagerModule = CreateSoundManagerModule({
		Music = {
			soundId = "m",
			playback = { Volume = 1, FadeOutTime = 2 }
		},
		Click = { soundId = "c", playback = { Volume = 1 } }
	})
	SoundManagerModule.playSound("Music")
	local Sound = List[#List].sound
	SoundManagerModule.stopSound("Music")
	v1.heartbeat:Fire(1)
	task.wait()
	SoundManagerModule.playSound("Music")
	ExpectFunction(Sound.Volume).toBe(1)
	v1.heartbeat:Fire(5)
	task.wait()
	ExpectFunction(Sound.Volume).toBe(1)
	ExpectFunction(Sound.Stop).toHaveBeenCalledTimes(0)
	SoundManagerModule.playSound("Click", { FadeInTime = 4 })
	local Sound1 = List[#List].sound
	v1.heartbeat:Fire(1)
	task.wait()
	SoundManagerModule.stopSound("Click")
	ExpectFunction(Sound1.Stop).toHaveBeenCalledTimes(1)
	local Volume = Sound1.Volume
	v1.heartbeat:Fire(5)
	task.wait()
	ExpectFunction(Sound1.Volume).toBe(Volume)
	SoundManagerModule.destroy()
end)
ItFunction("only a fade started by stopSound stops the sound: a fade-in to volume 0 keeps it playing", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), v1 (copy), ExpectFunction (copy)
	Callback()
	local SoundManagerModule = CreateSoundManagerModule({ Music = { soundId = "m", playback = { Volume = 0 } } })
	SoundManagerModule.playSound("Music", { FadeInTime = 2 })
	local Sound = List[#List].sound
	v1.heartbeat:Fire(1)
	task.wait()
	v1.heartbeat:Fire(1)
	task.wait()
	ExpectFunction(Sound.Stop).toHaveBeenCalledTimes(0)
	SoundManagerModule.destroy()
end)
ItFunction("lands a zero-second fade at once; a negative FadeOutTime on stop warns and leaves the sound playing", function()
	-- upvalues: Callback (copy), CreateSoundManagerModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local SoundManagerModule = CreateSoundManagerModule({
		Music = {
			soundId = "m",
			playback = { Volume = 0.5, FadeOutTime = 0 }
		},
		Bad = { soundId = "b", playback = { FadeOutTime = -1 } }
	})
	SoundManagerModule.playSound("Music", { FadeInTime = 0 })
	local Sound = List[#List].sound
	ExpectFunction(Sound.Volume).toBe(0.5)
	SoundManagerModule.stopSound("Music")
	ExpectFunction(Sound.Volume).toBe(0)
	ExpectFunction(Sound.Stop).toHaveBeenCalledTimes(1)
	SoundManagerModule.playSound("Bad")
	local Sound1 = List[#List].sound
	SoundManagerModule.stopSound("Bad")
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	ExpectFunction(Sound1.Stop).toHaveBeenCalledTimes(0)
	SoundManagerModule.destroy()
end)