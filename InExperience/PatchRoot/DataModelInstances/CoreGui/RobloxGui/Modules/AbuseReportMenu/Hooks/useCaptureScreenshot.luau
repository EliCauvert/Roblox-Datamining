-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local _ = require(script:FindFirstAncestor("AbuseReportMenu").Components.Types)
local TnSAvatarIdentificationModule = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local TnSAdIdentificationModule = require(CorePackages.Workspace.Packages.TnSAdIdentification)
local ScreenshotManager = require(CorePackages.Workspace.Packages.TnSScreenshot).ScreenshotManager
local AvatarIdentification = TnSAvatarIdentificationModule.AvatarIdentification
local AdIdentification = TnSAdIdentificationModule.AdIdentification

return function(p1, p2, Callback)
	-- upvalues: ReactModule (copy), ScreenshotManager (copy), AvatarIdentification (copy), AdIdentification (copy)
	return ReactModule.useCallback(function()
		-- upvalues: ScreenshotManager (upval), p2 (copy), p1 (copy), AvatarIdentification (upval), AdIdentification (upval), Callback (copy)
		ScreenshotManager:TakeScreenshotWithCallback(p2, p1)
		local VisibleAvatars, VisibleAvatars2 = AvatarIdentification.getVisibleAvatars()
		local VisibleAds, VisibleAds2 = AdIdentification.getVisibleAds()
		Callback({
			identifiedAvatars = VisibleAvatars,
			identifiedAds = VisibleAds,
			avatarIDStats = VisibleAvatars2,
			adIDStats = VisibleAds2
		})
	end, { p2, p1, Callback })
end