-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local CryoModule = require(Parent.Cryo)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(GameTile.GameTileOverflowMenu)
local UseGameTileActionsModule = require(GameTile.useGameTileActions)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconButton = FoundationModule.IconButton
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local GameTileOverflowMenuActionFunction = DiscoveryAnalyticsModule.Events.gameTileOverflowMenuAction
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlagsModule.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppGameTileDirectActionTelemetry = SharedFlagsModule.FFlagLuaAppGameTileDirectActionTelemetry

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), CryoModule (copy), FFlagLuaAppGameTileDirectActionTelemetry (copy), GameTileOverflowMenuActionFunction (copy), FFlagLuaAppEnableNxMRoduxApportioning (copy), UseGameTileActionsModule (copy), View (copy), IconButton (copy), IconSize (copy), ButtonVariant (copy)
	local UseTokensResult = UseTokensFunction()
	local JoinResult = CryoModule.Dictionary.join(p1, {
		availableMenuItems = ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			return { [p1.actionId] = true }
		end, { p1.actionId })
	})
	local UseResult = if FFlagLuaAppGameTileDirectActionTelemetry then ReactModule.useCallback(function(AvailableMenuItems)
		-- upvalues: GameTileOverflowMenuActionFunction (upval), p1 (copy), FFlagLuaAppEnableNxMRoduxApportioning (upval)
		GameTileOverflowMenuActionFunction({
			actionType = "GameTileOverflowMenuItemActivated",
			isDirectAction = true,
			universeId = p1.universeId,
			sortId = p1.collectionId or "",
			menuItem = AvailableMenuItems,
			availableMenuItems = AvailableMenuItems,
			contentType = if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentType else nil
		}, p1.appPage)
	end, {
		p1.appPage,
		p1.universeId,
		p1.collectionId,
		if FFlagLuaAppEnableNxMRoduxApportioning then p1.contentType else nil
	}) else nil
	local UseGameTileActionsModuleResultEntry = UseGameTileActionsModule(JoinResult, if FFlagLuaAppGameTileDirectActionTelemetry then UseResult else nil)[1]
	
	if not UseGameTileActionsModuleResultEntry or not p1.isHovered then
		return nil
	end
	local IconOverride = p1.iconOverride or UseGameTileActionsModuleResultEntry.icon
	local Id = UseGameTileActionsModuleResultEntry.id
	local OnActivatedFunction = UseGameTileActionsModuleResultEntry.onActivated
	
	if IconOverride and Id and OnActivatedFunction then
		return ReactModule.createElement(View, {
			tag = "auto-xy radius-circle",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -UseTokensResult.Padding.Medium, 0, UseTokensResult.Padding.Medium),
			backgroundStyle = UseTokensResult.Color.OverMedia.OverMedia_0
		}, {
			IconButton = ReactModule.createElement(IconButton, {
				isCircular = true,
				testId = "game-tile-direct-action",
				icon = IconOverride,
				onActivated = function()
					-- upvalues: OnActivatedFunction (copy), Id (copy)
					OnActivatedFunction(Id)
				end,
				size = IconSize.Small,
				variant = ButtonVariant.Utility
			})
		})
	else
		return nil
	end
end