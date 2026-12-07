local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local _ = require(Parent.React)
local _ = require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
local _ = require(script.Parent.CatalogViewRecyclerTypes)
local Frozen = table.freeze({
	Row = "row",
	ListHeader = "listHeader",
	ListFooter = "listFooter"
})

return {
	LIST_HEADER_KEY = "listHeader",
	LIST_FOOTER_KEY = "listFooter",
	RowKind = Frozen,
	getOrganicRowKey = function(Entry, Text): string
		local Entry1 = Entry[1]
		
		return if Entry1 and Entry1.id ~= nil then "organicContentRow_" .. tostring(Entry1.type) .. ":" .. Entry1.id else "organicContentRow_" .. Text
	end,
	buildCatalogFeedItems = function(List, Payload, Payload1, p1)
		-- upvalues: Frozen (copy)
		local List1 = {}
		local t = {}
		local RowPayloadsByKey = {}
		
		local function _(Text): string
			-- upvalues: t (copy)
			local Text1: string = Text
			local Count = 1
			while t[Text1] do
				Count += 1
				Text1 = Text .. "#" .. Count
			end
			t[Text1] = true
			
			return Text1
		end
		
		if Payload ~= nil then
			local t1 = {}
			local Key = "listHeader"
			local Count = 1
			while t[Key] do
				Count += 1
				Key = "listHeader" .. "#" .. Count
			end
			t[Key] = true
			t1.key = Key
			t1.kind = Frozen.ListHeader
			t1.payload = Payload
			table.insert(List1, t1)
		end
		for Index, RenderInfo in List do
			local RecyclerKey = RenderInfo.recyclerKey or RenderInfo.key
			local Key: string = RecyclerKey
			local Count = 1
			while t[Key] do
				Count += 1
				Key = RecyclerKey .. "#" .. Count
			end
			t[Key] = true
			local RowPayloadsByKeyEntry = if p1 then p1.rowPayloadsByKey[Key] else nil
			local RowPayloadsByKeyEntry1 = if RowPayloadsByKeyEntry and RowPayloadsByKeyEntry.renderInfo == RenderInfo and RowPayloadsByKeyEntry.index == Index then RowPayloadsByKeyEntry else table.freeze({ renderInfo = RenderInfo, index = Index })
			RowPayloadsByKey[Key] = RowPayloadsByKeyEntry1
			table.insert(List1, {
				key = Key,
				kind = Frozen.Row,
				payload = RowPayloadsByKeyEntry1
			})
		end
		if Payload1 ~= nil then
			local t2 = {}
			local Key = "listFooter"
			local Count = 1
			while t[Key] do
				Count += 1
				Key = "listFooter" .. "#" .. Count
			end
			t[Key] = true
			t2.key = Key
			t2.kind = Frozen.ListFooter
			t2.payload = Payload1
			table.insert(List1, t2)
		end
		return { items = List1, rowPayloadsByKey = RowPayloadsByKey }
	end
}