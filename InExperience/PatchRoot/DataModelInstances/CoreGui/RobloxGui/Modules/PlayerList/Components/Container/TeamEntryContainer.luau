-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(CorePackages.Packages.React)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local GameTranslatorModule = require(CoreGui:WaitForChild("RobloxGui").Modules.GameTranslator)
local UseLeaderboardStoreFunction = PlayerListModule.Hooks.useLeaderboardStore
local TeamEntryViewModule = require(script.Parent.Parent.Parent.Components.PresentationCommon.TeamEntryView)

return ReactModule.memo(function(p1)
	-- upvalues: UseLeaderboardStoreFunction (copy), SignalsReactModule (copy), GameTranslatorModule (copy), CoreGui (copy), ReactModule (copy), TeamEntryViewModule (copy)
	return ReactModule.createElement(TeamEntryViewModule, {
		teamName = SignalsReactModule.useSignalBinding(function(p2)
			-- upvalues: GameTranslatorModule (upval), CoreGui (upval), p1 (copy)
			return GameTranslatorModule:TranslateGameText(CoreGui, p1.teamData.name(p2))
		end),
		teamColor = SignalsReactModule.useSignalState(p1.teamData.color),
		gameStats = UseLeaderboardStoreFunction().getGameStatsList(),
		teamStats = p1.teamData.stats,
		size = p1.size,
		entrySizeX = p1.entrySizeX,
		layoutOrder = p1.layoutOrder,
		isSmallTouchDevice = p1.isSmallTouchDevice,
		isDirectionalPreferred = p1.isDirectionalPreferred
	})
end)