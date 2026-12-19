return table.freeze({
	isPlaceholderConfig = function(p1): boolean
		return p1.isPlaceholder == true
	end,
	realItemCount = function(p1): number
		for i = #p1, 1, -1 do
			if p1[i].isPlaceholder ~= true then
				return i
			end
		end
		return 0
	end
})