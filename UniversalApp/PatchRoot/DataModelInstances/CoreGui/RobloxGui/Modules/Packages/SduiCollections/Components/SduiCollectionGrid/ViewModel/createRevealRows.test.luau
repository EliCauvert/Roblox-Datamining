local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateRevealRowsModule = require(script.Parent.createRevealRows)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function context(p1)
	local config = {
		sduiContext = { dataUpdatedTimestamp = 5 },
		initialFeedVisibleRows = p1.initialFeedVisibleRows,
		visibleRowsPerReveal = p1.visibleRowsPerReveal,
		startRow = p1.startRow,
		revealRowsComponent = p1.revealRowsComponent,
		entryLayout = if p1.entryLayout == false then nil else { setOccupiedRows = function() end }
	}
	
	return {
		inputs = function()
			-- upvalues: config (copy)
			return config
		end,
		peekInputs = function()
			-- upvalues: config (copy)
			return config
		end
	}
end

DescribeFunction("createRevealRows", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), CreateRevealRowsModule (copy), context (copy), ExpectFunction (copy)
	ItFunction("SHOULD create and read no reactive node (lua-apps: 0)", function()
		-- upvalues: CountNodesModule (upval), CreateRevealRowsModule (upval), context (upval), ExpectFunction (upval)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: CreateRevealRowsModule (upval), context (upval)
			local RevealRowsModule = CreateRevealRowsModule((context({
				initialFeedVisibleRows = 3,
				visibleRowsPerReveal = 2,
				startRow = 1,
				revealRowsComponent = {}
			})))
			RevealRowsModule.revealRows(false)
			RevealRowsModule.revealConfigured(false)
			RevealRowsModule.hasRevealRowsConfig(false)
			RevealRowsModule.isFeedThresholdInvalid(false)
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	ItFunction("SHOULD give the grid its reveal config only when configured and the feed threshold holds", function()
		-- upvalues: CreateRevealRowsModule (upval), context (upval), ExpectFunction (upval)
		ExpectFunction(CreateRevealRowsModule((context({
			initialFeedVisibleRows = 3,
			visibleRowsPerReveal = 2,
			startRow = 2,
			revealRowsComponent = {}
		}))).revealRows(false)).toEqual({ initialRows = 2, rowsPerReveal = 2, resetKey = "3|2|2|5" })
		local RevealRowsModule = CreateRevealRowsModule((context({ startRow = 1 })))
		ExpectFunction(RevealRowsModule.revealRows(false)).toBe(nil)
		ExpectFunction(RevealRowsModule.revealConfigured(false)).toBe(false)
		local RevealRowsModule1 = CreateRevealRowsModule((context({
			initialFeedVisibleRows = 1,
			visibleRowsPerReveal = 2,
			startRow = 4,
			revealRowsComponent = {}
		})))
		ExpectFunction(RevealRowsModule1.isFeedThresholdInvalid(false)).toBe(true)
		ExpectFunction(RevealRowsModule1.revealRows(false)).toBe(nil)
	end)
	ItFunction("SHOULD NOT configure reveal WHEN the entry has no layout output (lua-apps :617)", function()
		-- upvalues: CreateRevealRowsModule (upval), context (upval), ExpectFunction (upval)
		local RevealRowsModule = CreateRevealRowsModule((context({
			initialFeedVisibleRows = 3,
			visibleRowsPerReveal = 2,
			startRow = 1,
			entryLayout = false,
			revealRowsComponent = {}
		})))
		ExpectFunction(RevealRowsModule.revealConfigured(false)).toBe(false)
		ExpectFunction(RevealRowsModule.revealRows(false)).toBe(nil)
	end)
end)