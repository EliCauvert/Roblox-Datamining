-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local _ = require(OnPlatformSurveys.Enums.InlineSurveyPreset)
local SurfaceModule = require(OnPlatformSurveys.Enums.Surface)
local Data = {
	NoInviteInContent = {
		hasInvite = false,
		inviteSurface = nil,
		surveySurface = SurfaceModule.InContent
	},
	NoInviteModal = {
		hasInvite = false,
		inviteSurface = nil,
		surveySurface = SurfaceModule.Modal
	},
	ModalInviteToModalSurvey = {
		hasInvite = true,
		inviteSurface = SurfaceModule.Modal,
		surveySurface = SurfaceModule.Modal
	},
	InContentInviteToModalSurvey = {
		hasInvite = true,
		inviteSurface = SurfaceModule.InContent,
		surveySurface = SurfaceModule.Modal
	}
}

return {
	DEFAULT_PRESET = "NoInviteModal",
	getPresentationConfig = function(p1)
		-- upvalues: Data (copy)
		return Data[p1 or "NoInviteModal"] or Data.NoInviteModal
	end
}