-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("CoreScriptsPlayerFeedback").CaptureTypes)

return function(Capture): string
	return if Capture.CaptureTime == nil then if Capture.LocalId == nil then tostring(Capture) else tostring(Capture.LocalId) else `{Capture.LocalId}_{Capture.CaptureTime.UnixTimestampMillis}`
end