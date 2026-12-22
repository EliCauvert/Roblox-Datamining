local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CollectionGridEntryModule = require(script.Parent.collectionGridEntry)
local OptionSelectorCollectionModule = require(Parent.SduiCollections.Components.OptionSelectorCollection)
local Ids = { "one", "two", "three" }

return function(p1)
	-- upvalues: CollectionGridEntryModule (copy), CreateViewModelParentModule (copy), Ids (copy), OptionSelectorCollectionModule (copy)
	local Attached = if p1 then p1.attached else nil
	local CollectionGridEntryModuleResult = CollectionGridEntryModule({ attached = Attached })
	local Grid = CollectionGridEntryModuleResult.grid
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = "app",
		entryKey = "recycleSelector",
		attached = Attached
	})
	local OptionItemConfigs = {}
	local OptionsData = {}
	
	for i, id in Ids do
		OptionItemConfigs[i] = {
			componentType = "RecycleProbe",
			props = {},
			analyticsData = { contentType = "Option", id = id },
			analyticsContext = { setLocalAnalyticsData = function() end }
		}
		OptionsData[i] = { id = id }
	end
	local config = {
		selectedOption = "one",
		itemHeight = 32,
		index = 1,
		startRow = 1,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		analyticsContext = {
			analyticsData = { collectionId = 8, collectionPosition = 1 }
		},
		componentConfig = {
			componentType = "OptionSelectorCollection",
			props = {},
			analyticsContext = {}
		},
		optionItemConfigs = OptionItemConfigs,
		optionsData = OptionsData,
		collectionComponent = {
			componentType = "CollectionGrid",
			status = function(): string
				return "ready"
			end,
			component = function()
				-- upvalues: Grid (copy)
				return Grid
			end
		}
	}
	local Selector = ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, function()
		-- upvalues: config (copy)
		return config
	end)(false)
	
	return {
		entryRow = {
			key = "entry",
			view = {
				node = {
					component = function()
						-- upvalues: Selector (copy)
						return Selector
					end
				}
			}
		},
		selector = Selector,
		dispose = function()
			-- upvalues: ViewModelParentModule2 (copy), CollectionGridEntryModuleResult (copy)
			ViewModelParentModule2()
			CollectionGridEntryModuleResult.dispose()
		end,
		advance = CollectionGridEntryModuleResult.advance,
		state = CollectionGridEntryModuleResult.state
	}
end