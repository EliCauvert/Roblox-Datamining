-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

game:DefineFastFlag("SocialNetworksInEditProfileIXPSetupEnabled_v6", false)
game:DefineFastFlag("SocialNetworksInEditProfileIXPEnabled", false)
local SocialNetworksEditProfileIXPLayer = game:DefineFastString("SocialNetworksEditProfileIXPLayer", "Social.EditProfilePage")
local UseUserExperimentFunction = require(script:FindFirstAncestor("EditProfile").Parent.RoactAppExperiment).useUserExperiment
local Variants = {
	Control = "control",
	VisibilityLast = "visibilityLast",
	VisibilityFirst = "visibilityFirst"
}

local function GetFFlagSocialNetworksInEditProfileIXPEnabled()
	return game:GetFastFlag("SocialNetworksInEditProfileIXPEnabled")
end

local function getExperimentVariant(p1)
	-- upvalues: SocialNetworksEditProfileIXPLayer (copy), Variants (copy)
	return if game:GetFastFlag("SocialNetworksInEditProfileIXPEnabled") then ((p1 or {})[SocialNetworksEditProfileIXPLayer] or {}).editSocialNetworks or Variants.Control else nil
end

return {
	GetFFlagSocialNetworksInEditProfileIXPSetupEnabled = function()
		return game:GetFastFlag("SocialNetworksInEditProfileIXPSetupEnabled_v6")
	end,
	getExperimentVariant = getExperimentVariant,
	useGetExperimentVariant = function(p1)
		-- upvalues: UseUserExperimentFunction (copy), SocialNetworksEditProfileIXPLayer (copy), getExperimentVariant (copy)
		return UseUserExperimentFunction({ SocialNetworksEditProfileIXPLayer }, getExperimentVariant, p1.isExposureEnabled)
	end,
	Variants = Variants
}