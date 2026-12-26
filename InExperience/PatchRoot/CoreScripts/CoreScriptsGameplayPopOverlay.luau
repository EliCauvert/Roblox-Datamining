-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local PopLatencyOverlayModule = require(CorePackages.Workspace.Packages.PopLatencyOverlay)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local GameplayPopOverlay = Instance.new("Folder")
GameplayPopOverlay.Name = "GameplayPopOverlay"
GameplayPopOverlay.Parent = game:GetService("CoreGui")
ReactRobloxModule.createRoot(GameplayPopOverlay):render(ReactModule.createElement(if SharedFlagsModule.FFlagEnableGameplayPopLatencyOverlay then PopLatencyOverlayModule.gameplay else PopLatencyOverlayModule.gameplayAdminOnly, { experienceService = game:GetService("ExperienceService") }))