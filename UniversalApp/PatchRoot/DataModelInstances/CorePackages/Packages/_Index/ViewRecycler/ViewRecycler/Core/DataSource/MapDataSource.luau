-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local CreateEventModule = require(ViewRecycler.Internal.createEvent)
local ReadDenseRangeModule = require(script.Parent.readDenseRange)

return function(p1, Callback)
	-- upvalues: CreateEventModule (copy), DataSourceChangeTypeModule (copy), ReadDenseRangeModule (copy)
	local T = {}
	local EventModule = CreateEventModule()
	local Count = 0
	local SubscribeResult = nil
	
	local function getItem(Index)
		-- upvalues: p1 (copy), Count (ref), Callback (copy), T (ref)
		local Item = p1.getItem(Index)
		
		if Count == 0 then
			return Callback(Item, Index)
		end
		local ItemKey = p1.getItemKey(Index)
		local Entry = T[ItemKey]
		
		if Entry == nil or Entry.input ~= Item or Entry.index ~= Index then
			local CallbackResult = Callback(Item, Index)
			T[ItemKey] = { input = Item, index = Index, output = CallbackResult }
			
			return CallbackResult
		else
			return Entry.output
		end
	end
	
	local function connectChild()
		-- upvalues: SubscribeResult (ref), p1 (copy), DataSourceChangeTypeModule (upval), T (ref), EventModule (copy)
		SubscribeResult = p1.subscribe(function(p2)
			-- upvalues: DataSourceChangeTypeModule (upval), T (upval), EventModule (upval)
			for _, Change in p2.changes do
				if Change.type == DataSourceChangeTypeModule.Reset then
					T = {}
					break
				else
					if Change.type == DataSourceChangeTypeModule.Update or Change.type == DataSourceChangeTypeModule.Remove then
						for _, Value in if Change.type == DataSourceChangeTypeModule.Update then Change.keys else Change.keys do
							T[Value] = nil
						end
					end
				end
			end
			EventModule.fire({
				changes = p2.changes,
				previousItemCount = p2.previousItemCount,
				itemCount = p2.itemCount
			})
		end)
	end
	
	return {
		getItemCount = p1.getItemCount,
		getItem = getItem,
		getItemKey = p1.getItemKey,
		getItems = function(p3, p4)
			-- upvalues: ReadDenseRangeModule (upval), p1 (copy), getItem (copy)
			return ReadDenseRangeModule(p1.getItemCount(), getItem, p3, p4)
		end,
		subscribe = function(p3)
			-- upvalues: Count (ref), T (ref), SubscribeResult (ref), p1 (copy), DataSourceChangeTypeModule (upval), EventModule (copy)
			if Count == 0 then
				T = {}
				SubscribeResult = p1.subscribe(function(p4)
					-- upvalues: DataSourceChangeTypeModule (upval), T (upval), EventModule (upval)
					for _, Change in p4.changes do
						if Change.type == DataSourceChangeTypeModule.Reset then
							T = {}
							break
						else
							if Change.type == DataSourceChangeTypeModule.Update or Change.type == DataSourceChangeTypeModule.Remove then
								for _, Value in if Change.type == DataSourceChangeTypeModule.Update then Change.keys else Change.keys do
									T[Value] = nil
								end
							end
						end
					end
					EventModule.fire({
						changes = p4.changes,
						previousItemCount = p4.previousItemCount,
						itemCount = p4.itemCount
					})
				end)
			end
			Count += 1
			local ConnectResult = EventModule.connect(p3)
			local Flag = true
			
			return function()
				-- upvalues: Flag (ref), ConnectResult (copy), Count (upval), SubscribeResult (upval), T (upval)
				if not Flag then return end
				Flag = false
				ConnectResult()
				Count -= 1
				
				if Count == 0 and SubscribeResult ~= nil then
					SubscribeResult()
					SubscribeResult = nil
					T = {}
				end
			end
		end
	}
end