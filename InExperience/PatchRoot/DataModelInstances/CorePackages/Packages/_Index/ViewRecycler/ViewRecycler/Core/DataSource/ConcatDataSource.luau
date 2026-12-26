-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local KeyUtilsModule = require(script.Parent.KeyUtils)
local TranslatedDataSourceModule = require(script.Parent.TranslatedDataSource)

return function(...)
	-- upvalues: TranslatedDataSourceModule (copy), KeyUtilsModule (copy), DataSourceChangeTypeModule (copy)
	local List = { ... }
	
	local function resolve(p1)
		-- upvalues: List (copy)
		for _, Value in List do
			if p1 <= Value.getItemCount() then
				return Value, p1
			end
			p1 -= Value.getItemCount()
		end
		error("DataSource.concat: index out of range")
	end
	
	local TranslatedDataSourceModuleResult = TranslatedDataSourceModule(function(): number
		-- upvalues: List (copy)
		local NewItemCount = 0
		
		for _, Value in List do
			NewItemCount += Value.getItemCount()
		end
		return NewItemCount
	end, function(p2)
		-- upvalues: resolve (copy)
		local ResolveResult, ResolveResult2 = resolve(p2)
		
		return ResolveResult.getItem(ResolveResult2)
	end, function(p2)
		-- upvalues: resolve (copy)
		local ResolveResult, ResolveResult2 = resolve(p2)
		
		return ResolveResult.getItemKey(ResolveResult2)
	end, function(Callback)
		-- upvalues: List (copy), KeyUtilsModule (upval), DataSourceChangeTypeModule (upval)
		local T = {}
		
		for i1, Value in List do
			local Buffer = table.create(Value.getItemCount())
			
			for i = 1, Value.getItemCount() do
				Buffer[i] = Value.getItemKey(i)
			end
			T[i1] = Buffer
		end
		local function collectAllKeys()
			-- upvalues: T (copy)
			local List = {}
			
			for _, Value in T do
				for _, Value1 in Value do
					table.insert(List, Value1)
				end
			end
			return List
		end
		
		local function validateCurrentKeys() --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: KeyUtilsModule (upval), collectAllKeys (copy)
			KeyUtilsModule.validateUnique(collectAllKeys(), "DataSource.concat")
		end
		
		local SubscribeResults = {}
		
		for i, Value in List do
			table.insert(SubscribeResults, Value.subscribe(function(p2)
				-- upvalues: i (copy), T (copy), DataSourceChangeTypeModule (upval), collectAllKeys (copy), KeyUtilsModule (upval), Callback (copy), validateCurrentKeys (copy)
				local Total = 0
				
				for i1 = 1, i - 1 do
					Total += #T[i1]
				end
				local PreviousItemCount = 0
				
				for _, Value in T do
					PreviousItemCount += #Value
				end
				local Entry = T[i]
				local List = {}
				
				for _, Change in p2.changes do
					if Change.type == DataSourceChangeTypeModule.Insert then
						for i2, Key in Change.keys do
							table.insert(Entry, Change.index + i2 - 1, Key)
						end
						table.insert(List, {
							type = DataSourceChangeTypeModule.Insert,
							index = Total + Change.index,
							keys = table.clone(Change.keys)
						})
					elseif Change.type == DataSourceChangeTypeModule.Remove then
						for _ = 1, #Change.keys do
							table.remove(Entry, Change.index)
						end
						table.insert(List, {
							type = DataSourceChangeTypeModule.Remove,
							index = Total + Change.index,
							keys = table.clone(Change.keys)
						})
					else
						if Change.type == DataSourceChangeTypeModule.Update then
							table.insert(List, {
								type = DataSourceChangeTypeModule.Update,
								keys = table.clone(Change.keys)
							})
						elseif Change.type == DataSourceChangeTypeModule.Move then
							table.insert(Entry, Change.toIndex, (table.remove(Entry, Change.fromIndex)))
							table.insert(List, {
								type = DataSourceChangeTypeModule.Move,
								fromIndex = Total + Change.fromIndex,
								toIndex = Total + Change.toIndex,
								key = Change.key
							})
						elseif Change.type == DataSourceChangeTypeModule.Reorder then
							T[i] = table.clone(Change.keys)
							Entry = T[i]
							table.insert(List, {
								type = DataSourceChangeTypeModule.Reorder,
								keys = collectAllKeys()
							})
						elseif Change.type == DataSourceChangeTypeModule.Reset then
							T[i] = table.clone(Change.keys)
							Entry = T[i]
							table.insert(List, {
								type = DataSourceChangeTypeModule.Reset,
								keys = collectAllKeys()
							})
						end
					end
				end
				validateCurrentKeys()
				Callback({
					changes = List,
					previousItemCount = PreviousItemCount,
					itemCount = #collectAllKeys()
				})
			end))
		end
		return function()
			-- upvalues: SubscribeResults (copy)
			for _, SubscribeResult in SubscribeResults do
				SubscribeResult()
			end
		end
	end)
	local ItemKeys = {}
	
	for i = 1, TranslatedDataSourceModuleResult.getItemCount() do
		ItemKeys[i] = TranslatedDataSourceModuleResult.getItemKey(i)
	end
	KeyUtilsModule.validateUnique(ItemKeys, "DataSource.concat")
	
	return TranslatedDataSourceModuleResult
end