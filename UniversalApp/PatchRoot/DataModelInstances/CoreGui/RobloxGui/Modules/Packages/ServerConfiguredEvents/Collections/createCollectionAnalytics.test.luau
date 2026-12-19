local JestGlobalsModule = require(script:FindFirstAncestor("ServerConfiguredEvents").Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local CreateCollectionAnalyticsModule = require(script.Parent.createCollectionAnalytics)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = { logger = { reportError = Jest.fn() } }
	}
end

DescribeFunction("createCollectionAnalytics", function()
	-- upvalues: ItFunction (copy), createSduiContext (copy), CreateCollectionAnalyticsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD build the collection data and hand children getCollectionData", function()
		-- upvalues: createSduiContext (upval), CreateCollectionAnalyticsModule (upval), ExpectFunction (upval)
		local SduiContext = createSduiContext()
		local config = {
			analyticsData = {
				collectionId = 12,
				collectionPosition = 2,
				contentType = "Game"
			},
			ancestorAnalyticsData = {}
		}
		
		local function _(p1)
			return function()
				-- upvalues: p1 (copy)
				return p1
			end
		end
		
		local config1 = {
			__isClientBinding = true,
			componentType = "CollectionCarousel"
		}
		
		local function ComponentConfig()
			-- upvalues: config1 (copy)
			return config1
		end
		
		local v1 = 0
		
		local function Index()
			-- upvalues: v1 (copy)
			return v1
		end
		
		local v2 = nil
		
		local function DebugName()
			-- upvalues: v2 (copy)
			return v2
		end
		
		local v3 = 1
		
		local function StartRow()
			-- upvalues: v3 (copy)
			return v3
		end
		
		local v4 = 5
		
		local function ItemsPerRow()
			-- upvalues: v4 (copy)
			return v4
		end
		
		local v5 = 5
		local CollectionAnalyticsModule = CreateCollectionAnalyticsModule({
			sduiContext = function()
				-- upvalues: SduiContext (copy)
				return SduiContext
			end,
			analyticsContext = function()
				-- upvalues: config (copy)
				return config
			end,
			componentConfig = ComponentConfig,
			index = Index,
			debugName = DebugName,
			startRow = StartRow,
			itemsPerRow = ItemsPerRow,
			totalNumberOfItems = function()
				-- upvalues: v5 (copy)
				return v5
			end
		})
		local CollectionAnalyticsContextResult = CollectionAnalyticsModule.collectionAnalyticsContext(false)
		local Current = CollectionAnalyticsModule.collectionAnalyticsDataRef.current
		ExpectFunction(Current.collectionId).toBe(12)
		ExpectFunction(Current.itemsPerRow).toBe(5)
		ExpectFunction(Current.totalNumberOfItems).toBe(5)
		ExpectFunction(Current.startRowNumber).toBe(1)
		ExpectFunction(Current.collectionComponentType).toBe("CollectionCarousel")
		ExpectFunction(CollectionAnalyticsContextResult:getCollectionData()).toBe(Current)
		ExpectFunction(CollectionAnalyticsContextResult.analyticsData).toBe(config.analyticsData)
		ExpectFunction(config:getCollectionData()).toBe(Current)
	end)
end)