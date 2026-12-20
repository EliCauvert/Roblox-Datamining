local _ = script:FindFirstAncestor("SduiSharedContent").Parent

local function addMenuItemTelemetry(List)
	local List1 = {}
	
	for _, value in List do
		if typeof(value.id) == "string" and value.id ~= "" then
			table.insert(List1, value.id)
		end
	end
	local Joined = table.concat(List1, ",")
	local List2 = {}
	
	for _, value1 in List do
		local OnActivatedFunction = value1.onActivated
		
		if OnActivatedFunction and typeof(value1.id) == "string" and value1.id ~= "" then
			local Copy = table.clone(value1)
			
			function Copy.onActivated()
				-- upvalues: OnActivatedFunction (copy), value1 (copy), Joined (copy)
				OnActivatedFunction(nil, nil, { menuItemId = value1.id, availableMenuItemIds = Joined })
			end
			
			table.insert(List2, Copy)
		else
			table.insert(List2, value1)
		end
	end
	return List2
end

local function compact(List)
	local Count = 0
	
	for _ in List do
		Count += 1
	end
	if Count == #List then
		return List
	end
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, value)
	end
	return List1
end

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: addMenuItemTelemetry (copy), compact (copy)
		local PropsResult = p1.props(p2)
		local Items = PropsResult.items or {}
		local CompactResult = compact(if PropsResult.includeMenuItemTelemetry then addMenuItemTelemetry(Items) else Items)
		
		if #CompactResult == 0 then
			return nil
		else
			local HasLayoutOrder = PropsResult.layoutOrder ~= nil
			
			return {
				anchorPoint = if HasLayoutOrder then nil else PropsResult.anchorPoint or Vector2.new(0, 0),
				anchorPosition = if HasLayoutOrder then nil else PropsResult.position or UDim2.new(0, 0, 0, 0),
				menuItems = CompactResult,
				menu = PropsResult.menu,
				buttonVariant = PropsResult.buttonVariant,
				buttonIconSize = PropsResult.buttonSize,
				buttonIcon = PropsResult.buttonIcon,
				buttonIconBackgroundStyle = PropsResult.buttonIconBackgroundStyle,
				popoverAlign = PropsResult.popoverAlign,
				popoverSide = PropsResult.popoverSide,
				menuWidth = if PropsResult.menuWidth then PropsResult.menuWidth.X else nil,
				hasOverflowButton = PropsResult.hasOverflowButton == nil or PropsResult.hasOverflowButton,
				shouldShowAnchor = PropsResult.shouldShowAnchor == nil or PropsResult.shouldShowAnchor,
				isButtonCircular = PropsResult.buttonIsCircular,
				buttonTag = PropsResult.buttonTag,
				zIndex = PropsResult.zIndex,
				layoutOrder = PropsResult.layoutOrder
			}
		end
	end
})