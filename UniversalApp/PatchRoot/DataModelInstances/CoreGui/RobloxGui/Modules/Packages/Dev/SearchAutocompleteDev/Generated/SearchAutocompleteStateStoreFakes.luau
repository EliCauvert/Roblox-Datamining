local Parent = script:FindFirstAncestor("SearchAutocompleteDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	SearchConfirm = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.SearchAutocomplete.Generated.StateStores.SearchConfirmStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end
})