local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetPoolItemHooksModule = require(SduiBuilder.getPoolItemHooks)
local SduiPoolDataModule = require(SduiBuilder.PropBuilder.SduiPoolData)
local SduiPoolEntryHelpersModule = require(SduiBuilder.PropBuilder.SduiPoolEntryHelpers)

local function _(p1, p2)
	-- upvalues: SduiPoolEntryHelpersModule (copy)
	return SduiPoolEntryHelpersModule.computePoolSections({ p1 }, p2)[1]
end

local function makeEntryWithAnalyticsField(DoesNotAdvanceStartRow, p1)
	return {
		identifier = "section",
		item = {},
		template = if p1 == nil then {
			kind = {
				value = {
					shared = {
						analytics_data = if DoesNotAdvanceStartRow == nil then {} else { doesNotAdvanceStartRow = DoesNotAdvanceStartRow }
					}
				}
			}
		} else p1
	}
end

DescribeFunction("poolSectionFromEntry startRow skip", function()
	-- upvalues: ItFunction (copy), makeEntryWithAnalyticsField (copy), SduiPoolEntryHelpersModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD mark a section when the template analytics control is a true literal", function()
		-- upvalues: makeEntryWithAnalyticsField (upval), SduiPoolEntryHelpersModule (upval), ExpectFunction (upval)
		ExpectFunction(SduiPoolEntryHelpersModule.computePoolSections({
			(makeEntryWithAnalyticsField({ kind = { type = "literal", value = "true" } }))
		}, nil)[1].isNotAdvancingStartRow).toBe(true)
	end)
	ItFunction("SHOULD not mark a section when the template analytics control is data-bound", function()
		-- upvalues: makeEntryWithAnalyticsField (upval), SduiPoolEntryHelpersModule (upval), ExpectFunction (upval)
		ExpectFunction(SduiPoolEntryHelpersModule.computePoolSections({
			(makeEntryWithAnalyticsField({
				kind = {
					type = "binding_path",
					value = "section.does_not_advance"
				}
			}))
		}, nil)[1].isNotAdvancingStartRow).toBe(false)
	end)
