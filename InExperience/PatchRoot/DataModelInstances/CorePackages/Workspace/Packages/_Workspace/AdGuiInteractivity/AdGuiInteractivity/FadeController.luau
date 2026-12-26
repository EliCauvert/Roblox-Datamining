-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local RunService = game:GetService("RunService")
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.lastInputTimeSec = -1
	Meta.subscriptions = {}
	Meta.lastProgress = -1
	
	return Meta
end

function Module:getCurrentProgress(): number
	local Elapsed = os.clock() - self.lastInputTimeSec
	
	return if Elapsed < self.dwellTimeSec then 1 elseif Elapsed < self.dwellTimeSec + self.fadeDurationSec then 1 - (Elapsed - self.dwellTimeSec) / self.fadeDurationSec else 0
end

function Module:inProgress(): boolean
	return self:getCurrentProgress() > 0
end

function Module:isFading(): boolean
	local Elapsed = os.clock() - self.lastInputTimeSec
	
	return self.dwellTimeSec <= Elapsed and Elapsed < self.dwellTimeSec + self.fadeDurationSec
end

function Module:updateLastInputTime()
	self.lastInputTimeSec = os.clock()
end

function Module:skipToFade()
	if not self:isFading() then
		self.lastInputTimeSec = os.clock() - self.dwellTimeSec
	end
end

function Module:zeroOut()
	self.lastInputTimeSec = -1
end

function Module:subscribe(p1)
	-- upvalues: RunService (copy)
	table.insert(self.subscriptions, p1)
	
	if not self.heartbeatConnection then
		self.heartbeatConnection = RunService.RenderStepped:Connect(function()
			-- upvalues: self (copy)
			local CurrentProgress = self:getCurrentProgress()
			
			if CurrentProgress ~= self.lastProgress then
				self.lastProgress = CurrentProgress
				
				for _, Subscription in ipairs(self.subscriptions) do
					Subscription(CurrentProgress)
				end
			end
		end)
	end
end

function Module:unsubscribe(p2)
	for i, Subscription in ipairs(self.subscriptions) do
		if Subscription == p2 then
			table.remove(self.subscriptions, i)
			break
		end
	end
	if #self.subscriptions == 0 and self.heartbeatConnection then
		self.heartbeatConnection:Disconnect()
		self.heartbeatConnection = nil
	end
end

Module.fadeDurationSec = 1
Module.dwellTimeSec = 1

return Module