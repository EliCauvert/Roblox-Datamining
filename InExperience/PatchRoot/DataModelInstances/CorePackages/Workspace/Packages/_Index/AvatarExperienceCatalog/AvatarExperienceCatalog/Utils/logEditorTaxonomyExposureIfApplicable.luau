-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogCategoriesSDUI = AvatarExperienceFlagsModule.FFlagAXCatalogCategoriesSDUI
local FFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlagsModule.FFlagAXMigrateAllTabToSduiDev
local FFlagAXSortsBodyTabRecExposureLogging = AvatarExperienceFlagsModule.FFlagAXSortsBodyTabRecExposureLogging
local FFlagAXEnableTaxonomyM20ExposureLoggingClothing = AvatarExperienceFlagsModule.FFlagAXEnableTaxonomyM20ExposureLoggingClothing
local FFlagAXEnableTaxonomyM21ExposureLoggingClothing = AvatarExperienceFlagsModule.FFlagAXEnableTaxonomyM21ExposureLoggingClothing
local FStringAXSortsBodyTabRecLayerName = AvatarExperienceFlagsModule.FStringAXSortsBodyTabRecLayerName
local FStringAXTaxonomyM20ExperimentLayerName = AvatarExperienceFlagsModule.FStringAXTaxonomyM20ExperimentLayerName
local FStringAXTaxonomyM21ExperimentLayerName = AvatarExperienceFlagsModule.FStringAXTaxonomyM21ExperimentLayerName
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local CatalogCategories = require(Parent.AvatarExperienceModel).Enums.CatalogCategories
local CatalogSDUICategoryIds = AvatarExperienceCommonModule.Enums.CatalogSDUICategoryIds
local CatalogCategoryKeys = AvatarExperienceCommonModule.Enums.CatalogCategoryKeys

return function(Body)
	-- upvalues: FFlagAXEnableTaxonomyM20ExposureLoggingClothing (copy), FFlagAXEnableTaxonomyM21ExposureLoggingClothing (copy), FFlagAXMigrateAllTabToSduiDev (copy), CatalogCategoryKeys (copy), FFlagAXCatalogCategoriesSDUI (copy), CatalogSDUICategoryIds (copy), CatalogCategories (copy), IXPServiceWrapper (copy), FStringAXTaxonomyM20ExperimentLayerName (copy), FStringAXTaxonomyM21ExperimentLayerName (copy), FFlagAXSortsBodyTabRecExposureLogging (copy), FStringAXSortsBodyTabRecLayerName (copy)
	if (FFlagAXEnableTaxonomyM20ExposureLoggingClothing or FFlagAXEnableTaxonomyM21ExposureLoggingClothing) and Body == (if FFlagAXMigrateAllTabToSduiDev then CatalogCategoryKeys.Clothing elseif FFlagAXCatalogCategoriesSDUI then CatalogSDUICategoryIds.Clothing:rawValue() else CatalogCategories.Clothing:rawValue()) then
		if FFlagAXEnableTaxonomyM20ExposureLoggingClothing then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM20ExperimentLayerName)
		end
		if FFlagAXEnableTaxonomyM21ExposureLoggingClothing then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM21ExperimentLayerName)
		end
	end
	if FFlagAXSortsBodyTabRecExposureLogging and Body == (if FFlagAXMigrateAllTabToSduiDev then CatalogCategoryKeys.Body elseif FFlagAXCatalogCategoriesSDUI then CatalogSDUICategoryIds.Body:rawValue() else CatalogCategories.Body:rawValue()) then
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXSortsBodyTabRecLayerName)
	end
end