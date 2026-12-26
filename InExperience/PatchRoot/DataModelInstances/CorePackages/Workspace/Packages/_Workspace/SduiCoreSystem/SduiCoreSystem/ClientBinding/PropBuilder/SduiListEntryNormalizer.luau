-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.2ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local FFlagSduiErrorPaths = require(SduiCoreSystem.Parent.SharedFlags).FFlagSduiErrorPaths
local _ = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local function tryResolveTemplatePair(RobloxComponent, InlineComponent, p1)
	-- upvalues: FFlagSduiErrorPaths (copy)
	if InlineComponent ~= nil then
		return InlineComponent, true, nil
	end
	if RobloxComponent and RobloxComponent ~= "" then
		local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(RobloxComponent)
		
		if TemplateForRobloxComponent then
			local Enabled = false
			
			if FFlagSduiErrorPaths then
				return TemplateForRobloxComponent, Enabled, RobloxComponent
			else
				return TemplateForRobloxComponent, Enabled, nil
			end
		end
	end
	return nil, false, nil
end

local function resolveItemOverrides(List, p1)
	-- upvalues: FFlagSduiErrorPaths (copy)
	if List == nil or next(List) == nil then
		return nil
	end
	local T = {}
	
	for i, Value in List do
		local RobloxComponent = Value.roblox_component
		local InlineComponent = Value.inline_component
		local Template = nil
		local Flag = nil
		local v1 = nil
		
		if InlineComponent == nil then
			if RobloxComponent and RobloxComponent ~= "" then
				local TemplateForRobloxComponent = p1.getTemplateForRobloxComponent(RobloxComponent)
				
				if TemplateForRobloxComponent then
					Template = TemplateForRobloxComponent
					Flag = false
					v1 = if FFlagSduiErrorPaths then RobloxComponent else nil
				end
			end
			Template = nil
			Flag = false
			v1 = nil
		else
			Template = InlineComponent
			Flag = true
			v1 = nil
		end
		T[i] = {
			template = Template,
			isInline = Flag,
			robloxComponent = if FFlagSduiErrorPaths then v1 else nil,
			inputs = Value.inputs,
			sortRankProp = Value.sort_rank
		}
	end
	return T
end

local function pickTemplate(Item, BoundEntry, p2, p3, p4, p5)
	-- upvalues: FFlagSduiErrorPaths (copy)
	local RobloxComponent = if typeof(Item) == "table" then Item.roblox_component else nil
	local InlineComponent = if typeof(Item) == "table" then Item.inline_component else nil
	local v2 = nil
	local InlineComponent1 = nil
	local Flag = nil
	
	if InlineComponent == nil then
		local Flag1 = false
		
		if RobloxComponent and RobloxComponent ~= "" then
			local TemplateForRobloxComponent = p5.getTemplateForRobloxComponent(RobloxComponent)
			
			if TemplateForRobloxComponent then
				InlineComponent1 = TemplateForRobloxComponent
				Flag = false
				v2 = if FFlagSduiErrorPaths then RobloxComponent else nil
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			InlineComponent1 = nil
			Flag = false
			v2 = nil
		end
	else
		InlineComponent1 = InlineComponent
		Flag = true
		v2 = nil
	end
	if InlineComponent1 then
		local InlineComponent2 = InlineComponent1
		local Flag2: boolean = Flag
		
		if FFlagSduiErrorPaths then
			return InlineComponent2, Flag2, v2
		else
			return InlineComponent2, Flag2, nil
		end
	elseif BoundEntry and BoundEntry.template then
		local Template = BoundEntry.template
		local IsInline = BoundEntry.isInline
		
		if FFlagSduiErrorPaths then
			return Template, IsInline, BoundEntry.robloxComponent
		else
			return Template, IsInline, nil
		end
	elseif FFlagSduiErrorPaths then
		return p2, p3, p4
	else
		return p2, p3, nil
	end
end

local function resolveDefaultTemplate(p2, p3)
	-- upvalues: tryResolveTemplatePair (copy)
	if p2 == nil then
		return nil, false, nil
	else
		return tryResolveTemplatePair(p2.roblox_component, p2.inline_component, p3)
	end
end

local function buildBoundEntry(Item, Identifier, p2, p3, p4, Inputs, SortRank, p5, p6)
	-- upvalues: pickTemplate (copy), FFlagSduiErrorPaths (copy)
	local BoundEntry = if p5 and Identifier then p5[Identifier] else nil
	local PickTemplateResult, PickTemplateResult2, PickTemplateResult3 = pickTemplate(Item, BoundEntry, p2, p3, if FFlagSduiErrorPaths then p4 else nil, p6)
	
	return {
		sourceMode = "data",
		item = Item,
		identifier = Identifier,
		inputs = BoundEntry and BoundEntry.inputs or Inputs,
		template = PickTemplateResult,
		isInline = PickTemplateResult2,
		robloxComponent = if FFlagSduiErrorPaths then PickTemplateResult3 else nil,
		sortRankProp = (if typeof(Item) == "table" then Item.sort_rank else nil) or (BoundEntry and BoundEntry.sortRankProp or SortRank)
	}
end

