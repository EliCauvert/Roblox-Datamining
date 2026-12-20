local function itemCarousels(p1)
	local t = {}
	
	for i, value in p1.page_entries[1].input_data.kind.value.entry_map do
		local Kind = value.input_data.kind
		
		if Kind.type == "experience_carousel" and #Kind.value.universe_items > 0 then
			t[i] = Kind.value
		end
	end
	return t
end

return {
	feedOf = function(p2)
		return p2.page_entries[1].input_data.kind.value
	end,
	itemCarousels = itemCarousels,
	firstCarouselTitle = function(p2)
		-- upvalues: itemCarousels (copy)
		local ItemCarouselsResult = itemCarousels(p2)
		
		for _, value in p2.page_entries[1].input_data.kind.value.entry_order do
			if ItemCarouselsResult[value] ~= nil then
				return ItemCarouselsResult[value].title
			end
		end
		error("the recording has no carousel with items")
	end
}