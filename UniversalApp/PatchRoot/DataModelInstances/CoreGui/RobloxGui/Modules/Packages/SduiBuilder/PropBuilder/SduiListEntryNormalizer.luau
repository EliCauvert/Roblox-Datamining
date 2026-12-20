local _ = script:FindFirstAncestor("SduiBuilder").Parent

local function tryResolveTemplatePair(RobloxComponent, InlineComponent, p1)
	if InlineComponent ~= nil then
		return InlineComponent, true, nil
	end
	if RobloxComponent and RobloxComponent ~= "" then
		local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(RobloxComponent)
		
		if TemplateForRobloxComponent then
			return TemplateForRobloxComponent, false, RobloxComponent
		end
	end
	return nil, false, nil
end

local function resolveItemOverrides(List, p1)
	if List == nil then
		return nil
	end
	local Flag = false
	
	for _ in List do
		Flag = true
		break
	end
	if not Flag then
		return nil
	end
	local t = {}
	
	for i, value in List do
		local RobloxComponent = value.roblox_component
		local InlineComponent = value.inline_component
		local Template = nil
		local Flag1 = nil
		local RobloxComponent1 = nil
		
		if InlineComponent == nil then
			if RobloxComponent and RobloxComponent ~= "" then
				local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(RobloxComponent)
				
				if TemplateForRobloxComponent then
					Template = TemplateForRobloxComponent
					Flag1 = false
					RobloxComponent1 = RobloxComponent
				end
			end
			Template = nil
			Flag1 = false
			RobloxComponent1 = nil
		else
			Template = InlineComponent
			Flag1 = true
			RobloxComponent1 = nil
		end
		t[i] = {
			template = Template,
			isInline = Flag1,
			robloxComponent = RobloxComponent1,
			inputs = value.inputs,
			sortRankProp = value.sort_rank
		}
	end
	return t
end

local function _(p2, BoundEntry, p3, p4, p5, p6)
	local v1 = if typeof(p2) == "table" then p2 else nil
	local RobloxComponent = if v1 then v1.roblox_component else nil
	local InlineComponent = if v1 then v1.inline_component else nil
	local InlineComponent1 = nil
	local Flag = nil
	local v2 = nil
	repeat
		if InlineComponent ~= nil then
			InlineComponent1 = InlineComponent
			Flag = true
			v2 = nil
			break
		end
		if RobloxComponent and RobloxComponent ~= "" then
			local TemplateForRobloxComponent = p6.getTemplateForRobloxComponent(RobloxComponent)
			
			if TemplateForRobloxComponent then
				InlineComponent1 = TemplateForRobloxComponent
				Flag = false
				v2 = RobloxComponent
				break
			end
		end
		InlineComponent1 = nil
		Flag = false
		v2 = nil
	until true
	if InlineComponent1 then
		return InlineComponent1, Flag, v2
	elseif BoundEntry and BoundEntry.template then
		return BoundEntry.template, BoundEntry.isInline, BoundEntry.robloxComponent
	else
		return p3, p4, p5
	end
end

local _ = function(p2, p3)
	-- upvalues: tryResolveTemplatePair (copy)
	if p2 == nil then
		return nil, false, nil
	else
		return tryResolveTemplatePair(p2.roblox_component, p2.inline_component, p3)
	end
end

local function buildBoundEntry(Item, Identifier, p2, p3, p4, Inputs, SortRank, p5, p6, p7)
	local BoundEntry = if p5 and Identifier then p5[Identifier] else nil
	local Item1 = if typeof(Item) == "table" then Item else nil
	local RobloxComponent = if Item1 then Item1.roblox_component else nil
	local InlineComponent = if Item1 then Item1.inline_component else nil
	local InlineComponent1 = nil
	local Flag = nil
	local v1 = nil
	repeat
		if InlineComponent ~= nil then
			InlineComponent1 = InlineComponent
			Flag = true
			v1 = nil
			break
		end
		if RobloxComponent and RobloxComponent ~= "" then
			local TemplateForRobloxComponent = p6.getTemplateForRobloxComponent(RobloxComponent)
			
			if TemplateForRobloxComponent then
				InlineComponent1 = TemplateForRobloxComponent
				Flag = false
				v1 = RobloxComponent
				break
			end
		end
		InlineComponent1 = nil
		Flag = false
		v1 = nil
	until true
	local IsInline = nil
	local Template = nil
	local RobloxComponent1 = nil
	if InlineComponent1 then
		Template = InlineComponent1
		IsInline = Flag
		RobloxComponent1 = v1
	elseif BoundEntry and BoundEntry.template then
		Template = BoundEntry.template
		IsInline = BoundEntry.isInline
		RobloxComponent1 = BoundEntry.robloxComponent
	else
		Template = p2
		IsInline = p3
		RobloxComponent1 = p4
	end
	return {
		sourceMode = "data",
		item = Item,
		identifier = Identifier,
		inputs = BoundEntry and BoundEntry.inputs or Inputs,
		compiledInputs = if p7 == nil then nil elseif BoundEntry and BoundEntry.inputs and Identifier and p7.overrideInputs then p7.overrideInputs[Identifier] else p7.defaultInputs,
		template = Template,
		isInline = IsInline,
		robloxComponent = RobloxComponent1,
		sortRankProp = (if typeof(Item) == "table" then Item.sort_rank else nil) or (BoundEntry and BoundEntry.sortRankProp or SortRank)
	}
