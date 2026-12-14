local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local FFlagAXEnableInventorySearch = require(Parent.AvatarExperienceFlags).FFlagAXEnableInventorySearch
local FFlagAXInventorySearchTTI = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchTTI
local EditorInventoryTTIMilestoneManager = require(Parent.AvatarExperienceTTIPerformance).EditorInventoryTTIMilestoneManager
local _ = require(script.Parent.Parent.Stores.createCategoryInventoryStore)
local CreateInventorySearchStoreModule = require(script.Parent.Parent.Stores.createInventorySearchStore)
local CreateSortAndFiltersStoreModule = require(script.Parent.Parent.Stores.createSortAndFiltersStore)
local _ = require(script.Parent.Parent.Stores.createThumbnailLatencyStore)

return function()
	-- upvalues: EditorInventoryTTIMilestoneManager (copy), CreateSortAndFiltersStoreModule (copy), FFlagAXEnableInventorySearch (copy), CreateInventorySearchStoreModule (copy), FFlagAXInventorySearchTTI (copy)
	local v1 = nil
	
	local function startNewSearches()
		-- upvalues: v1 (ref)
		local SearchInventoryStores = v1.searchInventoryStores
		
		if not SearchInventoryStores then return end
		for _, searchInventoryStore in SearchInventoryStores do
			searchInventoryStore.startNewSearch()
		end
	end
	
	local function startNewSearchesAndDropSearchTTISession(p1)
		-- upvalues: v1 (ref), EditorInventoryTTIMilestoneManager (upval)
		local SearchInventoryStores = v1.searchInventoryStores
		
		if SearchInventoryStores then
			for _, searchInventoryStore in SearchInventoryStores do
				searchInventoryStore.startNewSearch()
			end
		end
		if p1 == "" then
			EditorInventoryTTIMilestoneManager.dropInventorySearchSession()
		end
	end
	
	v1 = {
		categoryInventoryStores = {},
		sortAndFiltersStore = CreateSortAndFiltersStoreModule(),
		thumbnailLatencyStores = {},
		inventorySearchStore = if FFlagAXEnableInventorySearch then CreateInventorySearchStoreModule(if FFlagAXInventorySearchTTI then startNewSearchesAndDropSearchTTISession else startNewSearches) else nil,
		searchInventoryStores = if FFlagAXEnableInventorySearch then {} else nil
	}
	
	return v1
end