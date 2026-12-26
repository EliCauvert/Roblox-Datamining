-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local TranslatedDataSourceModule = require(script.Parent.TranslatedDataSource)

local function reversedKeys(Keys) --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
	local Buffer = table.create(#Keys)
	
	for i, Key in Keys do
		Buffer[#Keys - i + 1] = Key
	end
	return Buffer
end

return function(p1)
	-- upvalues: TranslatedDataSourceModule (copy), DataSourceChangeTypeModule (copy), reversedKeys (copy)
	return TranslatedDataSourceModule(p1.getItemCount, function(p2)
		-- upvalues: p1 (copy)
		return p1.getItem(p1.getItemCount() - p2 + 1)
	end, function(p2)
		-- upvalues: p1 (copy)
		return p1.getItemKey(p1.getItemCount() - p2 + 1)
	end, function(Callback)
		-- upvalues: p1 (copy), DataSourceChangeTypeModule (upval), reversedKeys (upval)
		return p1.subscribe(function(p2)
			-- upvalues: DataSourceChangeTypeModule (upval), Callback (copy), reversedKeys (upval)
			local PreviousItemCount = p2.previousItemCount
			local List = {}
			
			for _, Change in p2.changes do
				if Change.type == DataSourceChangeTypeModule.Insert then
					local Data = {
						type = DataSourceChangeTypeModule.Insert,
						index = PreviousItemCount - Change.index + 2
					}
					local Keys = Change.keys
					Data.keys = reversedKeys(Keys)
					table.insert(List, Data)
					PreviousItemCount += #Change.keys
				elseif Change.type == DataSourceChangeTypeModule.Remove then
					local Data = {
						type = DataSourceChangeTypeModule.Remove,
						index = PreviousItemCount - Change.index - #Change.keys + 2
					}
					local Keys = Change.keys
					Data.keys = reversedKeys(Keys)
					table.insert(List, Data)
					PreviousItemCount -= #Change.keys
				else
					if Change.type == DataSourceChangeTypeModule.Update then
						table.insert(List, {
							type = DataSourceChangeTypeModule.Update,
							keys = table.clone(Change.keys)
						})
					elseif Change.type == DataSourceChangeTypeModule.Move then
						table.insert(List, {
							type = DataSourceChangeTypeModule.Move,
							fromIndex = PreviousItemCount - Change.fromIndex + 1,
							toIndex = PreviousItemCount - Change.toIndex + 1,
							key = Change.key
						})
					elseif Change.type == DataSourceChangeTypeModule.Reorder then
						local Keys = Change.keys
						table.insert(List, {
							type = DataSourceChangeTypeModule.Reorder,
							keys = reversedKeys(Keys)
						})
					elseif Change.type == DataSourceChangeTypeModule.Reset then
						local Keys = Change.keys
						local Buffer = table.create(#Keys)
						
						for i, Key in Keys do
							Buffer[#Keys - i + 1] = Key
						end
						table.insert(List, { type = DataSourceChangeTypeModule.Reset, keys = Buffer })
						PreviousItemCount = #Buffer
					end
				end
			end
			Callback({
				changes = List,
				previousItemCount = p2.previousItemCount,
				itemCount = p2.itemCount
			})
		end)
	end)
end