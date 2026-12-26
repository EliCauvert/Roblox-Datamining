-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("TopicInfosRodux").Parent
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local Config = {
	default = "LuaApp/category/filter_default",
	Featured = "LuaApp/category/filter_featured",
	FriendActivity = "LuaApp/category/filter_friendsplaying",
	MyFavorite = "LuaApp/category/filter_myfavorites",
	MyRecent = "LuaApp/category/filter_continueplaying",
	Popular = "LuaApp/category/filter_popular",
	PopularInCountry = "LuaApp/category/filter_popularnearyou",
	TopGrossing = "LuaApp/category/filter_topearning",
	TopRated = "LuaApp/category/filter_toprated",
	TopRetaining = "LuaApp/category/filter_recommended"
}
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: DiscoveryTypesModule (copy), Module (copy)
	local Data = { dataSource = DiscoveryTypesModule.DataSourceType.Unknown }
	setmetatable(Data, Module)
	
	return Data
end

function Module.mockFromExploreJsonData(SortId, TreatmentType, p1)
	-- upvalues: Module (copy)
	return (Module.fromExploreJsonData({
		sortDisplayName = "",
		gameSetTargetId = 0,
		sortId = SortId,
		gameSetTypeId = p1 or 0,
		topicLayoutData = {},
		treatmentType = TreatmentType
	}))
end

function Module.mockFromOmniApi(TopicId)
	-- upvalues: Module (copy)
	return (Module.fromOmniApi({ topic = "", treatmentType = "", topicId = TopicId }))
end

function Module:fromExploreJsonData()
	-- upvalues: Module (copy), DiscoveryTypesModule (copy), FFlagEnableTopSongsSort (copy), Config (copy)
	local NewModule = Module.new()
	NewModule.dataSource = DiscoveryTypesModule.DataSourceType.ExploreApi
	NewModule.displayName = self.sortDisplayName
	NewModule.name = self.sortId
	NewModule.subtitle = self.subtitle
	NewModule.token = ""
	NewModule.gameSetTargetId = self.gameSetTargetId
	NewModule.gameSetTypeId = tostring(self.gameSetTypeId)
	NewModule.topicLayoutData = self.topicLayoutData
	NewModule.treatmentType = self.treatmentType
	NewModule.appliedFilters = self.appliedFilters
	NewModule.subtitle = self.subtitle
	
	if FFlagEnableTopSongsSort then
		NewModule.contentType = self.contentType
	end
	if NewModule.name ~= nil then
		NewModule.displayIcon = Config[NewModule.name]
	end
	if NewModule.displayIcon == nil then
		NewModule.displayIcon = "LuaApp/category/filter_default"
	end
	NewModule.uniqueKey = NewModule.name
	NewModule.analyticsTypeId = NewModule.gameSetTypeId
	
	return NewModule
end

function Module:fromOmniApi()
	-- upvalues: Module (copy), DiscoveryTypesModule (copy)
	local NewModule = Module.new()
	NewModule.dataSource = DiscoveryTypesModule.DataSourceType.DiscoveryApi
	NewModule.displayName = self.topic
	NewModule.topicId = tostring(self.topicId)
	NewModule.subtitle = self.subtitle
	NewModule.sortSubId = self.sortSubId
	NewModule.analyticsData = self.analyticsData
	NewModule.treatmentType = self.treatmentType
	NewModule.uniqueKey = NewModule.topicId
	NewModule.analyticsTypeId = NewModule.topicId
	
	return NewModule
end

function Module:fromOmniAutocompleteApi()
	-- upvalues: Module (copy), DiscoveryTypesModule (copy)
	local NewModule = Module.new()
	NewModule.dataSource = DiscoveryTypesModule.DataSourceType.OmniAutocompleteApi
	NewModule.displayName = self.sortDisplayName
	NewModule.name = self.sortId
	NewModule.topicLayoutData = self.topicLayoutData or {}
	NewModule.uniqueKey = NewModule.name
	NewModule.analyticsTypeId = NewModule.name
	NewModule.gameSetTypeId = NewModule.name
	
	return NewModule
end

function Module.makeTopSearchTopicKey(SearchUuid, TopicId): string
	return `{SearchUuid}_{TopicId}`
end

function Module:fromTopSearchApi(SearchUuid)
	-- upvalues: Module (copy), DiscoveryTypesModule (copy)
	local NewModule = Module.new()
	NewModule.dataSource = DiscoveryTypesModule.DataSourceType.SearchApi
	NewModule.topicId = tostring(self.topicId)
	NewModule.treatmentType = self.treatmentType
	NewModule.topicLayoutData = self.topicLayoutData or {}
	NewModule.searchUuid = SearchUuid
	NewModule.uniqueKey = Module.makeTopSearchTopicKey(NewModule.searchUuid, NewModule.topicId)
	NewModule.analyticsTypeId = NewModule.uniqueKey
	
	return NewModule
end

function Module.makeSearchTopicKey(p1, p2)
	-- upvalues: Module (copy)
	return Module.makeTopSearchTopicKey(p1, p2)
end

function Module.fromSearchApi(p1, SearchUuid)
	-- upvalues: Module (copy)
	return Module.fromTopSearchApi(p1, SearchUuid)
end

function Module:isOmni(): boolean
	-- upvalues: DiscoveryTypesModule (copy)
	return self.dataSource == DiscoveryTypesModule.DataSourceType.DiscoveryApi
end

function Module:isSponsored(): boolean
	return self.topicId == "400000000" or self.gameSetTypeId == "27"
end

return Module