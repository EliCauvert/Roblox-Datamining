-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local T = {}

local function createListener(Id, Callback)
	return { id = Id, callback = Callback }
end

return {
	addEventListener = function(_, Key, Id, Callback)
		-- upvalues: T (copy)
		if T[Key] == nil then
			T[Key] = {}
		end
		table.insert(T[Key], { id = Id, callback = Callback })
	end,
	removeEventListener = function(_, p1, Id)
		-- upvalues: T (copy)
		if T[p1] == nil then return end
		for i, Value in ipairs(T[p1]) do
			if Value ~= nil and Value.id == Id then
				table.remove(T[p1], i)
			end
		end
	end,
	removeCallbackFromEvent = function(_, p2, Id, Callback)
		-- upvalues: T (copy)
		if T[p2] == nil then return end
		for i, Listener in ipairs(T[p2]) do
			if Listener ~= nil and Listener.id == Id and Listener.callback == Callback then
				table.remove(T[p2], i)
				break
			end
		end
	end,
	dispatchEvent = function(_, p3, ...)
		-- upvalues: T (copy)
		if T[p3] == nil then return end
		for _, Value in ipairs(T[p3]) do
			Value.callback(...)
		end
	end,
	Notifications = {
		AuthenticationSuccess = "rbxNotificationAuthenticationSuccess",
		GameJoin = "rbxNotificationGameJoin",
		OpenGames = "rbxNotificationOpenGames",
		OpenGameDetail = "rbxNotificationOpenGameDetail",
		OpenGameGenre = "rbxNotificationOpenGameGenre",
		OpenBadgeScreen = "rbxNotificationOpenBadgeScreen",
		OpenSettingsScreen = "rbxNotificationOpenSettingsScreen",
		OpenSearchScreen = "rbxNotificationOpenSearchScreen",
		OpenStoreScreen = "rbxNotificationOpenStoreScreen",
		OpenAvatarEditorScreen = "rbxNotificationOpenAvatarEditorScreen",
		OpenAccountSettingsScreen = "rbxNotificationOpenAccountSettingsScreen",
		NavigateToEquippedAvatar = "rbxNotificationNavigateToEquippedAvatar",
		NavigateToRobuxScreen = "rbxNotificationNavigateToRobuxScreen",
		RobuxCatalogPurchaseInitiated = "rbxRobuxCatalogPurchaseInitiated",
		DonnedDifferentPackage = "rbxDonnedDifferentPackage",
		VotedOnPlace = "rbxVotedOnPlace",
		AvatarEquipBegin = "rbxAvatarEquipBegin",
		DonnedDifferentOutfit = "rbxDonnedDifferentOutfit",
		AvatarEquipSuccess = "rbxAvatarEquipSuccess",
		AvatarPurchaseBegin = "rbxAvatarPurchaseBegin",
		AvatarPurchaseSuccess = "rbxAvatarPurchaseSuccess",
		FavoriteToggle = "rbxFavoriteToggle",
		PlayedGamesChanged = "rbxPlayedGamesChanged",
		UnlockedUGC = "rbxNotificationUnlockedUGC",
		SetGamesHints = "rbxNotificationSetGamesHints",
		CharacterEquipped = "CharacterEquipped",
		CharacterUpdated = "CharacterUpdated",
		HardwareBundleGranted = "HardwareBundleGranted"
	}
}