return {
	normalizeLiteralItems = function(Items, p2, p3)
		-- upvalues: FFlagSduiErrorPaths (copy)
		local Inputs = if p2 then p2.inputs else nil
		local SortRank = if p2 then p2.sort_rank else nil
		local v2 = nil
		local v3 = nil
		local Flag = nil
		
		if p2 == nil then
			v2 = nil
			Flag = false
			v3 = nil
		else
			local RobloxComponent = p2.roblox_component
			local InlineComponent = p2.inline_component
			
			if InlineComponent == nil then
				local Flag1 = false
				
				if RobloxComponent and RobloxComponent ~= "" then
					local TemplateForRobloxComponent = p3.getTemplateForRobloxComponent(RobloxComponent)
					
					if TemplateForRobloxComponent then
						v2 = TemplateForRobloxComponent
						Flag = false
						v3 = if FFlagSduiErrorPaths then RobloxComponent else nil
					else
						Flag1 = true
					end
				else
					Flag1 = true
				end
				if Flag1 then
					v2 = nil
					Flag = false
					v3 = nil
				end
			else
				v2 = InlineComponent
				Flag = true
				v3 = nil
			end
		end
		local List = {}
		
		for _, Item in Items do
			local Identifier = Item.identifier
			
			if Identifier == "" then
				Identifier = nil
			end
			local v4 = if FFlagSduiErrorPaths then v3 else nil
			local RobloxComponent = if typeof(Item) == "table" then Item.roblox_component else nil
			local InlineComponent = if typeof(Item) == "table" then Item.inline_component else nil
			local InlineComponent1 = nil
			local Flag2 = nil
			local v5 = nil
			
			if InlineComponent == nil then
				local Flag3 = false
				
				if RobloxComponent and RobloxComponent ~= "" then
					local TemplateForRobloxComponent = p3.getTemplateForRobloxComponent(RobloxComponent)
					
					if TemplateForRobloxComponent then
						InlineComponent1 = TemplateForRobloxComponent
						Flag2 = false
						v5 = if FFlagSduiErrorPaths then RobloxComponent else nil
					else
						Flag3 = true
					end
				else
					Flag3 = true
				end
				if Flag3 then
					InlineComponent1 = nil
					Flag2 = false
					v5 = nil
				end
			else
				InlineComponent1 = InlineComponent
				Flag2 = true
				v5 = nil
			end
			local v6 = nil
			local Template = nil
			local IsInline = nil
			if InlineComponent1 then
				Template = InlineComponent1
				IsInline = Flag2
				v6 = if FFlagSduiErrorPaths then v5 else nil
			else
				Template = v2
				IsInline = Flag
				v6 = if FFlagSduiErrorPaths then v4 else nil
			end
			table.insert(List, {
				sourceMode = "literal",
				item = Item,
				identifier = Identifier,
				inputs = Item.inputs or Inputs,
				template = Template,
				isInline = IsInline,
				robloxComponent = if FFlagSduiErrorPaths then v6 else nil,
				sortRankProp = Item.sort_rank or SortRank
			})
		end
		return List
	end,
	normalizeBoundData = function(Entry, p4, p5, p6)
		-- upvalues: FFlagSduiErrorPaths (copy), resolveItemOverrides (copy), buildBoundEntry (copy)
		if typeof(Entry) ~= "table" then
			return {}
		end
		local Inputs = if p4 then p4.inputs else nil
		local SortRank = if p4 then p4.sort_rank else nil
		local v7 = nil
		local v8 = nil
		local Flag = nil
		
		if p4 == nil then
			v8 = nil
			Flag = false
			v7 = nil
		else
			local RobloxComponent = p4.roblox_component
			local InlineComponent = p4.inline_component
			
			if InlineComponent == nil then
				local Flag1 = false
				
				if RobloxComponent and RobloxComponent ~= "" then
					local TemplateForRobloxComponent = p6.getTemplateForRobloxComponent(RobloxComponent)
					
					if TemplateForRobloxComponent then
						v8 = TemplateForRobloxComponent
						Flag = false
						v7 = if FFlagSduiErrorPaths then RobloxComponent else nil
					else
						Flag1 = true
					end
				else
					Flag1 = true
				end
				if Flag1 then
					v8 = nil
					Flag = false
					v7 = nil
				end
			else
				v8 = InlineComponent
				Flag = true
				v7 = nil
			end
		end
		local ResolveItemOverridesResult = resolveItemOverrides(p5, p6)
		local List = {}
		
		if Entry[1] ~= nil or next(Entry) == nil then
			for _, Value in Entry do
				local Identifier = if typeof(Value) == "table" then Value.identifier else nil
				
				if Identifier == "" then
					Identifier = nil
				end
				table.insert(List, (buildBoundEntry(Value, Identifier, v8, Flag, if FFlagSduiErrorPaths then v7 else nil, Inputs, SortRank, ResolveItemOverridesResult, p6)))
			end
			return List
		else
			for i, Value in Entry do
				table.insert(List, (buildBoundEntry(Value, tostring(i), v8, Flag, if FFlagSduiErrorPaths then v7 else nil, Inputs, SortRank, ResolveItemOverridesResult, p6)))
			end
			return List
		end
	end
}