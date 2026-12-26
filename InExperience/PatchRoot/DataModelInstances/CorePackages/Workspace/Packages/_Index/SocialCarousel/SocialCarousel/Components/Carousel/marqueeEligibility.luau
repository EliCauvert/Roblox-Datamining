-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local SocialCommonModule = require(SocialCarousel.Parent.SocialCommon)
local EnumsModule = require(SocialCarousel.Common.Enums)
local TileVisibilityModule = require(script.Parent.tileVisibility)
local PresenceTypes = SocialCommonModule.Enums.PresenceTypes
local Tile = EnumsModule.Tile

local function loopsLeft(Id, LastLocation, LoopsRemaining) --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	if LoopsRemaining == nil then
		return 2
	else
		local LoopsRemainingEntry = LoopsRemaining[Id .. "\0" .. LastLocation]
		
		return if LoopsRemainingEntry == nil then 2 else LoopsRemainingEntry
	end
end

local function storedLoopKeys(List, Text)
	local Text1 = Text .. "\0"
	local List1 = {}
	
	for i in List do
		if string.sub(i, 1, #Text1) == Text1 then
			table.insert(List1, i)
		end
	end
	return List1
end

local function reconcileFriendPresence(p1, Id, Text)
	-- upvalues: storedLoopKeys (copy)
	local StoredLoopKeysResult = storedLoopKeys(p1, Id)
	
	if Text == nil or Text == "" then
		for _, Value in StoredLoopKeysResult do
			p1[Value] = nil
		end
	else
		local Text1 = Id .. "\0" .. Text
		local Enabled = p1[Text1] ~= nil
		
		for _, Value1 in StoredLoopKeysResult do
			if Value1 ~= Text1 then
				p1[Value1] = nil
			end
		end
		if not Enabled then
			p1[Text1] = 2
		end
	end
end

local function inGameLocation(p2) --[[ Line: 96 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Tile (copy), PresenceTypes (copy)
	if p2.tileType ~= Tile.Friend then
		return nil
	end
	local Presence = p2.presence
	
	if Presence == nil or Presence.userPresenceType ~= PresenceTypes.InGame then
		return nil
	else
		local LastLocation = Presence.lastLocation
		
		return if LastLocation == nil or LastLocation == "" then nil else LastLocation
	end
end

local function friendIdFromLoopKey(Text: string) --[[ Line: 111 | Recovered 1 call inlined by the compiler ]]
	local FoundAt: number? = string.find(Text, "\0", 1, true)
	
	return if FoundAt == nil then nil else string.sub(Text, 1, FoundAt - 1)
end

local function isEligible(p2, p3, p4)
	-- upvalues: Tile (copy), PresenceTypes (copy), TileVisibilityModule (copy), loopsLeft (copy)
	local IsSubtitleMatch = nil
	if p2.tileType == Tile.Friend then
		local Presence = p2.presence
		
		if Presence == nil or Presence.userPresenceType ~= PresenceTypes.InGame then
			IsSubtitleMatch = false
		else
			local LastLocation = Presence.lastLocation
			IsSubtitleMatch = LastLocation ~= nil and LastLocation ~= "" and p2.subtitle == LastLocation
		end
	else
		IsSubtitleMatch = false
	end
	if not IsSubtitleMatch then
		return false
	end
	local Presence = p2.presence
	local LastLocation = if Presence == nil then nil else Presence.lastLocation
	
	if LastLocation ~= nil then
		local Id = p2.id
		local LoopsRemaining = p4.loopsRemaining
		local LoopsLeftResult = loopsLeft(Id, LastLocation, LoopsRemaining)
		if not (LoopsLeftResult <= 0) then
			return TileVisibilityModule.isAtLeast70PercentVisible(p3, p4.canvasX, p4.containerWidth, p4.tileWidth, p4.gap)
		end
	end
	return false
end

local function scanRow(List, p2, Id)
	-- upvalues: isEligible (copy)
	local List1 = {}
	local v1 = nil
	
	if p2.interacting or p2.reducedMotion then
		return List1, nil
	end
	for i, Value in ipairs(List) do
		if Id ~= nil and v1 == nil and Value.id == Id then
			v1 = i
		end
		if isEligible(Value, i, p2) then
			table.insert(List1, i)
		end
	end
	return List1, v1
end

local function leadingIndex(Entry, Direction) --[[ Line: 197 | Recovered 3 calls inlined by the compiler ]]
	local CountEntry = #Entry
	
	return if CountEntry == 0 then nil elseif Direction == Enum.TextDirection.RightToLeft then Entry[CountEntry] else Entry[1]
end

local function nextIndex(Entry, p3, Direction)
	-- upvalues: leadingIndex (copy)
	local CountEntry = #Entry
	
	if CountEntry == 0 then
		return nil
	end
	if p3 == nil then
		return leadingIndex(Entry, Direction)
	end
	if Direction == Enum.TextDirection.RightToLeft then
		local Entry1 = nil
		for i = CountEntry, 1, -1 do
			Entry1 = Entry[i]
			
			if Entry1 < p3 then
				return Entry1
			end
		end
		return Entry[CountEntry]
	else
		for _, Value in ipairs(Entry) do
			if p3 < Value then
				return Value
			end
		end
		return Entry[1]
	end
end

return {
	DEFAULT_LOOPS = 2,
	loopKey = function(Text, Text1): string
		return Text .. "\0" .. Text1
	end,
	recordFinishedLoop = function(p4, Text, Text1)
		local Text2 = Text .. "\0" .. Text1
		local v2 = p4[Text2]
		
		if v2 == nil then
			v2 = 2
		end
		p4[Text2] = v2 - 1
	end,
	reconcileFriendPresence = reconcileFriendPresence,
	reconcilePresence = function(List, List1)
		-- upvalues: Tile (copy), reconcileFriendPresence (copy), PresenceTypes (copy), inGameLocation (copy), friendIdFromLoopKey (copy)
		local T = {}
		
		for _, Value in ipairs(List1) do
			if Value.tileType == Tile.Friend then
				T[Value.id] = true
				local Id = Value.id
				local InGameLocationResult = inGameLocation(Value)
				reconcileFriendPresence(List, Id, InGameLocationResult)
			end
		end
		local List2 = {}
		
		for i in List do
			local FriendIdFromLoopKeyResult = friendIdFromLoopKey(i)
			
			if FriendIdFromLoopKeyResult ~= nil and T[FriendIdFromLoopKeyResult] ~= true then
				table.insert(List2, i)
			end
		end
		for _, Value in List2 do
			List[Value] = nil
		end
	end,
	isHoverEligible = function(p4): boolean
		-- upvalues: Tile (copy), PresenceTypes (copy)
		if p4.tileType ~= Tile.Friend then
			return false
		end
		local Presence = p4.presence
		
		if Presence == nil or Presence.userPresenceType ~= PresenceTypes.InGame then
			return false
		else
			local LastLocation = Presence.lastLocation
			
			return LastLocation ~= nil and LastLocation ~= "" and p4.subtitle == LastLocation
		end
	end,
	leadingEligible = function(p4, p5)
		-- upvalues: scanRow (copy), leadingIndex (copy)
		local ScanRowResult = scanRow(p4, p5, nil)
		local Direction = p5.direction
		local LeadingIndexResult = leadingIndex(ScanRowResult, Direction)
		
		return if LeadingIndexResult == nil then nil else p4[LeadingIndexResult].id
	end,
	resolveActiveTileId = function(p4, p5, p6)
		-- upvalues: scanRow (copy), leadingIndex (copy)
		if p6 ~= nil then
			local ScanRowResult, ScanRowResult2 = scanRow(p4, p5, p6)
			
			if ScanRowResult2 ~= nil and table.find(ScanRowResult, ScanRowResult2) ~= nil then
				return p6
			end
		end
		local ScanRowResult1 = scanRow(p4, p5, nil)
		local Direction = p5.direction
		local LeadingIndexResult = leadingIndex(ScanRowResult1, Direction)
		
		return if LeadingIndexResult == nil then nil else p4[LeadingIndexResult].id
	end,
	nextEligibleAfter = function(p4, p5, p6)
		-- upvalues: scanRow (copy), nextIndex (copy)
		local ScanRowResult, ScanRowResult2 = scanRow(p4, p6, p5)
		local NextIndexResult = nextIndex(ScanRowResult, ScanRowResult2, p6.direction)
		
		return if NextIndexResult == nil then nil else p4[NextIndexResult].id
	end
}