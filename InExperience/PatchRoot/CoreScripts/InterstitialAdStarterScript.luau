-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreScriptsInitializerModule = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
require(CorePackages.Packages.UIBlox).init(CoreScriptsInitializerModule.UIBloxInGameConfig)
local InterstitialAdPlayerModule = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)
local Ad, UserId, Finished, VisibilityChanged, Experience, ScreenOrientationRequested = ...
InterstitialAdPlayerModule.mount(InterstitialAdPlayerModule.createEngineHost({
	ad = Ad,
	userId = UserId,
	experience = Experience,
	finished = Finished,
	visibilityChanged = VisibilityChanged,
	screenOrientationRequested = ScreenOrientationRequested
}))