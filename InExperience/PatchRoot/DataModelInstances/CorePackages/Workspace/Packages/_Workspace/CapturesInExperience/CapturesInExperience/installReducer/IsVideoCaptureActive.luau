-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local VideoCaptureStartedModule = require(Parent.Actions.VideoCaptureStarted)
local VideoCaptureStoppedModule = require(Parent.Actions.VideoCaptureStopped)
local _ = require(Parent.Enums.CaptureTriggerType)

return RoduxModule.createReducer({ status = false, triggerType = nil }, {
	[VideoCaptureStartedModule.name] = function(_, p1)
		return { status = true, triggerType = p1.triggerType }
	end,
	[VideoCaptureStoppedModule.name] = function(_, p1)
		return { status = false, triggerType = p1.triggerType }
	end
})