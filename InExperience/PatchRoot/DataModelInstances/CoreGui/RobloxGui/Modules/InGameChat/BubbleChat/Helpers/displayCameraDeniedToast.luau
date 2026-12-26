-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PromiseModule = require(game:GetService("CorePackages").Packages.Promise)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local TrackerMenuModule = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptTypeModule = require(RobloxGui.Modules.Tracker.TrackerPromptType)

return function()
	-- upvalues: TrackerMenuModule (copy), TrackerPromptTypeModule (copy), PromiseModule (copy)
	TrackerMenuModule:showPrompt(TrackerPromptTypeModule.None)
	PromiseModule.delay(1 / 60):andThen(function()
		-- upvalues: TrackerMenuModule (upval), TrackerPromptTypeModule (upval)
		TrackerMenuModule:showPrompt(TrackerPromptTypeModule.VideoNoPermission)
	end)
end