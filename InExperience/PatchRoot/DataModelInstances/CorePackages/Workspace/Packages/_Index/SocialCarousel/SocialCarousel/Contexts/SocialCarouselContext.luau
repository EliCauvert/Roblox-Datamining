-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local ReactModule = require(SocialCarousel.Parent.React)
local _ = require(SocialCarousel.Analytics.AnalyticsTypes)

return ReactModule.createContext({
	hideCarouselHeader = false,
	openGameJoinCardUserId = nil,
	setOpenGameJoinCardUserId = nil,
	openBuildCardUserId = nil,
	setOpenBuildCardUserId = nil,
	unifiedLogging = nil,
	sortAnalyticsData = nil,
	friendRequestCount = 0,
	friendCount = 0,
	recommendationCount = 0,
	selectionOrderBase = nil,
	source = nil,
	navigateToQRCodePage = nil,
	isLoading = false,
	eventIngest = function() end,
	appAnalytics = function() end,
	tiles = {},
	onSuccessfulRender = function() end
})