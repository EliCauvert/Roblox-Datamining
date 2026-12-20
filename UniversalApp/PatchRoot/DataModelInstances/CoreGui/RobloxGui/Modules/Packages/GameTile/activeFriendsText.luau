local _ = script:FindFirstAncestor("GameTile")

local function alphabeticalSort(A, B): boolean
	return if A.displayName then not B.displayName or A.displayName:lower() < B.displayName:lower() else false
end

return {
	sortFriends = function(List, p1)
		-- upvalues: alphabeticalSort (copy)
		local List1 = {}
		
		for _, UserId in List do
			local DisplayName = p1[UserId]
			
			if DisplayName then
				table.insert(List1, { userId = UserId, displayName = DisplayName })
			end
		end
		table.sort(List1, alphabeticalSort)
		
		return List1
	end,
	getDisplayText = function(p2, Separator: string, p3): string
		local DisplayNames = {}
		
		for i = 1, p3 do
			DisplayNames[i] = p2[i].displayName
		end
		return table.concat(DisplayNames, Separator)
	end,
	getFormattedText = function(Entry, p4: number, p5)
		if p4 == 0 then
			return nil
		end
		local TextFormatOne = if p4 == 1 then p5.textFormatOne elseif p4 == 2 then p5.textFormatTwo else p5.textFormatMany
		
		if TextFormatOne and TextFormatOne ~= "" then
			local DisplayName = if Entry[1] then Entry[1].displayName else nil
			
			return if DisplayName or not TextFormatOne:find("{name}", 1, true) then TextFormatOne:gsub("{(%w+)}", { name = DisplayName or "", count = tostring(p4 - 1) }) else nil
		else
			return nil
		end
	end
}