-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local _ = require(Parent.AvatarExperienceCommon)
local _ = require(Parent.DataHydration)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXM41AllCategoriesToTaxonomy = AvatarExperienceFlagsModule.FFlagAXM41AllCategoriesToTaxonomy
local FFlagAXSduiCatalogSearchShowWidgets = AvatarExperienceFlagsModule.FFlagAXSduiCatalogSearchShowWidgets
local FFlagAXSduiCatalogTaxonomyFromServer = AvatarExperienceFlagsModule.FFlagAXSduiCatalogTaxonomyFromServer
local HttpService = game:GetService("HttpService")
local Config = {
	AllAnimations = "AllAnimation",
	AnimationBundles = "Animation",
	Emotes = "Emotes"
}
local Data = {
	Recommended = {
		Name = "All",
		CategoryFilter = "Recommended",
		ShowWidgets = if FFlagAXSduiCatalogSearchShowWidgets then true else nil,
		ShowSponsored = if FFlagAXSduiCatalogSearchShowWidgets then true else nil,
		ShowTopics = if FFlagAXSduiCatalogSearchShowWidgets then true else nil
	},
	HighDefinition = { CategoryFilter = "HighDefinition" }
}

local function widgetContextFromName(Text: string): string --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
	return `catalog-tab:{string.lower((Text:gsub(" ", "-"):gsub("%.", "-")))}`
end

return function()
	-- upvalues: HttpService (copy), Data (copy), FFlagAXSduiCatalogSearchShowWidgets (copy), FFlagAXSduiCatalogTaxonomyFromServer (copy), FFlagAXM41AllCategoriesToTaxonomy (copy), Config (copy), widgetContextFromName (copy)
	local Guids = {}
	
	local function getOrCreateSearchUuid(Id) --[[ Line: 83 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Guids (copy), HttpService (upval)
		local Guid = Guids[Id]
		
		if Guid then
			return Guid
		else
			local Guid1 = HttpService:GenerateGUID(true)
			Guids[Id] = Guid1
			
			return Guid1
		end
	end
	
	local _ = nil
	
	local function mapInternal(p1, p2, p3, p4)
		-- upvalues: mapInternal (ref), Data (upval), FFlagAXSduiCatalogSearchShowWidgets (upval), Guids (copy), HttpService (upval), FFlagAXSduiCatalogTaxonomyFromServer (upval), FFlagAXM41AllCategoriesToTaxonomy (upval), Config (upval), getOrCreateSearchUuid (copy), widgetContextFromName (upval)
		p4[p1.id] = true
		local List = nil
		
		if p1.subcategories and #p1.subcategories > 0 then
			List = {}
			
			for _, Subcategory in p1.subcategories do
				if not p4[Subcategory] then
					local v1 = p2[Subcategory]
					
					if v1 then
						table.insert(List, mapInternal(v1, p2, true, p4))
					end
				end
			end
			if #List == 0 then
				List = nil
			end
		end
		p4[p1.id] = nil
		local Entry = Data[p1.id]
		local Data1 = {
			Id = p1.id,
			Name = if Entry and Entry.Name then Entry.Name else p1.name,
			CategoryFilter = if Entry then Entry.CategoryFilter else nil,
			ShowWidgets = if FFlagAXSduiCatalogSearchShowWidgets and Entry then Entry.ShowWidgets else nil,
			ShowSponsored = if FFlagAXSduiCatalogSearchShowWidgets and Entry then Entry.ShowSponsored else nil,
			ShowTopics = if FFlagAXSduiCatalogSearchShowWidgets and Entry then Entry.ShowTopics else nil,
			Title = p1.title,
			LocalizedTitle = p1.title,
			WidgetContext = widgetContextFromName(p1.name)
		}
		local Id = p1.id
		local OrCreateSearchUuid = getOrCreateSearchUuid(Id)
		Data1.SearchUuid = OrCreateSearchUuid
		Data1.TaxonomyUuid = if FFlagAXSduiCatalogTaxonomyFromServer or FFlagAXM41AllCategoriesToTaxonomy then if p1.taxonomyId == nil or p1.taxonomyId == "" then nil else p1.taxonomyId else nil
		Data1.AssetTypeIdStrings = p1.assetTypes
		Data1.BundleTypes = p1.bundleTypes
		Data1.TileType = p1.tileType
		Data1.TimeToRefresh = p1.timeToRefresh
		Data1.CategoryId = p1.categoryId
		Data1.SubcategoryId = p1.subcategoryId
		Data1.CameraFocus = p1.cameraFocus
		Data1.CameraZoomRadius = p1.cameraZoomRadius
		Data1.CanAnimateCameraBasedMood = p1.canAnimateCameraBasedMood
		Data1.LooksWidgetContextForOrganicContent = if p1.looksWidgetContextForOrganicContent == nil or p1.looksWidgetContextForOrganicContent == "" then nil else p1.looksWidgetContextForOrganicContent
		Data1.PageType = Config[p1.name]
		Data1.Subcategories = List
		Data1.isSubcategory = if p3 then true else nil
		
		return Data1
	end
	
	return {
		map = function(p5, p6, p7)
			-- upvalues: mapInternal (ref)
			return mapInternal(p5, p6, p7, {})
		end,
		clear = function()
			-- upvalues: Guids (copy)
			table.clear(Guids)
		end
	}
end