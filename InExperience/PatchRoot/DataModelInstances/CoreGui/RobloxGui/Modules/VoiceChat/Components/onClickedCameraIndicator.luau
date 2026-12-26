-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local NewResult = require(Modules.SelfView.Analytics).new()
local PublicApiModule = require(Modules.SelfView.publicApi)
local ToggleSelfViewSignalModule = require(Modules.SelfView.toggleSelfViewSignal)

return function()
	-- upvalues: FaceAnimatorService (copy), NewResult (copy), PublicApiModule (copy), ToggleSelfViewSignalModule (copy)
	if FaceAnimatorService and FaceAnimatorService:IsStarted() then
		FaceAnimatorService.VideoAnimationEnabled = not FaceAnimatorService.VideoAnimationEnabled
		NewResult:setLastCtx("bubbleChatToggle")
		local SelfViewIsOpenAndVisible = PublicApiModule.getSelfViewIsOpenAndVisible()
		
		if FaceAnimatorService.VideoAnimationEnabled and not SelfViewIsOpenAndVisible then
			ToggleSelfViewSignalModule:fire()
		end
	end
end