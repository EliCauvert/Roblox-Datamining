-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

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
		local T = {}
		local RowPayloadsByKey = {}
		
		local function getUniqueKey(Text): string --[[ Line: 59 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: T (copy)
			local Text1: string = Text
			local Count = 1
			while T[Text1] do
				Count += 1
				Text1 = Text .. "#" .. Count
			end
			T[Text1] = true
			
			return Text1
		end
		
		if Payload ~= nil then
			local T1 = {}
			T1.key = getUniqueKey("listHeader")
			T1.kind = Frozen.ListHeader
			T1.payload = Payload
			table.insert(List1, T1)
		end
		for Index, RenderInfo in List do
			local RecyclerKey = RenderInfo.recyclerKey or RenderInfo.key
			local Key: string = RecyclerKey
			local Count = 1
			while T[Key] do
				Count += 1
				Key = RecyclerKey .. "#" .. Count
			end
			T[Key] = true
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
			local T2 = {}
			T2.key = getUniqueKey("listFooter")
			T2.kind = Frozen.ListFooter
			T2.payload = Payload1
			table.insert(List1, T2)
		end
		return { items = List1, rowPayloadsByKey = RowPayloadsByKey }
	end
}