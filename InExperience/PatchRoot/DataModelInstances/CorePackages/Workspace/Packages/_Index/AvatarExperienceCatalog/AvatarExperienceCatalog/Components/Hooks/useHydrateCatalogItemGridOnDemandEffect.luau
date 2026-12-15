local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local PromiseModule = require(Parent.Promise)
local FFlagAXSduiCatalogItemGridHydrateOverlappingPages = require(Parent.AvatarExperienceFlags).FFlagAXSduiCatalogItemGridHydrateOverlappingPages
local UseNetworkingFunction = require(Parent.AvatarExperienceCommon).Hooks.useNetworking
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)
local SelectHydratedWidgetDataModule = require(AvatarExperienceCatalog.State.Selectors.selectHydratedWidgetData)
local GetCatalogContentToHydrateModule = require(AvatarExperienceCatalog.Utils.getCatalogContentToHydrate)
local UseCatalogPageMonolithDependenciesModule = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)
local t = {}
local Count = 0

return function(Current, p1)
	-- upvalues: UseCatalogPageMonolithDependenciesModule (copy), UseNetworkingFunction (copy), UseStoreFunction (copy), ReactModule (copy), FFlagAXSduiCatalogItemGridHydrateOverlappingPages (copy), t (copy), SelectHydratedWidgetDataModule (copy), GetCatalogContentToHydrateModule (copy), Count (ref), PromiseModule (copy)
	local FetchHydratedWidgetContentFunction = UseCatalogPageMonolithDependenciesModule().fetchHydratedWidgetContent
	local UseNetworkingResult = UseNetworkingFunction()
	local UseStoreResult = UseStoreFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = if FFlagAXSduiCatalogItemGridHydrateOverlappingPages then ReactModule.useRef({}) else nil
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), p1 (copy), t (upval), UseRefResult (copy), UseRefResult1 (copy), SelectHydratedWidgetDataModule (upval), UseStoreResult (copy), GetCatalogContentToHydrateModule (upval), FFlagAXSduiCatalogItemGridHydrateOverlappingPages (upval), UseRefResult2 (copy), Count (upval), PromiseModule (upval), FetchHydratedWidgetContentFunction (copy), UseNetworkingResult (copy)
		if not Current or Current == "" then return end
		local P1 = p1 or t
		
		if UseRefResult.current == Current and UseRefResult1.current == P1 then return end
		local CatalogContentToHydrateModule = GetCatalogContentToHydrateModule(P1, SelectHydratedWidgetDataModule(UseStoreResult:getState()), nil)
		UseRefResult.current = Current
		UseRefResult1.current = P1
		
		if FFlagAXSduiCatalogItemGridHydrateOverlappingPages then
			local Current1 = UseRefResult2.current
			local List = {}
			local List1 = {}
			
			for _, value in CatalogContentToHydrateModule do
				local Text: string = `{value.type}:{value.id}`
				
				if not Current1[Text] then
					Current1[Text] = true
					table.insert(List, value)
					table.insert(List1, Text)
				end
			end
			if #List ~= 0 then
				local function settle()
					-- upvalues: List1 (copy), Current1 (copy)
					for _, value in List1 do
						Current1[value] = nil
					end
				end
				
				Count += 1
				PromiseModule.resolve(FetchHydratedWidgetContentFunction(UseNetworkingResult, List, `{Current}:{Count}`)):andThen(settle, settle)
				
				return
			end
			return
		elseif #CatalogContentToHydrateModule ~= 0 then
			FetchHydratedWidgetContentFunction(UseNetworkingResult, CatalogContentToHydrateModule, Current)
			
			return
		else
		end
	end, {
		Current,
		p1,
		UseNetworkingResult,
		FetchHydratedWidgetContentFunction,
		UseStoreResult
	})
end