end)
DescribeFunction("poolSectionFromEntry continues_previous_section", function()
	-- upvalues: SduiPoolEntryHelpersModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function _(Item)
		-- upvalues: SduiPoolEntryHelpersModule (upval)
		return SduiPoolEntryHelpersModule.computePoolSections({ { identifier = "section", item = Item } }, nil)[1]
	end
	
	ItFunction("SHOULD read continues_previous_section from the entry input data", function()
		-- upvalues: ExpectFunction (upval), SduiPoolEntryHelpersModule (upval)
		ExpectFunction(SduiPoolEntryHelpersModule.computePoolSections({
			{
				identifier = "section",
				item = { pool_id = "rfy", continues_previous_section = true }
			}
		}, nil)[1].isContinuingPreviousSection).toBe(true)
	end)
	ItFunction("SHOULD leave continuesPreviousSection unset WHEN the field is false or absent", function()
		-- upvalues: ExpectFunction (upval), SduiPoolEntryHelpersModule (upval)
		ExpectFunction(SduiPoolEntryHelpersModule.computePoolSections({
			{
				identifier = "section",
				item = { pool_id = "rfy", continues_previous_section = false }
			}
		}, nil)[1].isContinuingPreviousSection).toBeNil()
		ExpectFunction(SduiPoolEntryHelpersModule.computePoolSections({ { identifier = "section", item = { pool_id = "rfy" } } }, nil)[1].isContinuingPreviousSection).toBeNil()
	end)
end)
DescribeFunction("SduiPoolEntryHelpers.buildPoolEntryConfigs", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SduiPoolEntryHelpersModule (copy)
	ItFunction("SHOULD return nil when poolConfig is missing", function()
		-- upvalues: ExpectFunction (upval), SduiPoolEntryHelpersModule (upval)
		ExpectFunction(SduiPoolEntryHelpersModule.buildPoolEntryConfigs(nil)).toBeNil()
	end)
	ItFunction("SHOULD build a per-pool map of valid entries", function()
		-- upvalues: SduiPoolEntryHelpersModule (upval), ExpectFunction (upval)
		ExpectFunction((SduiPoolEntryHelpersModule.buildPoolEntryConfigs({
			entries = {
				games_pool = { collection_item_size = "Medium" },
				users_pool = { collection_item_size = "Wide" }
			}
		}))).toEqual({
			games_pool = { collectionItemSize = "Medium" },
			users_pool = { collectionItemSize = "Wide" }
		})
	end)
	ItFunction("SHOULD skip entries with empty or non-string sizes but keep the rest", function()
		-- upvalues: SduiPoolEntryHelpersModule (upval), ExpectFunction (upval)
		ExpectFunction((SduiPoolEntryHelpersModule.buildPoolEntryConfigs({
			entries = {
				games_pool = { collection_item_size = "Medium" },
				users_pool = { collection_item_size = "" },
				items_pool = { collection_item_size = 42 }
			}
		}))).toEqual({ games_pool = { collectionItemSize = "Medium" } })
	end)
end)
DescribeFunction("SduiPoolData.normalizePoolData pool-item hooks", function()
	-- upvalues: FakeRuntimeHostsModule (copy), JestGlobalsModule (copy), ItFunction (copy), GetPoolItemHooksModule (copy), SduiPoolDataModule (copy), ExpectFunction (copy)
	local FakeRuntimeHostsModuleResult = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
	
	local function payload(Value)
		return {
			rfy = {
				items = {
					{
						kind = { type = "universe", value = Value },
						layout = { col_span = 1, row_span = 2 }
					},
					{
						kind = { type = "universe", value = { universe_id = 2 } }
					}
				}
			}
		}
	end
	
	ItFunction("SHOULD record the claiming hook in tracked and swap in its replacement, leaving the payload alone", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), GetPoolItemHooksModule (upval), SduiPoolDataModule (upval), payload (copy), ExpectFunction (upval)
		FakeRuntimeHostsModuleResult()
		local KindTypes = {}
		local config = {
			name = "Tall",
			onNormalize = function(Tbl, p1)
				-- upvalues: KindTypes (copy)
				table.insert(KindTypes, p1.kindType)
				local Copy = table.clone(Tbl)
				Copy.tag = `{p1.poolId}:{p1.index}`
				
				return Copy
			end
		}
		GetPoolItemHooksModule().register("Tall", function()
			-- upvalues: config (copy)
			return config
		end)
		local config1 = { universe_id = 1 }
		local NormalizePoolDataResult = SduiPoolDataModule.normalizePoolData((payload(config1)))
		assert(NormalizePoolDataResult, "expected ingested pool")
		ExpectFunction(KindTypes).toEqual({ "universe" })
		ExpectFunction(NormalizePoolDataResult.rfy.items[1].tag).toBe("rfy:1")
		ExpectFunction(config1.tag).toBeNil()
		ExpectFunction(NormalizePoolDataResult.rfy.tracked[1]).toBe(config)
		ExpectFunction(NormalizePoolDataResult.rfy.tracked[2]).toBeNil()
	end)
	ItFunction("SHOULD load a registered hook only at the first payload with a non-1x1 item", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), GetPoolItemHooksModule (upval), ExpectFunction (upval), SduiPoolDataModule (upval), payload (copy)
		FakeRuntimeHostsModuleResult()
		local Count = 0
		GetPoolItemHooksModule().register("Tall", function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {
				name = "Tall",
				onNormalize = function()
					return nil
				end
			}
		end)
		ExpectFunction(Count).toBe(0)
		SduiPoolDataModule.normalizePoolData({
			rfy = {
				items = {
					{
						kind = { type = "universe", value = { universe_id = 2 } }
					}
				}
			}
		})
		ExpectFunction(Count).toBe(0)
		SduiPoolDataModule.normalizePoolData((payload({ universe_id = 1 })))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD leave tracked nil when no hook claims an item", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), SduiPoolDataModule (upval), payload (copy), ExpectFunction (upval), GetPoolItemHooksModule (upval)
		FakeRuntimeHostsModuleResult()
		local NormalizePoolDataResult = SduiPoolDataModule.normalizePoolData((payload({ universe_id = 1 })))
		assert(NormalizePoolDataResult, "expected ingested pool")
		ExpectFunction(NormalizePoolDataResult.rfy.tracked).toBeNil()
		GetPoolItemHooksModule().register("Pass", function()
			return {
				name = "Pass",
				onNormalize = function()
					return nil
				end
			}
		end)
		local NormalizePoolDataResult1 = SduiPoolDataModule.normalizePoolData((payload({ universe_id = 1 })))
		assert(NormalizePoolDataResult1, "expected ingested pool")
		ExpectFunction(NormalizePoolDataResult1.rfy.tracked).toBeNil()
	end)
