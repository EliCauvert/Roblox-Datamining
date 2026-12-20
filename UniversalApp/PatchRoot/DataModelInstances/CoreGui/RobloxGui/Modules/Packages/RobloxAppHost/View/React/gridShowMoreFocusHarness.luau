local function _(p1)
	local Match: string = string.match(p1.Text, "^Synthetic game (%d+)$") or string.match(p1.Text, "^Item (%d+)$")
	
	return if Match then tonumber(Match) else nil
end

local function itemNumber(Label)
	if Label:IsA("TextLabel") then
		local Match: string = string.match(Label.Text, "^Synthetic game (%d+)$") or string.match(Label.Text, "^Item (%d+)$")
		local Number = if Match then tonumber(Match) else nil
		
		if Number then
			return Number
		end
	end
	local Number = nil
	for _, Label1 in Label:GetDescendants() do
		if Label1:IsA("TextLabel") then
			local Match: string = string.match(Label1.Text, "^Synthetic game (%d+)$") or string.match(Label1.Text, "^Item (%d+)$")
			Number = if Match then tonumber(Match) else nil
			
			if Number then
				return Number
			end
		end
	end
	return nil
end

local function shown(GuiButton): boolean
	local Parent = GuiButton
	while Parent ~= nil and Parent:IsA("GuiObject") do
		if not Parent.Visible then
			return false
		end
		Parent = Parent.Parent
	end
	return true
end

return {
	itemNumber = itemNumber,
	lastShownItem = function(Object): number
		local Largest = 0
		
		for _, Label in Object:GetDescendants() do
			if Label:IsA("TextLabel") then
				local Match: string = string.match(Label.Text, "^Synthetic game (%d+)$") or string.match(Label.Text, "^Item (%d+)$")
				Largest = math.max(Largest, (if Match then tonumber(Match) else nil) or 0)
			end
		end
		return Largest
	end,
	itemDrawn = function(Object, Number): boolean
		-- upvalues: shown (copy)
		for _, Label in Object:GetDescendants() do
			if Label:IsA("TextLabel") then
				local Match: string = string.match(Label.Text, "^Synthetic game (%d+)$") or string.match(Label.Text, "^Item (%d+)$")
				
				if (if Match then tonumber(Match) else nil) == Number and shown(Label) then
					return true
				end
			end
		end
		return false
	end,
	drawnShowMore = function(Object)
		-- upvalues: shown (copy)
		local GuiButton = nil
		for _, descendant in Object:GetDescendants() do
			if descendant.Name == "ButtonOutline" then
				GuiButton = descendant:FindFirstChildWhichIsA("GuiButton", true)
				
				if GuiButton ~= nil and GuiButton:IsA("GuiButton") and shown(GuiButton) then
					return GuiButton
				end
			end
		end
		return nil
	end,
	describe = function(Label)
		-- upvalues: itemNumber (copy)
		if Label == nil then
			return "nil"
		else
			local ItemNumberResult = itemNumber(Label)
			
			return if ItemNumberResult then `tile {ItemNumberResult}` else Label:GetFullName()
		end
	end,
	poolBackedFeed = function(Input)
		local HttpService = game:GetService("HttpService")
		local Data = HttpService:JSONDecode(Input)
		
		for _, template in Data.templates do
			local VerticalFeed = template.template.verticalFeed
			local Options = (if VerticalFeed == nil then nil else VerticalFeed.props.feedItems.conditional.options) or {}
			for _, option in Options do
				local ComponentList = option.componentList
				ComponentList.poolConfig = { poolPath = "content_pools", entries = {} }
				
				for i, item in ComponentList.literal.items do
					item.identifier = `{item.robloxComponent}{i}`
				end
			end
		end
		return HttpService:JSONEncode(Data)
	end
}