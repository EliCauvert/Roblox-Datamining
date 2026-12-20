local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping

local function RecycleProbeView(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0 })
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), GetSduiComponentViewsModule (copy), RecycleProbeView (copy), CreateViewModelParentModule (copy), CollectionItemSizeModule (copy), SduiCollectionGridModule (copy)
	local config = { starts = 0, ends = 0 }
	local Analytics = GetRuntimeHostFunction().analytics
	local LogEventFunction = Analytics.logEvent
	
	function Analytics.logEvent(p2, ...)
		-- upvalues: config (copy), LogEventFunction (copy)
		if p2.eventName == "gameDwellStart" then
			config.starts += 1
		elseif p2.eventName == "gameDwellEnd" then
			config.ends += 1
		end
		return LogEventFunction(p2, ...)
	end
	
	InstallTestEnvironmentModule()
	GetSduiNodeDefinitionsModule().register("RecycleProbe", function()
		-- upvalues: InputsMappingFunction (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "RecycleProbe",
					viewModel = function()
						return {}
					end
				},
				inputs = function()
					return {}
				end
			})
		}
	end)
	GetSduiComponentViewsModule().register("RecycleProbe", function()
		-- upvalues: RecycleProbeView (upval)
		return { component = RecycleProbeView }
	end)
	local ItemCount = if p1 then p1.itemCount else nil
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = "app",
		entryKey = "recycleFixture",
		attached = if p1 then p1.attached else nil
	})
	local RevealRowsComponent = {
		componentType = "RecycleProbe",
		props = {},
		analyticsContext = {}
	}
	local Items = {}
	
	for i = 1, ItemCount or 40 do
		table.insert(Items, {
			componentType = "RecycleProbe",
			props = {},
			analyticsData = { tileType = "Game", universeId = i },
			analyticsContext = { setLocalAnalyticsData = function() end }
		})
	end
	local config1 = {
		index = 1,
		dwellLoggingEnabled = true,
		initialFeedVisibleRows = 1,
		visibleRowsPerReveal = 1,
		startRow = 1,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		analyticsContext = {
			analyticsData = { collectionId = 7, collectionPosition = 1 }
		},
		componentConfig = {
			componentType = "CollectionGrid",
			props = {},
			analyticsContext = {}
		},
		items = Items,
		collectionItemSize = CollectionItemSizeModule.Small,
		itemHeightFromWidth = UDim.new(1, 0),
		entryLayout = { setOccupiedRows = function(_) end },
		revealRowsComponent = RevealRowsComponent
	}
	local Grid = ViewModelParentModule.createChild(SduiCollectionGridModule.definition, function()
		-- upvalues: config1 (copy)
		return config1
	end)(false)
	local GridResult = Grid.grid(false)
	
	return {
		entryRow = {
			key = "entry",
			view = {
				node = {
					component = function()
						-- upvalues: Grid (copy)
						return Grid
					end
				}
			}
		},
		grid = Grid,
		dispose = function()
			-- upvalues: Analytics (copy), LogEventFunction (copy), ViewModelParentModule2 (copy)
			Analytics.logEvent = LogEventFunction
			ViewModelParentModule2()
		end,
		advance = function()
			-- upvalues: GridResult (copy)
			GridResult.onRevealMore(false)
		end,
		state = function()
			-- upvalues: GridResult (copy), config (copy)
			return {
				shownRows = GridResult.shownRowCount(false),
				firstTile = GridResult.itemRecords(false).at(1),
				dwellStarts = config.starts,
				dwellEnds = config.ends
			}
		end
	}
end