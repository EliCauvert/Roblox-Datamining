-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CaptureService = game:GetService("CaptureService")
local PromptDismissedModule = require(script.Parent.Parent.Actions.PromptDismissed)

return function(PromptId, Results)
	-- upvalues: PromptDismissedModule (copy), CaptureService (copy)
	return function(p1)
		-- upvalues: PromptDismissedModule (upval), PromptId (copy), CaptureService (upval), Results (copy)
		p1:dispatch(PromptDismissedModule(PromptId))
		CaptureService:OnSavePromptFinished(PromptId, Results)
	end
end