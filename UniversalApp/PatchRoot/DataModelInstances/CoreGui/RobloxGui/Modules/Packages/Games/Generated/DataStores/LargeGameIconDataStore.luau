local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local LargeGameIconModule = require(Games.StoreExtensions.LargeGameIcon)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "string" or type(p1) == "number" then tostring(p1) else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local function toRecord(p1, Size)
	local State = if type(p1) == "table" then p1.state else nil
	local TargetId = if type(p1) == "table" then p1.targetId else nil
	local Text = if type(TargetId) == "string" or type(TargetId) == "number" then tostring(TargetId) else nil
	local ImageUrl = if type(p1) == "table" then p1.imageUrl else nil
	
	return {
		size = Size,
		state = if type(State) == "string" then State else nil,
		universeId = Text,
		url = if type(ImageUrl) == "string" then ImageUrl else nil
	}
end

local function fetchData(List, Callback, Callback1)
	-- upvalues: HostFlagsModule (copy), GamesRequestsModule (copy), toRecord (copy)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	local FIntLuaAppGameIconLargeSizePx = HostFlagsModule().FIntLuaAppGameIconLargeSizePx
	local Text: string = `{FIntLuaAppGameIconLargeSizePx}x{FIntLuaAppGameIconLargeSizePx}`
	
	return ((if Callback() then GamesRequestsModule.GetGameIconsFromEdge else GamesRequestsModule.GetGameIcons)({ size = Text, universeIds = table.concat(List1, ",") }):andThen(function(Result)
		-- upvalues: toRecord (upval), Text (copy), Callback1 (copy)
		local t = {}
		local Data = if type(Result) == "table" then Result.data else nil
		
		if type(Data) ~= "table" then
			return t
		end
		for _, entry in Data do
			if type(entry) == "table" then
				local TargetId = if type(entry) == "table" then entry.targetId else nil
				
				if type(TargetId) == "number" then
					local Record = toRecord(entry, Text)
					
					if Callback1(Record) then
						t[tostring(TargetId)] = Record
					end
				end
			end
		end
		return t
	end))
end

local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.LargeGameIcon", function(p1)
	-- upvalues: LargeGameIconModule (copy), fetchData (copy), CreateEntityStoreModule (copy)
	local NewLargeGameIcon = LargeGameIconModule.create(p1)
	
	return (CreateEntityStoreModule(p1, {
		name = "Games.LargeGameIcon",
		resolver = { queueProcessDelaySec = 0, requestBatchSize = 100 },
		fetchData = function(p2)
			-- upvalues: fetchData (upval), NewLargeGameIcon (copy)
			return (fetchData(p2, NewLargeGameIcon.useAlternate, NewLargeGameIcon.keepItem))
		end
	}))
end)