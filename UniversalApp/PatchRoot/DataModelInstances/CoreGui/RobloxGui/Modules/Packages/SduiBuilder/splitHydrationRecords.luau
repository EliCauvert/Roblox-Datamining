local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local TryGetPathFromDataModule = require(Parent.Data.tryGetPathFromData)
local Frozen = table.freeze({})

local function keepWhole(List, WholeFields): boolean
	local Flag = false
	local Flag1 = nil
	
	for i, value in List do
		Flag1 = true
		
		for _, wholeField in WholeFields do
			if value[wholeField] == nil then
				Flag1 = false
				break
			end
		end
		if Flag1 then
			Flag = true
		else
			List[i] = nil
		end
	end
	return Flag
end

local function entry(p1, p2, p3, p4)
	-- upvalues: Frozen (copy)
	local ByFieldEntry = p1.byField[p2]
	local Store = p1.stores[if ByFieldEntry == nil then p1.unassigned else ByFieldEntry.store]
	local Store1 = Store.getStore()
	
	if p4 and Store.fetches then
		local AndFetchFields, AndFetchFields2 = Store1.getAndFetchFields(p3, if ByFieldEntry == nil then Frozen else ByFieldEntry.needs)
		
		return AndFetchFields, ByFieldEntry, AndFetchFields2
	else
		return Store1.get(p3), ByFieldEntry, false
	end
end

return {
	splitStore = function(Callback, Fetches, WholeFields)
		return {
			getStore = function()
				-- upvalues: Callback (copy)
				return (Callback())
			end,
			fetches = Fetches,
			wholeFields = WholeFields
		}
	end,
	write = function(p5, List, p6)
		-- upvalues: keepWhole (copy)
		local ByField = p5.byField
		local Unassigned = p5.unassigned
		local t = {}
		local t1 = {}
		
		for i, value in List do
			t[i] = {}
			t1[Unassigned] = t
			
			for i1, value1 in value do
				local ByFieldEntry = ByField[i1]
				local Unassigned1 = if ByFieldEntry == nil then Unassigned else ByFieldEntry.store
				local Field = if ByFieldEntry == nil then i1 else ByFieldEntry.field
				local Number = if ByFieldEntry ~= nil and ByFieldEntry.isNumber then tonumber(value1) else value1
				
				if Number ~= nil then
					local Entry = t1[Unassigned1]
					
					if Entry == nil then
						Entry = {}
						t1[Unassigned1] = Entry
					end
					local Entry1 = Entry[i]
					
					if Entry1 == nil then
						Entry1 = {}
						Entry[i] = Entry1
					end
					Entry1[Field] = Number
				end
			end
		end
		for i2, value2 in t1 do
			local Store = p5.stores[i2]
			local WholeFields = Store.wholeFields
			
			if WholeFields == nil or keepWhole(value2, WholeFields) then
				local Store1 = Store.getStore()
				
				if p6 then
					Store1.fillMany(value2)
				else
					Store1.updateMany(value2, false)
				end
			end
		end
	end,
	read = function(p7, Entry, p8, p9, p10)
		-- upvalues: entry (copy), TryGetPathFromDataModule (copy), DataStatus (copy)
		local Entry1 = Entry[2]
		local EntryResult, EntryResult2, EntryResult3 = entry(p7, Entry1, p8, p10)
		local Entry2 = if EntryResult2 == nil then Entry1 else EntryResult2.field
		local DataResult = EntryResult.data(p9)
		local StatusResult = EntryResult.status(p9)
		local DataResultEntry = if DataResult == nil then nil else DataResult[Entry2]
		
		if DataResultEntry ~= nil and #Entry > 2 then
			local _, TryGetPathFromDataModuleResult2 = TryGetPathFromDataModule(if type(DataResultEntry) == "table" then DataResultEntry else nil, Entry, 3)
			DataResultEntry = TryGetPathFromDataModuleResult2
		end
		if DataResultEntry == nil and EntryResult3 then
			return nil, DataStatus.NotReady
		else
			return DataResultEntry, StatusResult
		end
	end,
	readRecord = function(p7, p8, p9, p10, p11)
		-- upvalues: entry (copy)
		local EntryResult = entry(p7, p8, p9, p11)
		
		return EntryResult.data(p10), EntryResult.status(p10)
	end
}