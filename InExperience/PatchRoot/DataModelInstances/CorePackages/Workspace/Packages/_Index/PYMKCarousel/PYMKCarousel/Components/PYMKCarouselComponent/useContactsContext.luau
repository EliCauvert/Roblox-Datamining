-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local DependenciesModule = require(PYMKCarousel.dependencies)
local Parent = PYMKCarousel.Parent
local ReactModule = require(Parent.React)
local TutilsModule = require(Parent.tutils)
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local RoduxFriends = DependenciesModule.RoduxFriends
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType
local _ = require(PYMKCarousel.Common.DirectRecommendationTypes)
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps

return function(p1, p2)
	-- upvalues: FFlagLuaAppEnableSduiHomePage (copy), FFlagPymkCarouselExtendProps (copy), UseSelectorFunction (copy), RoduxFriends (copy), TutilsModule (copy), ReactModule (copy), RecommendationContextType (copy)
	local p3 = nil
	
	if FFlagLuaAppEnableSduiHomePage then
		p3 = p2 or {}
	elseif FFlagPymkCarouselExtendProps then
		local UseSelectorResult = UseSelectorFunction(function(p4)
			-- upvalues: RoduxFriends (upval)
			return RoduxFriends.Selectors.selectRecommendationsForUserId(p4)((tostring(p4.LocalUserId))) or {}
		end, TutilsModule.shallowEqual)
		p3 = p2 or UseSelectorResult
	else
		p3 = UseSelectorFunction(function(p4)
			-- upvalues: RoduxFriends (upval)
			return RoduxFriends.Selectors.selectRecommendationsForUserId(p4)((tostring(p4.LocalUserId))) or {}
		end, TutilsModule.shallowEqual)
	end
	return (ReactModule.useMemo(function()
		-- upvalues: p1 (copy), RecommendationContextType (upval), p3 (ref)
		local Contacts = {}
		
		for _, Value in p1 do
			if Value.recommendationContextType == RecommendationContextType.Contacts then
				local Id = Value.id
				local Entry = p3[Id]
				
				if Entry then
					Contacts[Id] = {
						isLoading = false,
						name = Entry.entityDisplayName or "",
						avatarThumbnailUrl = Entry.thumbnailEntities and Entry.thumbnailEntities.headshotImageUrl or ""
					}
				end
			end
		end
		return { contacts = Contacts }
	end, { p1, p3 }))
end