end

return {
	normalizeLiteralItems = function(Items, p2, p3, p4)
		local Inputs = if p2 then p2.inputs else nil
		local SortRank = if p2 then p2.sort_rank else nil
		local v1 = nil
		local Flag = nil
		local v2 = nil
		repeat
			if p2 == nil then
				v1 = nil
				Flag = false
				v2 = nil
				break
			end
			local RobloxComponent = p2.roblox_component
			local InlineComponent = p2.inline_component
			
			if InlineComponent ~= nil then
				v1 = InlineComponent
				Flag = true
				v2 = nil
				break
			end
			if RobloxComponent and RobloxComponent ~= "" then
				local TemplateForRobloxComponent = p3.getTemplateForRobloxComponent(RobloxComponent)
				
				if TemplateForRobloxComponent then
					v1 = TemplateForRobloxComponent
					Flag = false
					v2 = RobloxComponent
					break
				end
			end
			v1 = nil
			Flag = false
			v2 = nil
		until true
		local List = {}
		local TemplateForRobloxComponent = nil
		local RobloxComponent = nil
		local InlineComponent = nil
		
		for i, item in Items do
			local Identifier = item.identifier
			
			if Identifier == "" then
				Identifier = nil
			end
			local Item = if typeof(item) == "table" then item else nil
			RobloxComponent = if Item then Item.roblox_component else nil
			InlineComponent = if Item then Item.inline_component else nil
			local InlineComponent1 = nil
			local Flag1 = nil
			local v3 = nil
			repeat
				if InlineComponent ~= nil then
					InlineComponent1 = InlineComponent
					Flag1 = true
					v3 = nil
					break
				end
				if RobloxComponent and RobloxComponent ~= "" then
					TemplateForRobloxComponent = p3.getTemplateForRobloxComponent(RobloxComponent)
					
					if TemplateForRobloxComponent then
						InlineComponent1 = TemplateForRobloxComponent
						Flag1 = false
						v3 = RobloxComponent
						break
					end
				end
				InlineComponent1 = nil
				Flag1 = false
				v3 = nil
			until true
			local IsInline = nil
			local Template = nil
			local RobloxComponent1 = nil
			if InlineComponent1 then
				Template = InlineComponent1
				IsInline = Flag1
				RobloxComponent1 = v3
			else
				Template = v1
				IsInline = Flag
				RobloxComponent1 = v2
			end
			table.insert(List, {
				sourceMode = "literal",
				item = item,
				identifier = Identifier,
				inputs = item.inputs or Inputs,
				compiledInputs = if p4 == nil then nil elseif item.inputs == nil or p4.itemInputs == nil then p4.defaultInputs else p4.itemInputs[i],
				template = Template,
				isInline = IsInline,
				robloxComponent = RobloxComponent1,
				sortRankProp = item.sort_rank or SortRank
			})
		end
		return List
	end,
	normalizeBoundData = function(Entry, p5, p6, p7, p8)
		-- upvalues: resolveItemOverrides (copy), buildBoundEntry (copy)
		if typeof(Entry) ~= "table" then
			return {}
		end
		local Inputs = if p5 then p5.inputs else nil
		local SortRank = if p5 then p5.sort_rank else nil
		local v4 = nil
		local Flag = nil
		local v5 = nil
		repeat
			if p5 == nil then
				v4 = nil
				Flag = false
				v5 = nil
				break
			end
			local RobloxComponent = p5.roblox_component
			local InlineComponent = p5.inline_component
			
			if InlineComponent ~= nil then
				v4 = InlineComponent
				Flag = true
				v5 = nil
				break
			end
			if RobloxComponent and RobloxComponent ~= "" then
				local TemplateForRobloxComponent = p7.getTemplateForRobloxComponent(RobloxComponent)
				
				if TemplateForRobloxComponent then
					v4 = TemplateForRobloxComponent
					Flag = false
					v5 = RobloxComponent
					break
				end
			end
			v4 = nil
			Flag = false
			v5 = nil
		until true
		local ResolveItemOverridesResult = resolveItemOverrides(p6, p7)
		local List = {}
		
		if Entry[1] ~= nil or next(Entry) == nil then
			for _, value in Entry do
				local Identifier = if typeof(value) == "table" then value.identifier else nil
				
				if Identifier == "" then
					Identifier = nil
				end
				table.insert(List, (buildBoundEntry(value, Identifier, v4, Flag, v5, Inputs, SortRank, ResolveItemOverridesResult, p7, p8)))
			end
			return List
		else
			for i, value1 in Entry do
				table.insert(List, (buildBoundEntry(value1, tostring(i), v4, Flag, v5, Inputs, SortRank, ResolveItemOverridesResult, p7, p8)))
			end
			return List
		end
	end
}