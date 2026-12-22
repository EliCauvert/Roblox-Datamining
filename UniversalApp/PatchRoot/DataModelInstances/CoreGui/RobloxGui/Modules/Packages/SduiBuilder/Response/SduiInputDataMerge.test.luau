local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiInputDataMergeModule = require(script.Parent.SduiInputDataMerge)
DescribeFunction("SduiInputDataMerge", function()
	-- upvalues: ItFunction (copy), SduiInputDataMergeModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD recurse into maps, append arrays and overwrite scalars by default, returning a new root", function()
		-- upvalues: SduiInputDataMergeModule (upval), ExpectFunction (upval)
		local config = {
			label = "old",
			entry_map = { sort_top = { items = { "a" } } }
		}
		local MergeResult = SduiInputDataMergeModule.merge(config, {
			label = "new",
			added = "value",
			entry_map = { sort_top = { items = { "b" } } }
		})
		ExpectFunction(MergeResult).never.toBe(config)
		ExpectFunction(MergeResult.label).toBe("new")
		ExpectFunction(MergeResult.added).toBe("value")
		ExpectFunction(MergeResult.entry_map.sort_top.items).toEqual({ "a", "b" })
	end)
	ItFunction("SHOULD apply the resolver's replace, merge and append per path", function()
		-- upvalues: SduiInputDataMergeModule (upval), ExpectFunction (upval)
		local List = {}
		local MergeResult = SduiInputDataMergeModule.merge({
			filters = { "a", "b" },
			config = { first = 1, second = 2 },
			items = { "x" }
		}, {
			filters = { "c" },
			config = { second = 3 },
			items = { "y" }
		}, function(Entry, p1, p2): string
			-- upvalues: List (copy)
			table.insert(List, { table.concat(Entry, "."), p1, p2 })
			
			return if Entry[1] == "filters" then "replace" elseif Entry[1] == "config" then "merge" else "append"
		end)
		ExpectFunction(MergeResult.filters).toEqual({ "c" })
		ExpectFunction(MergeResult.config).toEqual({ first = 1, second = 3 })
		ExpectFunction(MergeResult.items).toEqual({ "x", "y" })
		local t = {}
		
		for _, value in List do
			t[value[1]] = value
		end
		ExpectFunction(t.config[2]).toEqual({ second = 3 })
		ExpectFunction(t.config[3]).never.toBe(MergeResult.config)
		ExpectFunction(t.config[3]).toEqual({ first = 1, second = 2 })
	end)
	ItFunction("SHOULD share the tables a merge leaves unchanged and copy the ones it changes", function()
		-- upvalues: SduiInputDataMergeModule (upval), ExpectFunction (upval)
		local Kept = { title = "kept", items = { "a" } }
		local Changed = { title = "old" }
		local config = {
			entry_map = { kept = Kept, changed = Changed },
			order = { "kept", "changed" }
		}
		local MergeResult = SduiInputDataMergeModule.merge(config, {
			entry_map = {
				kept = { title = "kept" },
				changed = { title = "new" },
				added = { title = "added" }
			},
			order = { "added" }
		})
		local EntryMap = MergeResult.entry_map
		ExpectFunction(EntryMap.kept).toBe(Kept)
		ExpectFunction(EntryMap.changed).never.toBe(Changed)
		ExpectFunction(EntryMap.changed.title).toBe("new")
		ExpectFunction(Changed.title).toBe("old")
		ExpectFunction(EntryMap.added.title).toBe("added")
		ExpectFunction(MergeResult.order).toEqual({ "kept", "changed", "added" })
		ExpectFunction(config.order).toEqual({ "kept", "changed" })
	end)
	ItFunction("SHOULD fall back to the default merge when the resolver returns nil", function()
		-- upvalues: SduiInputDataMergeModule (upval), ExpectFunction (upval)
		ExpectFunction(SduiInputDataMergeModule.merge({ rows = { items = { 1 } } }, { rows = { items = { 2 } } }, function()
			return nil
		end).rows.items).toEqual({ 1, 2 })
	end)
end)