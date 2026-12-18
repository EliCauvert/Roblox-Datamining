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
local FFlagLuaAppEnableSduiHomePage = require(Parent1.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPYMKCarouselStableSelectorsModule = require(Parent.Flags.FFlagPYMKCarouselStableSelectors)
local FFlagPymkCarouselExtendProps = require(Parent1.SharedFlags).FFlagPymkCarouselExtendProps
local Frozen = table.freeze({})
local GetResult = require(Parent1.DataHydration).Friends.FriendsStore.get()

local function _(p1)
	-- upvalues: GetResult (copy)
	local FriendshipStatus = GetResult.GetFriendshipStatus(p1, { skipFetch = true })
	
	return if FriendshipStatus then FriendshipStatus.data(false) else nil
end

return function(Callback)
	-- upvalues: React (copy), FFlagLuaAppEnableSduiHomePage (copy), UseSelectorFunction (copy), GetDeepValueFunction (copy), ConstantsModule (copy), FFlagPYMKCarouselStableSelectorsModule (copy), Frozen (copy), GetFFlagPYMKAddFriendsEntryFunction (copy), EventNamesModule (copy), RecommendationContextType (copy), GetFriendStatusModule (copy), GetResult (copy), FFlagPymkCarouselExtendProps (copy), Llama (copy)
	local UseRefResult = React.useRef({})
	local UseSelectorResult = if FFlagLuaAppEnableSduiHomePage then nil else UseSelectorFunction(function(p1)
		-- upvalues: GetDeepValueFunction (upval), ConstantsModule (upval)
		return GetDeepValueFunction(p1, string.format("%s.Friends.recommendations.hasIncomingFriendRequest", ConstantsModule.RODUX_KEY))
	end) or (if FFlagPYMKCarouselStableSelectorsModule then Frozen else {})
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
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
		-- upvalues: UseRefResult (copy), GetFFlagPYMKAddFriendsEntryFunction (upval), Callback (copy), EventNamesModule (upval), RecommendationContextType (upval), GetFriendStatusModule (upval), GetResult (upval), FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), UseSelectorResult (ref), UseSelectorResult1 (copy), Llama (upval)
		return {
			{
				viewabilityConfig = {
					itemVisiblePercentThreshold = 50,
					waitForInteraction = false
				},
				onViewableItemsChanged = function(p1)
					-- upvalues: UseRefResult (upval), GetFFlagPYMKAddFriendsEntryFunction (upval), Callback (upval), EventNamesModule (upval), RecommendationContextType (upval), GetFriendStatusModule (upval), GetResult (upval), FFlagPymkCarouselExtendProps (upval), FFlagLuaAppEnableSduiHomePage (upval), UseSelectorResult (upval), UseSelectorResult1 (upval), Llama (upval)
					for _, value in pairs(p1.changed) do
						local Item = value.item
						local Current = UseRefResult.current or {}
						
						if if GetFFlagPYMKAddFriendsEntryFunction() then not Current[Item.id] and (not Item.isTooltip and not Item.isButtonTile) else not Current[Item.id] then
							local FriendshipStatus = GetResult.GetFriendshipStatus(Item.id, { skipFetch = true })
							Callback(EventNamesModule.UserSeen, {
								userId = Item.id,
								contactId = if Item.recommendationContextType == RecommendationContextType.Contacts then Item.id else nil,
								friendStatus = GetFriendStatusModule(if FriendshipStatus then FriendshipStatus.data(false) else nil, if FFlagPymkCarouselExtendProps then if FFlagLuaAppEnableSduiHomePage or Item.hasIncomingFriendRequest ~= nil then Item.hasIncomingFriendRequest else UseSelectorResult[Item.id] elseif FFlagLuaAppEnableSduiHomePage then Item.hasIncomingFriendRequest else UseSelectorResult[Item.id]),
								recommendationContextType = Item.recommendationContextType,
								recommendationRank = Item.recommendationRank,
								absolutePosition = Item.absolutePosition,
								presence = (UseSelectorResult1[Item.id] or {}).userPresenceType
							})
							UseRefResult.current = Llama.Dictionary.join(UseRefResult.current, { [Item.id] = true })
						end
					end
				end
			}
		}
	end, if FFlagPYMKCarouselStableSelectorsModule then { UseSelectorResult1, UseSelectorResult, Callback } else { UseSelectorResult1 })
end