-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CoreGui = game:GetService("CoreGui")
local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local TrackerPromptModule = require(CoreGui:WaitForChild("RobloxGui").Modules.Tracker.TrackerPrompt)
local Module = {}
Module.__index = Module

function Module:showPrompt(PromptType)
	-- upvalues: RoactModule (copy), TrackerPromptModule (copy), CoreGui (copy)
	if self.trackerPrompt then
		RoactModule.update(self.trackerPrompt, RoactModule.createElement(TrackerPromptModule, { promptType = PromptType }))
	else
		self.trackerPrompt = RoactModule.mount(RoactModule.createElement(TrackerPromptModule, { promptType = PromptType }), CoreGui, "RobloxTrackerPromptGui")
	end
end

function Module.new()
	-- upvalues: Module (copy)
	local Config = { trackerPrompt = nil }
	setmetatable(Config, Module)
	
	return Config
end

return Module.new()