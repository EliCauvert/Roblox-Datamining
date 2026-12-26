-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.FocusNavigation)
local HandleInputModule = require(script.Parent.handleInput)

return function(DurationSeconds, OnComplete, OnStep)
	-- upvalues: HandleInputModule (copy)
	return HandleInputModule({
		hold = {
			durationSeconds = DurationSeconds,
			onComplete = OnComplete,
			onStep = OnStep
		}
	})
end