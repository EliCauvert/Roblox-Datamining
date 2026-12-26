-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.EventType)

return {
	Name = "SoundFeedbackEvent",
	StartEvent = function()
		local Sound = Instance.new("Sound")
		Sound.Parent = game.Workspace
		Sound.SoundId = "rbxassetid://10066947742"
		Sound.Volume = 1
		Sound:Play()
	end
}