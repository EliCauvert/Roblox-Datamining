-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui"):WaitForChild("Modules")
local CorePackages = game:GetService("CorePackages")
local PlaceId = game.PlaceId
local Selected: number = select("#", ...)

if PlaceId <= 0 and Selected > 0 then
	PlaceId = select(1, ...)
end
local FFlagLoadingScreenSharedUniverseId = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLoadingScreenSharedUniverseId
local IsSelected = if require(CorePackages.Workspace.Packages.ProgressLoading.FFlagGameJoinRatingDisplayController) then Selected >= 2 and select(2, ...) == true else nil
local Selected1 = if FFlagLoadingScreenSharedUniverseId and Selected >= 3 then select(3, ...) else nil
local Selected2 = if type(Selected1) == "number" and Selected1 > 0 then Selected1 else nil

if game:DefineFastFlag("EnableExperienceGenericChallengeRenderingOnLoadingScript", false) then
	coroutine.wrap(function()
		-- upvalues: CorePackages (copy)
		require(CorePackages.Workspace.Packages.GenericChallenges).Middleware.InitExperienceChallengeInterceptor()
	end)()
end
if require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils).isViewer() then
	require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.CoreScriptsInitializer).UIBloxInGameConfig)
	require(CorePackages.Workspace.Packages.BuildExperience.mountTeamCreateViewer)(PlaceId)
else
	coroutine.wrap(require(CorePackages.Workspace.Packages.ExperienceLoadingScript).loadingScript)(PlaceId, 72, Selected2, IsSelected)
end