-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TimeToInteractiveTracker = require(script:FindFirstAncestor("GameJoinCard").Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local EventName = {
	MobileCardMounted = "MobileGameJoinCardOpened_Mounted",
	MobileBannerMounted = "MobileGameJoinCardOpened_BannerLoaded",
	PeopleListMounted = "PeopleListContextualMenuOpen_Mounted"
}
local Surface = {
	MobileGameJoinCard = "mobile_game_join_card",
	PeopleListContextualMenu = "people_list_contextual_menu"
}
local ScaledCurrentTime = nil

return {
	EventName = EventName,
	Surface = Surface,
	trackMobileCardClickStart = function()
		-- upvalues: ScaledCurrentTime (ref), TimeToInteractiveTracker (copy), EventName (copy), Surface (copy)
		ScaledCurrentTime = tick() * 1000
		TimeToInteractiveTracker.trackStart(EventName.MobileCardMounted, true)
		TimeToInteractiveTracker.updateMetadata(EventName.MobileCardMounted, {
			category = "social_game_join_card",
			page = Surface.MobileGameJoinCard
		})
		TimeToInteractiveTracker.trackStart(EventName.MobileBannerMounted, true)
		TimeToInteractiveTracker.updateMetadata(EventName.MobileBannerMounted, {
			category = "social_game_join_card",
			page = Surface.MobileGameJoinCard
		})
	end,
	consumeMobileCardClickStartMs = function()
		-- upvalues: ScaledCurrentTime (ref)
		local ScaledCurrentTime1 = ScaledCurrentTime
		ScaledCurrentTime = nil
		
		return ScaledCurrentTime1
	end,
	trackCardMounted = function()
		-- upvalues: TimeToInteractiveTracker (copy), EventName (copy)
		TimeToInteractiveTracker.trackEnd(EventName.MobileCardMounted)
	end,
	trackBannerLoaded = function()
		-- upvalues: TimeToInteractiveTracker (copy), EventName (copy)
		TimeToInteractiveTracker.trackEnd(EventName.MobileBannerMounted)
	end,
	trackPeopleListClickStart = function()
		-- upvalues: TimeToInteractiveTracker (copy), EventName (copy), Surface (copy)
		TimeToInteractiveTracker.trackStart(EventName.PeopleListMounted, true)
		TimeToInteractiveTracker.updateMetadata(EventName.PeopleListMounted, {
			category = "social_game_join_card",
			page = Surface.PeopleListContextualMenu
		})
	end,
	trackPeopleListMounted = function()
		-- upvalues: TimeToInteractiveTracker (copy), EventName (copy)
		TimeToInteractiveTracker.trackEnd(EventName.PeopleListMounted)
	end
}