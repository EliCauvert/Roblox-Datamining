-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local SecondsToTimeStrModule = require(script.Parent.SecondsToTimeStr)

return {
	setupListener = function(p1)
		-- upvalues: ExperienceStateRecordingService (copy), SecondsToTimeStrModule (copy)
		ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(function(XScale, _)
			-- upvalues: p1 (copy), SecondsToTimeStrModule (upval)
			p1.ScrubberPlayProgress.Size = UDim2.new(XScale, 0, 1, 0)
			
			if p1.loadedLengthSeconds and p1.replayToLoadedStartSeconds then
				p1.CurrentTimeLabel.Text = SecondsToTimeStrModule.convertSecondsToTimeStr(XScale * p1.loadedLengthSeconds + p1.replayToLoadedStartSeconds)
			end
		end)
	end
}