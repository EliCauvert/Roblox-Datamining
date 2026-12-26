-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydrationModule = require(Parent.DataHydration)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local FoundationModule = require(Parent.Foundation)
local Game1 = DataHydrationModule.Game
local SignalsModule = require(Parent.Signals)
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GameFavoriteFunction = DiscoveryAnalyticsModule.Events.gameFavorite
local GetSduiPageEntrySnackbarStoreFunction = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore

return function(p1, _, p2, _)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), Game1 (copy), Players (copy), GameFavoriteFunction (copy), FFlagLuaAppAddUniverseIdToEngagementEvents (copy), SignalsModule (copy), GetSduiPageEntrySnackbarStoreFunction (copy), FoundationModule (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing action params",
			name = SduiActionType.ToggleExperienceFavorite
		}, p2.appPage)
		
		return
	end
	local UniverseId = ActionParams.universeId
	
	if UniverseId == nil or typeof(UniverseId) ~= "string" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing universeId",
			name = SduiActionType.ToggleExperienceFavorite
		}, p2.appPage)
	else
		local PlaceId = ActionParams.placeId
		local Ctx = ActionParams.ctx or ""
		local FavoritesStore = Game1.getFavoritesStore(false)
		local DataResult = FavoritesStore.getAndFetchFavorite(UniverseId).data(false)
		local Inverted = not (DataResult ~= nil and DataResult.isFavorited)
		GameFavoriteFunction({
			uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
			ctx = Ctx,
			placeId = tostring(PlaceId),
			state = if Inverted then "on" else "off",
			targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then UniverseId else nil
		}, Ctx)
		local UpdateFavoriteResult = FavoritesStore.updateFavorite(UniverseId, Inverted)
		local T = {}
		T.dispose = SignalsModule.createEffect(function(p3)
			-- upvalues: UpdateFavoriteResult (copy), p2 (copy), GetSduiPageEntrySnackbarStoreFunction (upval), FoundationModule (upval), T (copy)
			local UpdateFavoriteResultResult = UpdateFavoriteResult(p3)
			
			if UpdateFavoriteResultResult == nil then return end
			if UpdateFavoriteResultResult.type == "error" then
				local ConfigKey = p2.configKey
				
				if ConfigKey then
					GetSduiPageEntrySnackbarStoreFunction().show(ConfigKey, {
						title = p2.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong"),
						icon = FoundationModule.Enums.IconName.TriangleExclamation
					})
				end
			end
			local DisposeFunction: () -> () = T.dispose
			
			if DisposeFunction then
				DisposeFunction()
				T.dispose = nil
			end
		end)
	end
end