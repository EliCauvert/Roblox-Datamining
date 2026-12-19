local JestGlobalsModule = require(script:FindFirstAncestor("SduiRenderer").Parent.Dev.JestGlobals)
local SduiNodeChildrenModule = require(script.Parent.sduiNodeChildren)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function fakeNode(List)
	local config = {
		component = function()
			return nil
		end,
		slots = function()
			return {}
		end,
		slotLists = function()
			return {}
		end,
		nestedProps = function()
			return {}
		end,
		listProps = function()
			return {}
		end,
		nested = function()
			return nil
		end,
		lists = function()
			return nil
		end
	}
	
	for i, value in List do
		config[i] = value
	end
	return config
end

DescribeFunction("sduiNodeChildren.defaultFocusTargets", function()
	-- upvalues: ItFunction (copy), fakeNode (copy), ExpectFunction (copy), SduiNodeChildrenModule (copy)
	ItFunction("SHOULD give a mapping's component the focus", function()
		-- upvalues: fakeNode (upval), ExpectFunction (upval), SduiNodeChildrenModule (upval)
		local ViewModel = { name = "component" }
		ExpectFunction(SduiNodeChildrenModule.defaultFocusTargets(fakeNode({
			component = function()
				-- upvalues: ViewModel (copy)
				return ViewModel
			end
		}), true, false, false)).toEqual({ { viewModel = ViewModel } })
	end)
	ItFunction("SHOULD give a view-only mapping's slot and slot-list nodes the focus, in name order", function()
		-- upvalues: fakeNode (upval), ExpectFunction (upval), SduiNodeChildrenModule (upval)
		local ViewModel = { name = "first" }
		local ViewModel1 = { name = "second" }
		local ViewModel2 = { name = "listed" }
		ExpectFunction(SduiNodeChildrenModule.defaultFocusTargets(fakeNode({
			slots = function()
				-- upvalues: ViewModel1 (copy), ViewModel (copy)
				return { b = ViewModel1, a = ViewModel }
			end,
			slotLists = function()
				-- upvalues: ViewModel2 (copy)
				return { items = { x = ViewModel2 } }
			end
		}), true, false, true)).toEqual({
			{ viewModel = ViewModel },
			{ viewModel = ViewModel1 },
			{ viewModel = ViewModel2 }
		})
	end)
	ItFunction("SHOULD give a slot list's nodes the focus by list position, not by identity string", function()
		-- upvalues: fakeNode (upval), SduiNodeChildrenModule (upval), ExpectFunction (upval)
		local Items = {}
		local t = {}
		
		for i = 1, 12 do
			t[i] = { name = `item{i}` }
			Items[`items_{i}_Tile`] = t[i]
		end
		local DefaultFocusTargetsResult = SduiNodeChildrenModule.defaultFocusTargets(fakeNode({
			slotLists = function()
				-- upvalues: Items (copy)
				return { items = Items }
			end
		}), true, false, true)
		ExpectFunction(#DefaultFocusTargetsResult).toBe(12)
		
		for i1 = 1, 12 do
			ExpectFunction(DefaultFocusTargetsResult[i1].viewModel).toBe(t[i1])
		end
	end)
	ItFunction("SHOULD order a slot list by position WHEN the slot name differs from the prop name", function()
		-- upvalues: fakeNode (upval), SduiNodeChildrenModule (upval), ExpectFunction (upval)
		local Items = {}
		local t = {}
		
		for i = 1, 12 do
			t[i] = { name = `item{i}` }
			Items[`children_{i}_Tile`] = t[i]
		end
		local DefaultFocusTargetsResult = SduiNodeChildrenModule.defaultFocusTargets(fakeNode({
			slotLists = function()
				-- upvalues: Items (copy)
				return { items = Items }
			end
		}), true, false, true)
		
		for i1 = 1, 12 do
			ExpectFunction(DefaultFocusTargetsResult[i1].viewModel).toBe(t[i1])
		end
	end)
end)