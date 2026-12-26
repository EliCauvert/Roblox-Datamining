-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local GetFFlagSoundTelemetryOsClockModule = require(game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagSoundTelemetryOsClock)
local Module = {}
Module.__index = Module

function Module.new(AggregatedData)
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	T.aggregatedData = AggregatedData
	T.sounds = {}
	
	return T
end

function Module:addSound(p1, p2)
	-- upvalues: GetFFlagSoundTelemetryOsClockModule (copy)
	local Sound = self.sounds[p1]
	
	if Sound == nil then
		if GetFFlagSoundTelemetryOsClockModule() then
			self.sounds[p1] = {
				count = 0,
				maxLoopCount = 1,
				starttime = os.clock(),
				instances = {}
			}
		else
			self.sounds[p1] = {
				count = 0,
				maxLoopCount = 1,
				starttime = os.time(),
				instances = {}
			}
		end
		Sound = self.sounds[p1]
	end
	if Sound.instances[p2] == nil then
		Sound.instances[p2] = 1
		Sound.count += 1
	end
end

function Module:removeSound(p1, p2)
	-- upvalues: GetFFlagSoundTelemetryOsClockModule (copy)
	local Sound = self.sounds[p1]
	
	if Sound == nil then return end
	if Sound.instances[p2] then
		Sound.instances[p2] = nil
		Sound.count -= 1
	end
	if Sound.count == 0 then
		if GetFFlagSoundTelemetryOsClockModule() then
			self.aggregatedData:addPlay(p1, math.round(os.clock() - Sound.starttime), Sound.maxLoopCount)
		else
			self.aggregatedData:addPlay(p1, os.time() - Sound.starttime, Sound.maxLoopCount)
		end
		self.sounds[p1] = nil
	end
end

function Module:loopSound(p1, Key)
	local Sound = self.sounds[p1]
	
	if Sound ~= nil and Sound.instances[Key] ~= nil then
		local Instances = Sound.instances
		Instances[Key] += 1
		Sound.maxLoopCount = math.max(Sound.maxLoopCount, Sound.instances[Key])
	end
end

return Module