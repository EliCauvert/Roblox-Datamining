-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local UseLeaderboardStoreFunction = PlayerListModule.Hooks.useLeaderboardStore
local TitleBarViewModule = require(script.Parent.Parent.Parent.Components.PresentationCommon.TitleBarView)

return ReactModule.memo(function(p1)
	-- upvalues: UseLeaderboardStoreFunction (copy), ReactModule (copy), TitleBarViewModule (copy)
	return ReactModule.createElement(TitleBarViewModule, {
		gameStats = UseLeaderboardStoreFunction().getGameStatsList(),
		size = p1.size,
		entrySizeX = p1.entrySizeX,
		layoutOrder = p1.layoutOrder,
		contentsVisible = p1.contentsVisible,
		isSmallTouchDevice = p1.isSmallTouchDevice,
		showDivider = p1.showDivider,
		showBackground = p1.showBackground,
		backgroundTransparency = p1.backgroundTransparency,
		useCustomTextColor = p1.useCustomTextColor,
		customTextColor = p1.customTextColor,
		headerPaddingLeft = p1.headerPaddingLeft
	})
end)