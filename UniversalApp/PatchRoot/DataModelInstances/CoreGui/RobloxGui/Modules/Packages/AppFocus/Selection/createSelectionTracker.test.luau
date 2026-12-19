local JestGlobalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateSelectionTrackerModule = require(script.Parent.createSelectionTracker)

local function setup()
	local Count = 0
	local List = {}
	local v1 = nil
	
	return {
		service = {
			focusedGuiObject = {
				subscribe = function(_, p1)
					-- upvalues: Count (ref), List (copy)
					Count += 1
					table.insert(List, p1)
					
					return {
						unsubscribe = function()
							-- upvalues: Count (upval)
							Count -= 1
						end
					}
				end
			}
		},
		coreGui = {
			getSelection = function()
				-- upvalues: v1 (ref)
				return v1
			end
		},
		object = function()
			-- upvalues: Count (ref)
			return {
				FindFirstAncestorOfClass = function()
					return {}
				end,
				IsDescendantOf = function(): boolean
					return false
				end,
				AncestryChanged = {
					Connect = function()
						-- upvalues: Count (upval)
						Count += 1
						
						return { Disconnect = function() end }
					end
				}
			}
		end,
		live = function()
			-- upvalues: Count (ref)
			return Count
		end,
		select = function(ObjectResult)
			-- upvalues: v1 (ref), List (copy)
			v1 = ObjectResult
			
			for _, value in List do
				value(ObjectResult)
			end
		end
	}
end

DescribeFunction("createSelectionTracker cost", function()
	-- upvalues: ItFunction (copy), setup (copy), CreateSelectionTrackerModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold at most lua-apps' 10 subscriptions for a selection read by ten surfaces", function()
		-- upvalues: setup (upval), CreateSelectionTrackerModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local SelectionTrackerModule = CreateSelectionTrackerModule(SetupResult.coreGui, SetupResult.service)
		SetupResult.select(SetupResult.object())
		
		for _ = 1, 10 do
			SelectionTrackerModule.get()
			SelectionTrackerModule.onChanged(function() end)
		end
		SetupResult.select(SetupResult.object())
		SetupResult.select(SetupResult.object())
		ExpectFunction(SetupResult.live()).toBeLessThanOrEqual(10)
	end)
	ItFunction("SHOULD add at most lua-apps' 1 subscription per consumer when a consumer reads the selection", function()
		-- upvalues: setup (upval), CreateSelectionTrackerModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local SelectionTrackerModule = CreateSelectionTrackerModule(SetupResult.coreGui, SetupResult.service)
		SetupResult.select(SetupResult.object())
		local LiveResult = SetupResult.live()
		
		for _ = 1, 10 do
			SelectionTrackerModule.get()
			SelectionTrackerModule.onChanged(function() end)
			SelectionTrackerModule.onRemoved(function() end)
		end
		ExpectFunction(SetupResult.live() - LiveResult).toBeLessThanOrEqual(10)
	end)
end)