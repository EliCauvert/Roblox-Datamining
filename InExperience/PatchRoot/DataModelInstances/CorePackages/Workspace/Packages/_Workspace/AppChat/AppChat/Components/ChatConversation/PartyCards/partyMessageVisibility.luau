local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)
local config = { group_up = "started", group_up_ended = "ended" }

local function getPartyMessage(Cards)
	-- upvalues: config (copy)
	if type(Cards) ~= "table" then
		return nil
	end
	local Data = nil
	local Entry = nil
	for _, card in Cards do
		local Components = if type(card) == "table" then card.components else nil
		
		if type(Components) == "table" then
			for _, component in Components do
				Entry = if type(component) == "table" and type(component.type) == "string" then config[component.type] else nil
				
				if Entry ~= nil then
					Data = component.data
					
					if type(Data) == "table" and type(Data.group_up_id) == "string" then
						return { groupUpId = Data.group_up_id, kind = Entry }
					end
				end
			end
		end
	end
	return nil
end

local function getHiddenPartyMessageIds(FilterMapResult, p1)
	-- upvalues: getPartyMessage (copy)
	local t = {}
	local t1 = {}
	
	for _, value in FilterMapResult do
		local PartyMessage = getPartyMessage(value.cards)
		
		if PartyMessage ~= nil then
			t[value.id] = PartyMessage
			
			if PartyMessage.kind == "ended" then
				t1[PartyMessage.groupUpId] = true
			end
		end
	end
	local t2 = {}
	
	for i, PartyMessage in t do
		local IsEntry = t1[PartyMessage.groupUpId] == true
		
		if PartyMessage ~= nil and (if PartyMessage.kind == "ended" then not p1 else p1 and IsEntry) then
			t2[i] = true
		end
	end
	return t2
end

local Frozen = table.freeze({})

return {
	getPartyMessage = getPartyMessage,
	isPartyMessageHidden = function(p2, p3, p4)
		return p2 ~= nil and (if p2.kind == "ended" then not p3 else p3 and p4)
	end,
	getHiddenPartyMessageIds = getHiddenPartyMessageIds,
	filterPartyMessages = function(p2, p3)
		-- upvalues: getHiddenPartyMessageIds (copy), CryoModule (copy)
		local HiddenPartyMessageIds = getHiddenPartyMessageIds(p2, p3)
		
		return if next(HiddenPartyMessageIds) == nil then p2 else CryoModule.List.filter(p2, function(p4): boolean
			-- upvalues: HiddenPartyMessageIds (copy)
			return not HiddenPartyMessageIds[p4.id]
		end)
	end,
	filterPartyMessageIds = function(List, p2, p3)
		-- upvalues: CryoModule (copy), getHiddenPartyMessageIds (copy), Frozen (copy)
		local HiddenPartyMessageIds = getHiddenPartyMessageIds(CryoModule.List.filterMap(List, function(p4)
			-- upvalues: p2 (copy)
			return p2[p4]
		end), p3)
		
		if next(HiddenPartyMessageIds) == nil then
			return List, Frozen
		end
		local List1 = {}
		local t = {}
		
		for i, value in List do
			if not HiddenPartyMessageIds[value] then
				table.insert(List1, value)
				continue
			end
			for _, value1 in { List[i - 1], List[i + 1] } do
				if not HiddenPartyMessageIds[value1] then
					t[value1] = true
				end
			end
		end
		return List1, t
	end
}