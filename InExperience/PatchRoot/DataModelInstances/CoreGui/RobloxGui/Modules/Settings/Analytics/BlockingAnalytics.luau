-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local Module = {}
Module.__index = Module
local LocalPlayer = nil
LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
function Module.new(p1, p2)
	-- upvalues: LocalPlayer (ref), RbxAnalyticsService (copy), Module (copy)
	local p3 = p1 or LocalPlayer.UserId
	assert(p3, "BlockingAnalytics must be passed the ID of the local user")
	local Data = {
		_eventStreamImpl = p2 and p2.EventStream or RbxAnalyticsService,
		localUserId = p3
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:action(EventContext, EventName, p1)
	-- upvalues: CryoModule (copy)
	local JoinResult = CryoModule.Dictionary.join(p1 or {}, { blockerUserId = self.localUserId })
	self._eventStreamImpl:SendEventDeferred("AccountSettingsApi", EventContext, EventName, JoinResult)
end

return Module