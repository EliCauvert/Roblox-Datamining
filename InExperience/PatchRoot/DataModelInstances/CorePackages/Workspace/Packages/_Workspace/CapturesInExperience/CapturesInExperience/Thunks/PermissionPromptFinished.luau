-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CaptureService = game:GetService("CaptureService")
local PromptDismissedModule = require(script.Parent.Parent.Actions.PromptDismissed)

return function(PromptId, WasAccepted)
	-- upvalues: PromptDismissedModule (copy), CaptureService (copy)
	return function(p1)
		-- upvalues: PromptDismissedModule (upval), PromptId (copy), CaptureService (upval), WasAccepted (copy)
		p1:dispatch(PromptDismissedModule(PromptId))
		
		if game:GetEngineFeature("CaptureServiceGalleryPermissionPrompt") then
			CaptureService:OnCapturePermissionsPromptFinished(PromptId, WasAccepted)
		end
	end
end