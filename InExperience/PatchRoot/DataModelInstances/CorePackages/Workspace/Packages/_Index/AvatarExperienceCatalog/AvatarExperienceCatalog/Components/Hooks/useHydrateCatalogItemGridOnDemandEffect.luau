-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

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
local T = {}
local Count = 0

return function(Current, p1)
	-- upvalues: UseCatalogPageMonolithDependenciesModule (copy), UseNetworkingFunction (copy), UseStoreFunction (copy), ReactModule (copy), FFlagAXSduiCatalogItemGridHydrateOverlappingPages (copy), T (copy), SelectHydratedWidgetDataModule (copy), GetCatalogContentToHydrateModule (copy), Count (ref), PromiseModule (copy)
	local FetchHydratedWidgetContentFunction = UseCatalogPageMonolithDependenciesModule().fetchHydratedWidgetContent
	local UseNetworkingResult = UseNetworkingFunction()
	local UseStoreResult = UseStoreFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = if FFlagAXSduiCatalogItemGridHydrateOverlappingPages then ReactModule.useRef({}) else nil
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), p1 (copy), T (upval), UseRefResult (copy), UseRefResult1 (copy), SelectHydratedWidgetDataModule (upval), UseStoreResult (copy), GetCatalogContentToHydrateModule (upval), FFlagAXSduiCatalogItemGridHydrateOverlappingPages (upval), UseRefResult2 (copy), Count (upval), PromiseModule (upval), FetchHydratedWidgetContentFunction (copy), UseNetworkingResult (copy)
		if not Current or Current == "" then return end
		local p2 = p1 or T
		
		if UseRefResult.current == Current and UseRefResult1.current == p2 then return end
		local CatalogContentToHydrateModule = GetCatalogContentToHydrateModule(p2, SelectHydratedWidgetDataModule(UseStoreResult:getState()), nil)
		UseRefResult.current = Current
		UseRefResult1.current = p2
		
		if FFlagAXSduiCatalogItemGridHydrateOverlappingPages then
			local Current1 = UseRefResult2.current
			local List = {}
			local List1 = {}
			
			for _, Value in CatalogContentToHydrateModule do
				local Text: string = `{Value.type}:{Value.id}`
				
				if not Current1[Text] then
					Current1[Text] = true
					table.insert(List, Value)
					table.insert(List1, Text)
				end
			end
			if #List ~= 0 then
				local function settle()
					-- upvalues: List1 (copy), Current1 (copy)
					for _, Value in List1 do
						Current1[Value] = nil
					end
				end
				
				Count += 1
				PromiseModule.resolve(FetchHydratedWidgetContentFunction(UseNetworkingResult, List, `{Current}:{Count}`)):andThen(settle, settle)
				
				return
			end
		elseif #CatalogContentToHydrateModule ~= 0 then
			FetchHydratedWidgetContentFunction(UseNetworkingResult, CatalogContentToHydrateModule, Current)
		end
	end, {
		Current,
		p1,
		UseNetworkingResult,
		FetchHydratedWidgetContentFunction,
		UseStoreResult
	})
end