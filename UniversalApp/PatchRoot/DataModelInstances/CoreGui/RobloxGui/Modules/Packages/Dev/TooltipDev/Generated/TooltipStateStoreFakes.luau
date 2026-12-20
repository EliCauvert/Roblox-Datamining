local Parent = script:FindFirstAncestor("TooltipDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	TooltipAnchors = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Tooltip.Generated.StateStores.TooltipAnchorsStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			if Text ~= "entries" then
				CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
			end
		end
		if p1 ~= nil and p1.entries ~= nil then
			local Entries = p1.entries
			CreateResult.entriesMap.update(function(p3)
				-- upvalues: Entries (copy)
				for i, entry in Entries do
					p3[i] = entry
				end
			end)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end
})