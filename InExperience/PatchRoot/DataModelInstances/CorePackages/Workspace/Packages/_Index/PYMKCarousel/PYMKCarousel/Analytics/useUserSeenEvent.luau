-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ConstantsModule = require(Parent.Common.Constants)
local DependenciesModule = require(Parent.dependencies)
local Llama = DependenciesModule.llama
local React = DependenciesModule.React
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local GetDeepValueFunction = DependenciesModule.SocialLibraries.Dictionary.getDeepValue
local EventNamesModule = require(script.Parent.EventNames)
local GetFriendStatusModule = require(script.Parent.getFriendStatus)
local RecommendationContextType = DependenciesModule.RoduxFriends.Enums.RecommendationContextType
local GetFFlagPYMKAddFriendsEntryFunction = DependenciesModule.getFFlagPYMKAddFriendsEntry
local FFlagMigrateFriendshipStatusesPYMKModule = require(Parent.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FFlagLuaAppEnableSduiHomePage = require(Parent1.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectorsModule = require(Parent.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = require(Parent1.SharedFlags).FFlagPymkCarouselExtendProps
local Frozen = table.freeze({})
local GetResult = if FFlagMigrateFriendshipStatusesPYMKModule then require(Parent1.DataHydration).Friends.FriendsStore.get() else nil

local function getHydratedFriendshipStatus(Id) --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetResult (copy)
	local FriendshipStatus = GetResult.GetFriendshipStatus(Id, { skipFetch = true })
	
	return if FriendshipStatus then FriendshipStatus.data(false) else nil
end

return function(Callback)
	-- upvalues: React (copy), FFlagMigrateFriendshipStatusesPYMKModule (copy), UseSelectorFunction (copy), GetDeepValueFunction (copy), ConstantsModule (copy), FFlagPYMKCarouselStableSelectorsModule (copy), Frozen (copy), FFlagLuaAppEnableSduiHomePage (copy), GetFFlagPYMKAddFriendsEntryFunction (copy), EventNamesModule (copy), RecommendationContextType (copy), GetFriendStatusModule (copy), GetResult (copy), FFlagPymkCarouselExtendProps (copy), Llama (copy), getHydratedFriendshipStatus (copy)
	local UseRefResult = React.useRef({})
	local UseSelectorResult = if FFlagMigrateFriendshipStatusesPYMKModule then nil else UseSelectorFunction(function(p1)
		-- upvalues: GetDeepValueFunction (upval), ConstantsModule (upval), FFlagPYMKCarouselStableSelectorsModule (upval), Frozen (upval)
		local DeepValue = GetDeepValueFunction(p1, string.format("%s.Friends.friendshipStatus", ConstantsModule.RODUX_KEY))
		
		if not DeepValue then
			if FFlagPYMKCarouselStableSelectorsModule then
				return Frozen
			end
			DeepValue = {}
		end
		return DeepValue
	end)
	local UseSelectorResult1 = if FFlagLuaAppEnableSduiHomePage then nil else UseSelectorFunction(function(p1)
		-- upvalues: GetDeepValueFunction (upval), ConstantsModule (upval)
		return GetDeepValueFunction(p1, string.format("%s.Friends.recommendations.hasIncomingFriendRequest", ConstantsModule.RODUX_KEY))
	end) or (if FFlagPYMKCarouselStableSelectorsModule then Frozen else {})
	local UseSelectorResult2 = UseSelectorFunction(function(p1)
		-- upvalues: GetDeepValueFunction (upval), FFlagPYMKCarouselStableSelectorsModule (upval), Frozen (upval)
		local PYMKCarouselPresenceByUserId = GetDeepValueFunction(p1, "PYMKCarousel.Presence.byUserId")
		
		if not PYMKCarouselPresenceByUserId then
			if FFlagPYMKCarouselStableSelectorsModule then
				return Frozen
			end
			PYMKCarouselPresenceByUserId = {}
		end
		return PYMKCarouselPresenceByUserId
	end)
	
	return React.useMemo(function()
		-- upvalues: UseRefResult (copy), GetFFlagPYMKAddFriendsEntryFunction (upval), Callback (copy), EventNamesModule (upval), RecommendationContextType (upval), GetFriendStatusModule (upval), FFlagMigrateFriendshipStatusesPYMKModule (upval), GetResult (upval), UseSelectorResult (ref), FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), UseSelectorResult1 (ref), UseSelectorResult2 (copy), Llama (upval), getHydratedFriendshipStatus (upval)
		return {
			{
				viewabilityConfig = {
					itemVisiblePercentThreshold = 50,
					waitForInteraction = false
				},
				onViewableItemsChanged = function(p1)
					-- upvalues: UseRefResult (upval), GetFFlagPYMKAddFriendsEntryFunction (upval), Callback (upval), EventNamesModule (upval), RecommendationContextType (upval), GetFriendStatusModule (upval), FFlagMigrateFriendshipStatusesPYMKModule (upval), GetResult (upval), UseSelectorResult (upval), FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), UseSelectorResult1 (upval), UseSelectorResult2 (upval), Llama (upval), getHydratedFriendshipStatus (upval)
					for _, Value in pairs(p1.changed) do
						local Item = Value.item
						local Current = UseRefResult.current or {}
						
						if if GetFFlagPYMKAddFriendsEntryFunction() then not Current[Item.id] and (not Item.isTooltip and not Item.isButtonTile) else not Current[Item.id] then
							local UserSeen = EventNamesModule.UserSeen
							local Data = {
								userId = Item.id,
								contactId = if Item.recommendationContextType == RecommendationContextType.Contacts then Item.id else nil
							}
							local HydratedFriendshipStatus = nil
							
							if FFlagMigrateFriendshipStatusesPYMKModule then
								HydratedFriendshipStatus = getHydratedFriendshipStatus(Item.id)
							else
								HydratedFriendshipStatus = UseSelectorResult[Item.id]
							end
							Data.friendStatus = GetFriendStatusModule(HydratedFriendshipStatus, if FFlagPymkCarouselExtendProps then if FFlagLuaAppEnableSduiHomePage or Item.hasIncomingFriendRequest ~= nil then Item.hasIncomingFriendRequest else UseSelectorResult1[Item.id] elseif FFlagLuaAppEnableSduiHomePage then Item.hasIncomingFriendRequest else UseSelectorResult1[Item.id])
							Data.recommendationContextType = Item.recommendationContextType
							Data.recommendationRank = Item.recommendationRank
							Data.absolutePosition = Item.absolutePosition
							Data.presence = (UseSelectorResult2[Item.id] or {}).userPresenceType
							Callback(UserSeen, Data)
							UseRefResult.current = Llama.Dictionary.join(UseRefResult.current, { [Item.id] = true })
						end
					end
				end
			}
		}
	end, if FFlagPYMKCarouselStableSelectorsModule then {
		UseSelectorResult2,
		UseSelectorResult,
		UseSelectorResult1,
		Callback
	} else { UseSelectorResult2 })
end