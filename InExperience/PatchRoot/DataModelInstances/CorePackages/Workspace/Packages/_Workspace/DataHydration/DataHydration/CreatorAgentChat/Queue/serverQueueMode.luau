local Parent = script:FindFirstAncestor("DataHydration").Parent
local _ = require(Parent.Signals)
local SignalsUtilsModule = require(Parent.SignalsUtils)
local FFlagBuildExperiencePromptQueueModule = require(script.Parent.Parent.FFlagBuildExperiencePromptQueue)
local _ = require(script.Parent.Parent.types)
local Callback = nil
local Callback1: ((any) -> ())? = nil

local function _()
	-- upvalues: Callback (ref), Callback1 (ref), SignalsUtilsModule (copy)
	if Callback == nil or Callback1 == nil then
		Callback, Callback1 = SignalsUtilsModule.createSessionScopedSignal(function()
			return nil
		end)
	end
	return Callback, Callback1
end

local ServerQueueModeModule = {
	SUPPORTED_VERSION = 1,
	SUPPORTED_DISPATCH = "server",
	getUnavailableReason = function(p1)
		-- upvalues: Callback (ref), Callback1 (ref), SignalsUtilsModule (copy)
		if Callback == nil or Callback1 == nil then
			Callback, Callback1 = SignalsUtilsModule.createSessionScopedSignal(function()
				return nil
			end)
		end
		return Callback(p1)
	end
}

function ServerQueueModeModule.markUnavailable(p1)
	-- upvalues: ServerQueueModeModule (copy), Callback (ref), Callback1 (ref), SignalsUtilsModule (copy)
	if ServerQueueModeModule.getUnavailableReason(false) == nil then
		if Callback == nil or Callback1 == nil then
			Callback, Callback1 = SignalsUtilsModule.createSessionScopedSignal(function()
				return nil
			end)
		end
		Callback1(p1)
	end
end

function ServerQueueModeModule.reset()
	-- upvalues: Callback (ref), Callback1 (ref), SignalsUtilsModule (copy)
	if Callback == nil or Callback1 == nil then
		Callback, Callback1 = SignalsUtilsModule.createSessionScopedSignal(function()
			return nil
		end)
	end
	Callback1(nil)
end

function ServerQueueModeModule.isActive(p1, p2): boolean
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy), ServerQueueModeModule (copy)
	return FFlagBuildExperiencePromptQueueModule and (p1 ~= nil and (p1.v == 1 and p1.dispatch == "server" and ServerQueueModeModule.getUnavailableReason(p2) == nil))
end

return ServerQueueModeModule