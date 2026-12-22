local _ = script:FindFirstAncestor("AppChrome").Parent

return function(p1, p2, p3, p4, p5, p6)
	local HeaderActions = if p4 then p4.headerActions or {} else {}
	
	local function _(p7)
		-- upvalues: p5 (copy)
		local IsVisibleFunction = p7.isVisible
		
		return IsVisibleFunction == nil or IsVisibleFunction(p5)
	end
	
	local List = {}
	local t = {}
	local Actions = p2.actions or {}
	for _, action in Actions do
		t[action.id] = true
	end
	local Actions1 = if p6 then p6.actions or {} else {}
	for _, action1 in Actions1 do
		if action1.icon == nil and not t[action1.id] then
			table.insert(List, { id = action1.id })
		end
	end
	local Actions2 = p2.actions or {}
	for _, action2 in Actions2 do
		table.insert(List, {
			id = action2.id,
			icon = action2.icon,
			binding = HeaderActions[action2.id]
		})
	end
	local HeaderOverridesResult = if p1.headerOverrides then p1.headerOverrides(p3, p5) else {}
	local v1 = nil
	for _, value in HeaderOverridesResult do
		if value.kind ~= "remove" then
			if value.action then
				local config = {
					id = value.action.id,
					icon = value.action.icon,
					binding = value.action
				}
				local Before = value.before or value.after
				v1 = #List + 1
				
				for i1, value1 in List do
					if value1.id == Before then
						v1 = if value.before then i1 else i1 + 1
						break
					end
				end
				table.insert(List, v1, config)
				continue
			end
			continue
		end
		for i = #List, 1, -1 do
			if List[i].id == value.id then
				table.remove(List, i)
			end
		end
	end
	local Ids = {}
	local Ids1 = {}
	local List1 = {}
	local IsActionAvailableFunction = p1.isActionAvailable
	local ActionContext = p1.actionContext
	local IsHasAppActions = p1.hasAppActions ~= false
	for _, value2 in List do
		if value2.icon == nil then
			table.insert(Ids1, value2.id)
			
			if IsHasAppActions and (IsActionAvailableFunction == nil or ActionContext == nil or IsActionAvailableFunction(value2.id, ActionContext, p5)) then
				table.insert(Ids, value2.id)
				table.insert(List1, { kind = "app", id = value2.id })
			end
		elseif value2.binding ~= nil then
			local IsVisibleFunction = value2.binding.isVisible
			
			if IsVisibleFunction == nil or IsVisibleFunction(p5) then
				table.insert(List1, {
					kind = "custom",
					id = value2.id,
					icon = value2.icon,
					onActivated = value2.binding.onActivated
				})
			end
		end
	end
	return Ids, List1, Ids1
end