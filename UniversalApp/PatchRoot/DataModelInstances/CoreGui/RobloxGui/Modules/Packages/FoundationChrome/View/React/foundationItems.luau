local IconName = require(script:FindFirstAncestor("FoundationChrome").Parent.Foundation).Enums.IconName

return function(List)
	-- upvalues: IconName (copy)
	local List1 = {}
	
	for _, value in List do
		local BadgeCount: number = value.badgeCount
		table.insert(List1, {
			id = value.id,
			text = value.text,
			icon = if value.icon == "" then "" else IconName[value.icon] or "",
			indicator = if BadgeCount == nil or BadgeCount <= 0 then nil else { value = BadgeCount }
		})
	end
	return List1
end