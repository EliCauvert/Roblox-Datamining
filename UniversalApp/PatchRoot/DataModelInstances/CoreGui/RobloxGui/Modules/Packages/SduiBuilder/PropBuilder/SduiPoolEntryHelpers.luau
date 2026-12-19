local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiPoolStoreModule = require(SduiBuilder.SduiPoolStore)
local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
local SduiListEntryRendererModule = require(SduiBuilder.PropBuilder.SduiListEntryRenderer)
local SduiPoolDataModule = require(SduiBuilder.PropBuilder.SduiPoolData)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local AnalyticsConstantsModule = require(SduiBuilder.Analytics.analyticsConstants)

local function _(p1): boolean
	-- upvalues: AnalyticsConstantsModule (copy)
	if typeof(p1) == "table" then
		local Kind = p1.kind
		local Value = Kind and Kind.value
		local Shared = Value and Value.shared
		local AnalyticsData = Shared and Shared.analytics_data
		local Analytics = AnalyticsData and AnalyticsData[AnalyticsConstantsModule.DoesNotAdvanceStartRow]
		local Kind1 = Analytics and Analytics.kind
		
		return Kind1 ~= nil and Kind1.type == "literal" and Kind1.value == "true"
	else
		return false
	end
end

local function poolSectionFromEntry(p1, p2)
	-- upvalues: AnalyticsConstantsModule (copy)
	local Identifier = p1.identifier
	
	if typeof(Identifier) ~= "string" then
		return nil
	end
	local PoolId = nil
	local MaxVisibleRows = nil
	local EntryCollectionItemSize = nil
	local IsContinuesPreviousSection = nil
	local Item = p1.item
	
	if typeof(Item) == "table" then
		local Item1 = Item
		local InputData = Item1.input_data
		
		if InputData and InputData.kind and InputData.kind.value then
			Item1 = InputData.kind.value
		end
		PoolId = Item1.pool_id
		MaxVisibleRows = Item1.max_visible_rows
		local CollectionItemSize1 = Item1.collection_item_size
		EntryCollectionItemSize = if typeof(CollectionItemSize1) == "string" and CollectionItemSize1 ~= "" then CollectionItemSize1 else nil
		IsContinuesPreviousSection = Item1.continues_previous_section == true or nil
	end
	local CollectionItemSize = nil
	
	if PoolId ~= nil and p2 ~= nil then
		local v1 = p2[PoolId]
		
		if v1 ~= nil then
			CollectionItemSize = v1.collectionItemSize
		end
	end
	local MaxVisibleRows1 = if MaxVisibleRows == -1 and PoolId ~= nil then -1 elseif typeof(MaxVisibleRows) == "number" and MaxVisibleRows > 0 then MaxVisibleRows else 1
	local Template = p1.template
	local IsTrue = nil
	
	if typeof(Template) == "table" then
		local Kind = Template.kind
		local Value = Kind and Kind.value
		local Shared = Value and Value.shared
		local AnalyticsData = Shared and Shared.analytics_data
		local Analytics = AnalyticsData and AnalyticsData[AnalyticsConstantsModule.DoesNotAdvanceStartRow]
		local Kind1 = Analytics and Analytics.kind
		IsTrue = Kind1 ~= nil and Kind1.type == "literal" and Kind1.value == "true"
	else
		IsTrue = false
	end
	return {
		sectionId = Identifier,
		poolId = PoolId,
		numberOfRows = MaxVisibleRows1,
		isNotAdvancingStartRow = IsTrue,
		entryCollectionItemSize = EntryCollectionItemSize,
		templateCollectionItemSize = CollectionItemSize,
		isContinuingPreviousSection = IsContinuesPreviousSection
	}
end

local function ingestPoolSections(p1, p2, p3)
	-- upvalues: SduiPoolStoreModule (copy), SduiPoolDataModule (copy)
	local ConfigKey = p3.configKey
	
	if ConfigKey == nil or #p1 == 0 then
		return nil
	end
	local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(ConfigKey)
	SduiPoolStore.setSections(p1)
	local NormalizePoolDataResult = if p2 == nil then nil else SduiPoolDataModule.normalizePoolData(p2)
	
	if NormalizePoolDataResult ~= nil then
		SduiPoolStore.setPools(NormalizePoolDataResult)
	end
	return SduiPoolStore
end

return {
	resolvePoolDataGetter = function(p1, p2, p3, p4, p5)
		-- upvalues: SduiPropUtilitiesModule (copy)
		if p1 == nil or p1 == "" then
			return nil
		else
			local DynamicBindingPropValue = SduiPropUtilitiesModule.generateDynamicBindingPropValue(p1, p2, p3, p4, nil, nil, p5)
			
			return function(p6)
				-- upvalues: DynamicBindingPropValue (copy)
				return DynamicBindingPropValue(p6).data
			end
		end
	end,
	buildPoolEntryConfigs = CompileComponentListModule.poolEntryConfigsOf,
	computePoolSections = function(List, p1)
		-- upvalues: poolSectionFromEntry (copy)
		local List1 = {}
		
		for _, value in List do
			local PoolSectionFromEntryResult = poolSectionFromEntry(value, p1)
			
			if PoolSectionFromEntryResult ~= nil then
				table.insert(List1, PoolSectionFromEntryResult)
			end
		end
		return List1
	end,
	sectionsHaveMultiRow = function(List): boolean
		for _, value in List do
			if value.numberOfRows ~= 1 then
				return true
			end
		end
		return false
	end,
	createPoolEntryFns = function(List, p2, p3, p4, p5, p6)
		-- upvalues: ingestPoolSections (copy), SduiListEntryRendererModule (copy)
		local IngestPoolSectionsResult = ingestPoolSections(List, p6, p4)
		local v1: ((any) -> any)? = nil
		local EntryConfigExtrasFunction: ((any, any) -> any)? = nil
		
		if IngestPoolSectionsResult ~= nil then
			local t = {}
			
			for _, value in List do
				if value.poolId ~= nil then
					t[value.sectionId] = true
				end
			end
			local t1 = {}
			
			for _, value1 in List do
				if value1.isContinuingPreviousSection then
					t1[value1.sectionId] = true
				end
			end
			v1 = function(p7)
				-- upvalues: t (copy), IngestPoolSectionsResult (copy)
				local Identifier = p7.identifier
				
				return if typeof(Identifier) == "string" and t[Identifier] then {
					_section = {
						cells = IngestPoolSectionsResult.getSectionCells(Identifier)
					}
				} else nil
			end
			
			EntryConfigExtrasFunction = function(p7, _)
				-- upvalues: IngestPoolSectionsResult (copy), t1 (copy)
				local Identifier = p7.identifier
				
				return if typeof(Identifier) == "string" then {
					_requiresDataBinding = true,
					startRowGetter = IngestPoolSectionsResult.getSectionStartRow(Identifier),
					numberOfRowsGetter = IngestPoolSectionsResult.getSectionRowCount(Identifier),
					entryLayout = IngestPoolSectionsResult.getSectionLayoutOutput(Identifier),
					isContinuingPreviousSection = t1[Identifier]
				} else nil
			end
		end
		return {
			inputSlicer = SduiListEntryRendererModule.createInputSlicer(p2, p3, p4, p5, v1),
			entryConfigExtrasFunction = EntryConfigExtrasFunction
		}
	end
}