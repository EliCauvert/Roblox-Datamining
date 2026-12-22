local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local SignalsModule = require(Parent.Signals)
local BuildCollectionAnalyticsDataModule = require(script.Parent.buildCollectionAnalyticsData)
local GetImpressionsTagModule = require(script.Parent.getImpressionsTag)
local t = {}

local function buildCollectionAnalyticsContext(Tbl, CollectionAnalyticsDataRef, IsClientBinding)
	local function GetCollectionData(_)
		-- upvalues: CollectionAnalyticsDataRef (copy)
		return CollectionAnalyticsDataRef.current
	end
	
	if Tbl and IsClientBinding then
		Tbl.getCollectionData = GetCollectionData
	end
	local Copy = if Tbl then table.clone(Tbl) else {}
	Copy.getCollectionData = GetCollectionData
	
	return Copy
end

return function(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), t (copy), SignalsModule (copy), BuildCollectionAnalyticsDataModule (copy), buildCollectionAnalyticsContext (copy), GetImpressionsTagModule (copy)
	local function collectionComponentType(p2)
		-- upvalues: p1 (copy), FindAnalyticsFieldModule (upval), t (upval)
		return FindAnalyticsFieldModule("componentType", p1.analyticsContext(p2).analyticsData or t) or (p1.componentConfig(p2).componentType or p1.defaultComponentType)
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: BuildCollectionAnalyticsDataModule (upval), p1 (copy), FindAnalyticsFieldModule (upval), t (upval)
		return BuildCollectionAnalyticsDataModule(p1.analyticsContext(p2), FindAnalyticsFieldModule("componentType", p1.analyticsContext(p2).analyticsData or t) or (p1.componentConfig(p2).componentType or p1.defaultComponentType), p1.itemsPerRow(p2), p1.totalNumberOfItems(p2), p1.sduiContext(p2), p1.startRow(p2))
	end)
	local self = setmetatable({}, {
		__index = function(_, p2)
			-- upvalues: Computed (copy)
			return if p2 == "current" then Computed(false) else nil
		end
	})
	
	local function collectionAnalyticsContext(p2)
		-- upvalues: buildCollectionAnalyticsContext (upval), p1 (copy), self (copy)
		return (buildCollectionAnalyticsContext(p1.analyticsContext(p2), self, p1.componentConfig(p2).__isClientBinding))
	end
	
	if p1.whileAttached then
		p1.whileAttached(function(p2)
			-- upvalues: buildCollectionAnalyticsContext (upval), p1 (copy), self (copy)
			p2.effect(function(p3)
				-- upvalues: buildCollectionAnalyticsContext (upval), p1 (upval), self (upval)
				local _ = buildCollectionAnalyticsContext(p1.analyticsContext(p3), self, p1.componentConfig(p3).__isClientBinding)
			end)
		end)
	end
	local ImpressionsTagOverrideFunction = p1.impressionsTagOverride
	local RendersFunction = p1.renders
	
	return {
		collectionComponentType = collectionComponentType,
		collectionAnalyticsDataRef = self,
		collectionAnalyticsData = Computed,
		collectionAnalyticsContext = collectionAnalyticsContext,
		impressionsTag = function(p2)
			-- upvalues: RendersFunction (copy), ImpressionsTagOverrideFunction (copy), GetImpressionsTagModule (upval), p1 (copy), Computed (copy)
			if RendersFunction then
				RendersFunction(p2)
			end
			return (if ImpressionsTagOverrideFunction then ImpressionsTagOverrideFunction(p2) else nil) or GetImpressionsTagModule(p1.index(p2), Computed(p2), p1.sduiContext(p2), p1.debugName(p2))
		end,
		itemImpressionsDatas = {}
	}
end