end)
DescribeFunction("poolSectionFromEntry", function()
	-- upvalues: ItFunction (copy), SduiPoolEntryHelpersModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD preserve the entry override and template default separately", function()
		-- upvalues: SduiPoolEntryHelpersModule (upval), ExpectFunction (upval)
		local PoolSection = SduiPoolEntryHelpersModule.computePoolSections({
			{
				identifier = "rfy_large",
				sourceMode = "data",
				inputs = nil,
				template = nil,
				isInline = false,
				sortRankProp = nil,
				item = {
					input_data = {
						kind = {
							value = {
								pool_id = "recommended_for_you",
								collection_item_size = "Large"
							}
						}
					}
				}
			}
		}, { recommended_for_you = { collectionItemSize = "Medium" } })[1]
		ExpectFunction(PoolSection).never.toBeNil()
		
		if PoolSection == nil then
			error("Expected a pool section")
		end
		ExpectFunction(PoolSection.entryCollectionItemSize).toBe("Large")
		ExpectFunction(PoolSection.templateCollectionItemSize).toBe("Medium")
	end)
end)
DescribeFunction("SduiPoolEntryHelpers.createPoolEntryFns", function()
	-- upvalues: SduiPoolEntryHelpersModule (copy), ItFunction (copy), SduiBuilder (copy), ExpectFunction (copy)
	local function _(Identifier)
		return {
			sourceMode = "data",
			inputs = nil,
			template = nil,
			isInline = false,
			sortRankProp = nil,
			item = {},
			identifier = Identifier
		}
	end
	
	local function getConfigExtras(Identifier)
		-- upvalues: SduiPoolEntryHelpersModule (upval)
		return SduiPoolEntryHelpersModule.createPoolEntryFns({
			{
				sectionId = "first",
				poolId = "recommended_for_you",
				numberOfRows = 1
			},
			{
				sectionId = "rest",
				poolId = "recommended_for_you",
				numberOfRows = -1,
				isContinuingPreviousSection = true
			},
			{ sectionId = "curated", poolId = nil, numberOfRows = 1 }
		}, function()
			return {}
		end, function()
			return {}
		end, { configKey = "createPoolEntryFnsTest" }, { name = "test", appPage = "Home" }, nil, nil).entryConfigExtrasFunction({
			sourceMode = "data",
			inputs = nil,
			template = nil,
			isInline = false,
			sortRankProp = nil,
			item = {},
			identifier = Identifier
		}, false)
	end
	
	ItFunction("SHOULD hand each pool entry the store's layout output and start row", function()
		-- upvalues: SduiPoolEntryHelpersModule (upval), SduiBuilder (upval), ExpectFunction (upval)
		local EntryConfigExtrasResult = SduiPoolEntryHelpersModule.createPoolEntryFns({
			{ sectionId = "grid", poolId = "pool", numberOfRows = -1 }
		}, function()
			return {}
		end, function()
			return {}
		end, { configKey = "entryExtrasLayoutTest" }, { name = "test", appPage = "Home" }, nil, nil).entryConfigExtrasFunction({
			identifier = "grid",
			sourceMode = "data",
			inputs = nil,
			template = nil,
			isInline = false,
			sortRankProp = nil,
			item = {}
		}, false)
		local EntryExtrasLayoutTestSduiPoolStore = require(SduiBuilder.SduiPoolStore).getSduiPoolStore("entryExtrasLayoutTest")
		ExpectFunction(EntryConfigExtrasResult.entryLayout).toBe(EntryExtrasLayoutTestSduiPoolStore.getSectionLayoutOutput("grid"))
		ExpectFunction(EntryConfigExtrasResult.startRowGetter).toBe(EntryExtrasLayoutTestSduiPoolStore.getSectionStartRow("grid"))
	end)
	ItFunction("SHOULD expose continuesPreviousSection only on the section that sets it", function()
		-- upvalues: ExpectFunction (upval), getConfigExtras (copy)
		ExpectFunction(getConfigExtras("rest").isContinuingPreviousSection).toBe(true)
		ExpectFunction(getConfigExtras("first").isContinuingPreviousSection).toBeNil()
		ExpectFunction(getConfigExtras("curated").isContinuingPreviousSection).toBeNil()
	end)
end)