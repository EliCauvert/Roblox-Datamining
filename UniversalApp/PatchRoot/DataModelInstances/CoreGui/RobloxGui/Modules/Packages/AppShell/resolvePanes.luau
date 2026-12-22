local GetRegionModule = require(script.Parent.getRegion)
local IsOpaqueModule = require(script.Parent.isOpaque)

local function _(p1, p2, p3, p4, p5)
	-- upvalues: GetRegionModule (copy), IsOpaqueModule (copy)
	local GetResult = p1.get(p3.name)
	
	if GetResult == nil then
		return nil, false, false
	else
		local v1 = p2[p3.name]
		
		return GetRegionModule(GetResult, if v1 then v1.region else nil, p4, p5), not IsOpaqueModule(GetResult), GetResult.options.withoutSupportSlot == "overlay"
	end
end

return function(p1)
	-- upvalues: GetRegionModule (copy), IsOpaqueModule (copy)
	local Entries = p1.entries
	local CountEntries = #Entries
	local List = {}
	local t = {}
	local t1 = {}
	local IsIsSupportSlotEligible = p1.isSupportSlotEligible ~= false
	local IsIsSupportPaneAlwaysExpanded = p1.isSupportPaneAlwaysExpanded == true
	for i, entry in Entries do
		local Roles = p1.roles
		local GetResult = p1.registry.get(entry.name)
		local v1 = nil
		local v2 = nil
		local IsOverlay = nil
		
		if GetResult == nil then
			v1 = nil
			v2 = false
			IsOverlay = false
		else
			local Role = Roles[entry.name]
			v1 = GetRegionModule(GetResult, if Role then Role.region else nil, IsIsSupportSlotEligible, IsIsSupportPaneAlwaysExpanded)
			v2 = not IsOpaqueModule(GetResult)
			IsOverlay = GetResult.options.withoutSupportSlot == "overlay"
		end
		List[i] = v1 or false
		t[i] = v2
		t1[i] = IsOverlay
	end
	local NewCountEntries = CountEntries + 1
	
	for i1 = 1, CountEntries do
		local NoIsSupportPaneBypassed: boolean = List[i1] == "support" and not p1.isSupportPaneBypassed
		
		if not t1[i1] or NoIsSupportPaneBypassed then
			continue
		end
		NewCountEntries = i1
		break
	end
	local IsContent = false
	local Entry = nil
	
	for i2 = NewCountEntries - 1, 1, -1 do
		Entry = List[i2]
		
		if Entry == "support" or Entry == false and t[i2] then
			continue
		end
		IsContent = Entry == "content"
		break
	end
	local List1 = {}
	local v3: number? = nil
	local Flag = false
	repeat
		if not p1.splitAvailable or not IsContent then break end
		for i3 = NewCountEntries - 1, 1, -1 do
			local Enabled = List[i3]
			
			if Enabled == "support" and p1.isSupportPaneBypassed then
				Enabled = false
				Flag = true
			end
			if Enabled == "support" then
				table.insert(List1, 1, i3)
			elseif (Enabled ~= false or not t[i3]) and #List1 > 0 then
				v3 = i3
				break
			end
		end
	until true
	if p1.splitAvailable and IsContent and p1.isSupportPaneBypassed and List[NewCountEntries] == "support" then
		Flag = true
	end
	local t2 = {}
	
	for _, value in List1 do
		t2[value] = true
	end
	local v4 = 0
	
	for i4 = CountEntries, 1, -1 do
		if t2[i4] or t[i4] then
			continue
		end
		v4 = i4
		break
	end
	local v5: boolean = if v3 == nil then p1.splitAvailable and (IsContent and (p1.hasDefaultSupport and v4 >= 1)) else #List1 > 0 or p1.splitAvailable and (IsContent and (p1.hasDefaultSupport and v4 >= 1))
	local HasFoundIndex = false
	local v6: number = v4
	
	if not v5 and not p1.splitAvailable and p1.didHaveSplitAvailable then
		HasFoundIndex = table.find(List, "support") ~= nil
	end
	if HasFoundIndex then
		v6 = 0
		
		for i6 = CountEntries, 1, -1 do
			if List[i6] == "support" or t[i6] then
				continue
			end
			v6 = i6
			break
		end
	end
	local NewCountEntries1: number = if v5 then NewCountEntries else CountEntries + 1
	local Inverted = not (v5 and p1.supportExpanded)
	local Content = {}
	local Support = {}
	local List2 = {}
	local OverSplit = {}
	
	for i5, entry1 in Entries do
		if v5 and t2[i5] then
			table.insert(Support, entry1.key)
			continue
		end
		if v5 or v6 <= i5 then
			table.insert(Content, entry1.key)
		end
		if NewCountEntries1 <= i5 then
			table.insert(OverSplit, entry1.key)
		end
		if (Inverted or NewCountEntries1 <= i5) and v4 <= i5 then
			table.insert(List2, entry1.key)
		end
	end
	if #Support > 0 then
		table.insert(List2, Support[#Support])
	end
	return {
		mode = if v5 then "split" else "single",
		eligible = IsContent,
		isSupportBypassed = Flag,
		isFallback = HasFoundIndex,
		content = Content,
		support = Support,
		onScreen = List2,
		overSplit = OverSplit
	}
end