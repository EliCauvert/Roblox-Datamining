local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local BuildFeedItemsModule = require(script:FindFirstAncestor("SduiVerticalFeed").buildFeedItems)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(IsContinuingPreviousSection)
	return {
		componentType = "Item",
		isContinuingPreviousSection = IsContinuingPreviousSection
	}
end

local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RenderFeedRowsModule = require(script.Parent.renderFeedRows)

local function tablesReachableFrom(Key, p1): number
	-- upvalues: tablesReachableFrom (copy)
	if typeof(Key) ~= "table" or p1[Key] then
		return 0
	end
	p1[Key] = true
	local Total = 1
	
	for i, value in Key do
		Total += tablesReachableFrom(i, p1) + tablesReachableFrom(value, p1)
	end
	return Total
end

DescribeFunction("buildFeedItems cost per config", function()
	-- upvalues: ItFunction (copy), BuildFeedItemsModule (copy), tablesReachableFrom (copy), ExpectFunction (copy), RenderFeedRowsModule (copy)
	ItFunction("SHOULD build no more tables and elements per config than lua-apps does", function()
		-- upvalues: BuildFeedItemsModule (upval), tablesReachableFrom (upval), ExpectFunction (upval), RenderFeedRowsModule (upval)
		local v1 = (function(p2)
			-- upvalues: BuildFeedItemsModule (upval)
			local Configs = {}
			
			for _ = 1, p2 do
				table.insert(Configs, {
					componentType = "Item",
					isContinuingPreviousSection = nil
				})
			end
			return BuildFeedItemsModule({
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
			})
		end)(5)
		local t = {}
		
		for _, value in v1 do
			t[value.config] = true
		end
		local Total = 0
		
		for _, value1 in v1 do
			Total += tablesReachableFrom(value1, t)
		end
		ExpectFunction(Total).toBeGreaterThan(0)
		ExpectFunction(Total / #v1).toBeLessThanOrEqual(4)
		local List = {}
		
		for i = 1, #v1 do
			table.insert(List, { spacingAfter = 8, key = `row{i}`, layoutOrder = i * 2 })
		end
		local function elementsIn(Children): number
			-- upvalues: elementsIn (copy)
			if typeof(Children) ~= "table" then
				return 0
			end
			if Children["$$typeof"] ~= nil then
				return elementsIn(if Children.props == nil then nil else Children.props.children) + 1
			end
			local Total = 0
			
			for _, child in Children do
				Total += elementsIn(child)
			end
			return Total
		end
		
		local ElementsInResult: number = elementsIn(RenderFeedRowsModule(List))
		ExpectFunction(ElementsInResult).toBeGreaterThan(0)
		ExpectFunction(ElementsInResult / #List).toBeLessThanOrEqual(2)
	end)
end)
DescribeFunction("SduiEntryFrame cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), TypedReactModule (copy), CountNodesModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD make no signal, computed or subscription and at most lua-apps' 1 effect per mounted row", function()
		-- upvalues: Callback (upval), Parent (upval), TypedReactModule (upval), CountNodesModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		Callback()
		local SduiEntryFrameModule = require(Parent.SduiPage.View.React.SduiEntryFrame)
		local UseEffectFunction = TypedReactModule.useEffect
		local UseLayoutEffectFunction = TypedReactModule.useLayoutEffect
		local Count = 0
		
		function TypedReactModule.useEffect(...)
			-- upvalues: Count (ref), UseEffectFunction (copy)
			Count += 1
			
			return UseEffectFunction(...)
		end
		
		function TypedReactModule.useLayoutEffect(...)
			-- upvalues: Count (ref), UseLayoutEffectFunction (copy)
			Count += 1
			
			return UseLayoutEffectFunction(...)
		end
		
		local config = { signals = 0, computeds = 0, effects = 0 }
		local Success, Result = pcall(function()
			-- upvalues: config (ref), CountNodesModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiEntryFrameModule (copy)
			config = CountNodesModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiEntryFrameModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiEntryFrameModule, {
					row = {
						key = "row1",
						layoutOrder = 2,
						zIndex = 1,
						frameLayoutOrder = 2,
						frameZIndex = 1,
						ref = function() end
					}
				}))
			end)
		end)
		TypedReactModule.useEffect = UseEffectFunction
		TypedReactModule.useLayoutEffect = UseLayoutEffectFunction
		ReactTestingLibraryModule.cleanup()
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(config.signals).toBeLessThanOrEqual(0)
		ExpectFunction(config.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(config.effects).toBeLessThanOrEqual(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)