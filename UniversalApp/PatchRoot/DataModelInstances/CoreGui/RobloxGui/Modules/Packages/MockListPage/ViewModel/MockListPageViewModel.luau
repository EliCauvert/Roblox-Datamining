local MockListPage = script:FindFirstAncestor("MockListPage")
local Parent = MockListPage.Parent
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local AttachImpressionsModule = require(Parent.Impressions.attachImpressions)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local SignalsModule = require(Parent.Signals)
local CollectionGridModule = require(MockListPage.Generated.CollectionGrid)
local RevealRows = {
	initialRows = 2,
	rowsPerReveal = 2,
	resetKey = "mock-grid"
}
local CarouselCellModule = require(script.Parent.carouselCell)

local function _(Index: number)
	return {
		key = `row-{Index}`,
		index = Index,
		kind = if Index % 5 == 0 then "text" else "carousel"
	}
end

return function(p1)
	-- upvalues: SignalsModule (copy), CreateMountedKeysModule (copy), CollectionCarouselModule (copy), ItemListOfModule (copy), CarouselCellModule (copy), RevealRows (copy), CollectionGridModule (copy), CreateSignalMapModule (copy), AttachImpressionsModule (copy), CreatePulseModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(200)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal (copy)
		local t = {}
		
		for i = 1, Signal(p2) do
			t[i] = {
				key = `row-{i}`,
				index = i,
				kind = if i % 5 == 0 then "text" else "carousel"
			}
		end
		return t
	end)
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed (copy)
		local List = {}
		
		for _, value in Computed(p3) do
			if value.kind == "carousel" then
				table.insert(List, value)
			end
		end
		return List
	end)
	local MountedKeysModule = CreateMountedKeysModule()
	local t = {}
	local Children = p1.createChildren(Computed1, {
		identity = function(p4)
			return p4.key
		end,
		definition = CollectionCarouselModule.definition(),
		inputs = function(p4)
			-- upvalues: t (copy), ItemListOfModule (upval), CarouselCellModule (upval)
			local Entry = t[p4.key]
			
			if Entry == nil then
				local config = {
					items = ItemListOfModule({
						[1] = 1,
						[2] = 2,
						[3] = 3,
						[4] = 4,
						[5] = 5,
						[6] = 6,
						[7] = 7,
						[8] = 8,
						[9] = 9,
						[10] = 10,
						[11] = 11,
						[12] = 12,
						[13] = 13,
						[14] = 14,
						[15] = 15,
						[16] = 16
					}),
					itemIdentity = function(_, p5): string
						-- upvalues: p4 (copy)
						return `{p4.key}-{p5}`
					end,
					itemDefinition = CarouselCellModule,
					itemInputs = function(_, p5)
						-- upvalues: p4 (copy)
						return { label = `{p4.index}.{p5}` }
					end,
					getItemHeight = function(p5: number): number
						return p5 * 0.6
					end
				}
				t[p4.key] = config
				
				return config
			else
				return Entry
			end
		end,
		mounts = MountedKeysModule
	})
	local t1 = {}
	
	for i = 1, 121 do
		t1[i] = i
	end
	local config = {
		items = ItemListOfModule(t1),
		itemIdentity = function(_, p4): string
			return `grid-item-{p4}`
		end,
		itemDefinition = CarouselCellModule,
		itemInputs = function(_, p4)
			return { label = `Item {p4}` }
		end,
		getItemHeight = function(p4: number): number
			return p4 * 0.6
		end,
		revealRows = RevealRows
	}
	local CollectionGridModuleResult = CollectionGridModule(p1, SignalsModule.createComputed(function()
		-- upvalues: config (copy)
		return config
	end))
	local SignalMapModule = CreateSignalMapModule({})
	
	local function onSeen(p4)
		-- upvalues: SignalMapModule (copy)
		SignalMapModule.update(function(List)
			-- upvalues: p4 (copy)
			for _, value in p4 do
				table.insert(List, value)
			end
		end)
	end
	
	local function pageScroller(p5)
		-- upvalues: p1 (copy)
		local Page = p1.page
		
		return if Page == nil then nil else Page.scrollStore.getScrollingFrame(p5)
	end
	
	local AttachImpressionsModuleResult = AttachImpressionsModule({
		scope = p1.scope,
		whileAttached = p1.whileAttached,
		isEntryActive = p1.isEntryActive
	}, {
		debugName = "MockListPage.Rows",
		entryKey = p1.entryKey,
		contentBounds = p1.chromeLayout.getContentBounds,
		paneBounds = p1.paneBounds
	}, {
		dataVersion = "static",
		visibilityObserver = "none",
		impressionsTag = function(): string
			return "MockListPageRows"
		end,
		isTracking = function(): boolean
			return true
		end,
		area = function(): string
			return "frameClipped"
		end,
		container = pageScroller,
		scroller = pageScroller,
		requests = if p1.page == nil then CreatePulseModule().pulse else p1.page.scrollStore.scrollChanged,
		send = function()
			-- upvalues: onSeen (copy)
			return onSeen
		end
	})
	
	local function _(Index, p5)
		-- upvalues: AttachImpressionsModuleResult (copy)
		return {
			stamp = AttachImpressionsModuleResult.stamp(p5),
			index = Index
		}
	end
	
	return {
		headerActions = nil,
		headerTitle = nil,
		content = nil,
		listOverscan = nil,
		listItems = SignalsModule.createComputed(function(p5)
			-- upvalues: Children (copy), Computed (copy), AttachImpressionsModuleResult (copy), CollectionGridModuleResult (copy)
			local ViewModels = {}
			
			for _, value in Children(p5) do
				ViewModels[value.identity] = value.viewModel
			end
			local List = {}
			
			for _, value1 in Computed(p5) do
				local ViewModel = ViewModels[value1.key]
				
				if value1.kind == "carousel" and ViewModel ~= nil then
					List[value1.index] = {
						kind = "carousel",
						estimatedHeight = 240,
						key = value1.key,
						view = {
							index = value1.index,
							carousel = ViewModel,
							impressions = {
								stamp = AttachImpressionsModuleResult.stamp(p5),
								index = value1.index
							}
						}
					}
				else
					List[value1.index] = {
						kind = "text",
						estimatedHeight = 56,
						key = value1.key,
						view = {
							index = value1.index,
							text = `Row {value1.index}`,
							impressions = {
								stamp = AttachImpressionsModuleResult.stamp(p5),
								index = value1.index
							}
						}
					}
				end
			end
			for i, value2 in CollectionGridModuleResult.listItems(p5) do
				table.insert(List, 3 + i, value2)
			end
			return List
		end),
		listMounts = MountedKeysModule,
		seenRows = SignalMapModule.get,
		onEndReached = function()
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(Signal(false) + 50)
		end
	}
end