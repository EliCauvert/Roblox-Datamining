-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FilterConfig = {
	sort = "sortEnumValue",
	filterSalesType = "filterSalesTypeEnumValue",
	filterCreators = "filterCreatorsTypeEnumValue",
	filterPrice = "filterPriceEnumValue",
	filterUnavailableItems = "filterUnavailableItemsEnumValue"
}

return function(Tbl)
	-- upvalues: FilterConfig (copy)
	if type(Tbl) ~= "table" then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for i, Value in FilterConfig do
		local Entry = Tbl[i]
		
		if Entry ~= nil then
			Copy[Value] = Entry
		end
	end
	return Copy
end