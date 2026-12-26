-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local _ = require(Parent.AvatarExperienceRodux)
local Logging = require(Parent.AppCommonLib).Logging
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local FFlagAXSduiSeeAllPageRequestId = require(Parent.AvatarExperienceFlags).FFlagAXSduiSeeAllPageRequestId
local BuildFocusedSortWidgetInfoModule = require(script.Parent.buildFocusedSortWidgetInfo)
local HydrateCatalogSortByIdModule = require(script.Parent.hydrateCatalogSortById)

local function buildAlreadyHydratedSet(HydratedWidgetData)
	if not HydratedWidgetData then
		return nil
	end
	local T = {}
	
	for i, Value in HydratedWidgetData do
		if typeof(Value) == "table" then
			local T1 = {}
			
			for i1, Value1 in Value do
				if typeof(Value1) == "table" and Value1.failedToHydrate ~= true then
					T1[tostring(i1)] = true
				end
			end
			if next(T1) ~= nil then
				T[tostring(i)] = T1
			end
		end
	end
	return if next(T) == nil then nil else T
end

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), Logging (copy), FFlagAXSduiSeeAllPageRequestId (copy), BuildFocusedSortWidgetInfoModule (copy), buildAlreadyHydratedSet (copy), HydrateCatalogSortByIdModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return ReactModule.useCallback(function(p2, p3, p4): boolean
		-- upvalues: Logging (upval), FFlagAXSduiSeeAllPageRequestId (upval), p1 (copy), BuildFocusedSortWidgetInfoModule (upval), UseDispatchResult (copy), buildAlreadyHydratedSet (upval), HydrateCatalogSortByIdModule (upval)
		if not p3 or p3 == "" then
			Logging.warn("useApplySduiFocusedSort: missing context for sortId=" .. tostring(p2 and p2.sortId) .. "; SDUI catalog isn't propagating context to ResultsList. " .. "Verify FFlagAXMigrateAllTabToSduiDev is on.")
			
			return false
		end
		local Data = {
			title = p2.title,
			description = p2.description,
			tooltipText = p2.tooltipText
		}
		local FocusedSortWidgetInfoModule = nil
		
		if FFlagAXSduiSeeAllPageRequestId then
			local PageRequestId = if p1.getPageRequestId then p1.getPageRequestId() else nil
			FocusedSortWidgetInfoModule = BuildFocusedSortWidgetInfoModule(p2.sortId, p3, Data, PageRequestId)
		else
			FocusedSortWidgetInfoModule = BuildFocusedSortWidgetInfoModule(p2.sortId, p3, Data)
		end
		if FocusedSortWidgetInfoModule then
			UseDispatchResult(p1.SetWidgetInfo(FocusedSortWidgetInfoModule.widgetInfo, FocusedSortWidgetInfoModule.requestId, nil, p3))
			local AlreadyHydratedSet = if p1.getHydratedWidgetData then buildAlreadyHydratedSet(p1.getHydratedWidgetData()) else nil
			HydrateCatalogSortByIdModule(UseDispatchResult, p4, p1.SetHydratedWidgetData, p1.CatalogWebApi, p2.sortId, AlreadyHydratedSet)
			
			return true
		else
			Logging.warn("useApplySduiFocusedSort: synthesizer returned nil for sortId=" .. tostring(p2.sortId) .. " context=" .. tostring(p3))
			
			return false
		end
	end, {
		UseDispatchResult, p1.SetWidgetInfo, p1.SetHydratedWidgetData,
		p1.CatalogWebApi, p1.getHydratedWidgetData,
		if FFlagAXSduiSeeAllPageRequestId then p1.getPageRequestId else nil
	})
end