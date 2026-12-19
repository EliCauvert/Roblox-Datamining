local JestGlobalsModule = require(script:FindFirstAncestor("SduiVerticalFeed").Parent.Dev.JestGlobals)
local BuildFeedItemsModule = require(script.Parent.buildFeedItems)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(IsContinuingPreviousSection)
	return {
		componentType = "Item",
		isContinuingPreviousSection = IsContinuingPreviousSection
	}
end

local function build(MaxConfigs)
	-- upvalues: BuildFeedItemsModule (copy)
	return BuildFeedItemsModule({
		debugName = "feed",
		componentType = "VerticalFeed",
		gapBetweenFeedItems = 12,
		gapAfterFirstFeedItem = 20,
		samePoolFeedItemGap = 4,
		configs = {
			{
				componentType = "Item",
				isContinuingPreviousSection = nil
			},
			{
				componentType = "Item",
				isContinuingPreviousSection = nil
			},
			{
				componentType = "Item",
				isContinuingPreviousSection = true
			},
			{
				componentType = "Item",
				isContinuingPreviousSection = nil
			},
			{
				componentType = "Item",
				isContinuingPreviousSection = nil
			}
		},
		sduiContext = {
			appPage = "Test",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		maxConfigs = MaxConfigs
	})
end

DescribeFunction("buildFeedItems item cap", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep every capped item exactly as the uncapped list has it, and append the revealed ones", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build(nil)
		ExpectFunction(#BuildResult).toBe(5)
		
		for i = 1, 5 do
			local BuildResult1 = build(i)
			ExpectFunction(#BuildResult1).toBe(i)
			
			for i1 = 1, i do
				ExpectFunction(BuildResult1[i1]).toEqual(BuildResult[i1])
			end
		end
	end)
end)
DescribeFunction("buildFeedItems keys", function()
	-- upvalues: BuildFeedItemsModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function keysOf(List)
		-- upvalues: BuildFeedItemsModule (upval)
		local Configs = {}
		
		for _, value in List do
			table.insert(Configs, {
				componentType = "Item",
				identifier = if value == false then nil else value
			})
		end
		local config = {
			debugName = "feed",
			componentType = "VerticalFeed",
			gapBetweenFeedItems = 12,
			gapAfterFirstFeedItem = 20,
			samePoolFeedItemGap = 4,
			configs = Configs,
			sduiContext = {
				appPage = "Test",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		}
		local Keys = {}
		
		for _, value1 in BuildFeedItemsModule(config) do
			table.insert(Keys, value1.key)
		end
		return Keys
	end
	
	ItFunction("SHOULD key an entry by its identifier whatever precedes it, by its index without one, and keep repeats distinct", function()
		-- upvalues: ExpectFunction (upval), keysOf (copy)
		ExpectFunction((keysOf({ "a", false, "b", "a" }))).toEqual({
			"VerticalFeed_a_Item",
			"VerticalFeed2_Item",
			"VerticalFeed_b_Item",
			"VerticalFeed_a_Item~2"
		})
		ExpectFunction((keysOf({ "b" }))).toEqual({ "VerticalFeed_b_Item" })
	end)
end)