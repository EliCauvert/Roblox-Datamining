local HttpService = game:GetService("HttpService")

return function(Input, p1)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(Input)
	local PageEntries = Data.page_entries or Data.pageEntries
	local PageEntry = if type(PageEntries) == "table" and type(PageEntries[1]) == "table" then PageEntries[1].page_entry or PageEntries[1].pageEntry else nil
	local Identifier = if type(PageEntry) == "table" then PageEntry.identifier else nil
	
	if Identifier == nil or Identifier == "" then
		return nil, nil
	else
		return Identifier, p1 or PageEntry.surfacing
	end
end