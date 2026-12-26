-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SduiFriendRecommendationsStoresByConfigKeyModule = require(script.Parent.SduiFriendRecommendationsStoresByConfigKey)
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps

return {
	RecommendationType = require(script.Parent.SduiRecommendationType),
	createStore = if FFlagPymkCarouselExtendProps then nil else require(script.Parent.createSduiFriendRecommendationsStore),
	getStore = if FFlagPymkCarouselExtendProps then SduiFriendRecommendationsStoresByConfigKeyModule.get else require(script.Parent.getSduiFriendRecommendationsStore),
	disposeStore = if FFlagPymkCarouselExtendProps then SduiFriendRecommendationsStoresByConfigKeyModule.dispose else nil,
	mapFromProto = require(script.Parent.mapSduiFriendRecommendationsFromProto)
}