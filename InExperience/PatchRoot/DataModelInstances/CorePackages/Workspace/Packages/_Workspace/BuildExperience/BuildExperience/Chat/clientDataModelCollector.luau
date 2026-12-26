-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 18.7ms ]]

local function defaultDependencies()
	local Players = game:GetService("Players")
	
	return {
		gameId = game.GameId,
		root = game,
		players = Players,
		localPlayer = Players.LocalPlayer,
		getService = function(ChildName)
			local Success, Result = pcall(game.GetService, game, ChildName)
			
			if Success then
				return Result
			else
				return game:FindFirstChild(ChildName)
			end
		end,
		getReflectionProperties = function(ClassName)
			return game:GetService("ReflectionService"):GetPropertiesOfClass(ClassName, {})
		end
	}
end

local function safeGetChildren(p1)
	local Success, Result = pcall(p1.GetChildren, p1)
	
	return if Success and typeof(Result) == "table" then Result else {}
end

local function escapePathSegment(Text: string)
	if Text == "" then
		return "%00"
	else
		return Text:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
	end
end

local function unescapePathSegment(Text: string)
	if Text == "%00" then
		return ""
	else
		return Text:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
	end
end

local function getChildPathEntries(Parent)
	local Success, Result = pcall(Parent.GetChildren, Parent)
	local Result1 = if Success and typeof(Result) == "table" then Result else {}
	local T = {}
	
	for _, Value in Result1 do
		T[Value.Name] = (T[Value.Name] or 0) + 1
	end
	local T1 = {}
	local List = {}
	
	for _, Value1 in Result1 do
		local Name: string = Value1.Name
		local A = (T1[Name] or 0) + 1
		T1[Name] = A
		table.insert(List, {
			instance = Value1,
			segment = (if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")) .. (if T[Name] > 1 then `[{A}]` else "")
		})
	end
	return List
end

local function formatChildSegment(Parent)
	-- upvalues: getChildPathEntries (copy), escapePathSegment (copy)
	if Parent.Parent ~= nil then
		for _, Value in getChildPathEntries(Parent.Parent) do
			if Value.instance == Parent then
				return Value.segment
			end
		end
	end
	return escapePathSegment(Parent.Name)
end

local function appendPathSegment(LocalPlayerName, Segment) --[[ Line: 104 | Recovered 3 calls inlined by the compiler ]]
	return if LocalPlayerName == "" then Segment else `{LocalPlayerName}.{Segment}`
end

local function splitPath(Text: string)
	local List = {}
	
	for i in string.gmatch(Text:gsub("^game%.", ""):gsub("^game$", ""), "[^%.]+") do
		if i ~= "" then
			table.insert(List, i)
		end
	end
	return List
end

local function parsePathSegment(Text: string)
	local Match, Match2 = string.match(Text, "^(.*)%[(%d+)%]$")
	local Match1 = Match or Text
	
	return if Match1 == "%00" then "" else Match1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%"), tonumber(Match2) or 1
end

local function findChild(p1, Name, Count)
	local Count1 = 0
	local Success, Result = pcall(p1.GetChildren, p1)
	
	for _, Value in if Success and typeof(Result) == "table" then Result else {} do
		if Value.Name == Name then
			Count1 += 1
			
			if Count1 == Count then
				return Value
			end
		end
	end
	return nil
end

local function resolvePath(Text1: string, p2)
	-- upvalues: splitPath (copy), getChildPathEntries (copy), appendPathSegment (copy)
	if Text1 == nil or Text1 == "" or string.lower(Text1) == "game" then
		return p2.root, ""
	end
	local SplitPathResult = splitPath(Text1)
	
	if #SplitPathResult == 0 then
		return p2.root, ""
	end
	local Text2: string = SplitPathResult[1]
	local Match, Match2 = string.match(Text2, "^(.*)%[(%d+)%]$")
	local Match1 = Match or Text2
	local _25 = if Match1 == "%00" then "" else Match1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
	local _: number = tonumber(Match2) or 1
	local Service = p2.getService(_25)
	
	if Service == nil then
		return nil, nil
	end
	local LocalPlayerName = nil
	local Name = nil
	if Service.Parent == nil then
		Name = Service.Name
		LocalPlayerName = if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
	else
		local Flag = false
		
		for _, Value in getChildPathEntries(Service.Parent) do
			if Value.instance == Service then
				LocalPlayerName = Value.segment
				Flag = true
				break
			end
		end
		if not Flag then
			Name = Service.Name
			LocalPlayerName = if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
		end
	end
	local Segment = nil
	local Flag1 = nil
	local LocalPlayer = nil
	for i = 2, #SplitPathResult do
		local Text: string = SplitPathResult[i]
		local Match3, Match2_1 = string.match(Text, "^(.*)%[(%d+)%]$")
		local Match3_1 = Match3 or Text
		local _251 = if Match3_1 == "%00" then "" else Match3_1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
		local Number: number = tonumber(Match2_1) or 1
		
		if Service == p2.players and _251 == "LocalPlayer" then
			LocalPlayer = p2.localPlayer
		else
			local Count = 0
			local Success, Result = pcall(Service.GetChildren, Service)
			LocalPlayer = nil
			
			for _, Value in if Success and typeof(Result) == "table" then Result else {} do
				if Value.Name == _251 then
					Count += 1
					
					if Count == Number then
						LocalPlayer = Value
						break
					end
				end
			end
		end
		if LocalPlayer == nil then
			return nil, nil
		end
		Service = LocalPlayer
		
		if Service == p2.localPlayer then
			LocalPlayerName = `{LocalPlayerName}.LocalPlayer`
		else
			local LocalPlayerName1: string = LocalPlayerName
			local Name1 = nil
			
			if Service.Parent == nil then
				Name1 = Service.Name
				Segment = if Name1 == "" then "%00" else Name1:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
			else
				Flag1 = false
				
				for _, Value in getChildPathEntries(Service.Parent) do
					if Value.instance == Service then
						Segment = Value.segment
						Flag1 = true
						break
					end
				end
				if not Flag1 then
					Name1 = Service.Name
					Segment = if Name1 == "" then "%00" else Name1:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
				end
			end
			LocalPlayerName = appendPathSegment(LocalPlayerName1, Segment)
		end
	end
	return Service, LocalPlayerName
end

local function getDisplayPath(Parent, p3): string
	-- upvalues: formatChildSegment (copy)
	local List = {}
	local Parent1 = Parent
	while Parent1 ~= nil and Parent1 ~= p3.root do
		if Parent1 == p3.localPlayer then
			table.insert(List, 1, "LocalPlayer")
			table.insert(List, 1, "Players")
			
			return table.concat(List, ".")
		end
		table.insert(List, 1, formatChildSegment(Parent1))
		Parent1 = Parent1.Parent
	end
	return if Parent1 == p3.root then table.concat(List, ".") else tostring(Parent)
end

local function truncateString(Text: string): string
	if #Text <= 4096 then
		return Text
	end
	local Index = 4082
	while Index > 0 do
		local ByteValue = string.byte(Text, Index)
		
		if ByteValue == nil or ByteValue < 128 or ByteValue >= 192 then break end
		Index -= 1
	end
	local A = 4082
	local ByteValue = if Index > 0 then string.byte(Text, Index) else nil
	
	if ByteValue ~= nil and Index + (if ByteValue < 128 then 1 elseif ByteValue < 224 then 2 elseif ByteValue < 240 then 3 elseif ByteValue < 248 then 4 else 1) - 1 > 4082 then
		A = Index - 1
	end
	return string.sub(Text, 1, (math.max(A, 0))) .. "...<truncated>"
end

local function serializeValue(List, p4, p5)
	-- upvalues: truncateString (copy), getDisplayPath (copy), serializeValue (copy)
	local ValueType = typeof(List)
	
	if ValueType == "nil" or ValueType == "boolean" then
		return List
	end
	if ValueType == "string" then
		return (truncateString(List))
	end
	if ValueType == "number" then
		return if List == List and List ~= math.huge and List ~= -math.huge then List else tostring(List)
	end
	if ValueType == "Instance" then
		return getDisplayPath(List, p4)
	end
	if ValueType ~= "table" then
		local Success, Result = pcall(tostring, List)
		
		return if Success then truncateString(Result) else `<unserializable {ValueType}>`
	end
	local p6 = p5 or 0
	
	if p6 >= 2 then
		return "<table>"
	end
	local T = {}
	local Count = 0
	
	for i, Value in List do
		Count += 1
		
		if Count > 50 then
			T.__truncated = true
			
			return T
		end
		T[truncateString((tostring(i)))] = serializeValue(Value, p4, p6 + 1)
	end
	return T
end

local function countDescendants(p7)
	local Count = 10000
	local Success, Result = pcall(p7.GetChildren, p7)
	local Result1 = if Success and typeof(Result) == "table" then Result else {}
	local List = {}
	local Flag = false
	
	for _, Value in Result1 do
		if Count <= #List then
			Flag = true
			break
		else
			table.insert(List, Value)
		end
	end
	local Count1 = 0
	while #List > 0 and Count > 0 do
		local Removed = table.remove(List)
		Count1 += 1
		Count -= 1
		local Success1, Result2 = pcall(Removed.GetChildren, Removed)
		
		for _, Value in if Success1 and typeof(Result2) == "table" then Result2 else {} do
			if Count <= #List then
				Flag = true
				break
			else
				table.insert(List, Value)
			end
		end
	end
	return Count1, Flag or #List > 0
end

local function countDescendantsByInstance(p8)
	local Totals = {}
	local T = {}
	local List = { { expanded = false, instance = p8 } }
	local Count = 1
	local Flag = false
	while #List > 0 do
		local Removed = table.remove(List)
		
		if Removed == nil then break end
		if Removed.expanded then
			local Total = 0
			
			for _, Value in T[Removed.instance] or {} do
				Total += 1 + (Totals[Value] or 0)
			end
			Totals[Removed.instance] = Total
		else
			local RemovedInstance = Removed.instance
			local Success, Result = pcall(RemovedInstance.GetChildren, RemovedInstance)
			local Result1 = if Success and typeof(Result) == "table" then Result else {}
			T[Removed.instance] = Result1
			table.insert(List, { expanded = true, instance = Removed.instance })
			
			for i = #Result1, 1, -1 do
				if Count >= 10000 then
					Flag = true
					break
				else
					Count += 1
					table.insert(List, { expanded = false, instance = Result1[i] })
				end
			end
		end
	end
	return Totals, Flag
end

local function summarizeChildren(p9, Path)
	-- upvalues: getChildPathEntries (copy), countDescendants (copy), appendPathSegment (copy)
	local ChildPathEntries = getChildPathEntries(p9)
	local ImmediateChildren = {}
	
	for i, ChildPathEntry in ChildPathEntries do
		if i > 100 then break end
		local Segment = ChildPathEntry.segment
		table.insert(ImmediateChildren, {
			className = ChildPathEntry.instance.ClassName,
			path = appendPathSegment(Path, Segment)
		})
	end
	local CountDescendantsResult, CountDescendantsResult2 = countDescendants(p9)
	local Truncated = #ImmediateChildren < #ChildPathEntries or CountDescendantsResult2
	
	return {
		immediateChildren = ImmediateChildren,
		childrenCount = #ChildPathEntries,
		totalDescendants = CountDescendantsResult,
		truncated = Truncated
	}, Truncated
end

local function getPropertyNames(p10, p11)
	local List = {}
	local T = {}
	
	local function addName(Name) --[[ Line: 375 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), List (copy)
		if typeof(Name) == "string" and Name ~= "" and not T[Name] and #List < 256 then
			T[Name] = true
			table.insert(List, Name)
		end
	end
	
	for _, Value in p11.getReflectionProperties(p10.ClassName) do
		if typeof(Value) == "table" then
			local Name = Value.Name
			addName(Name)
		end
	end
	table.sort(List)
	
	return List
end

local function collectProperties(p12, p13)
	-- upvalues: getPropertyNames (copy), serializeValue (copy)
	local T = {}
	
	for _, Value in getPropertyNames(p12, p13) do
		local Success, Result = pcall(function()
			-- upvalues: p12 (copy), Value (copy)
			return p12[Value]
		end)
		
		if Success and Result ~= nil then
			T[Value] = serializeValue(Result, p13)
		end
	end
	return T
end

local function collectAttributes(p14, p15)
	-- upvalues: serializeValue (copy)
	local Success, Result = pcall(p14.GetAttributes, p14)
	
	if not Success or typeof(Result) ~= "table" then
		return {}
	end
	local T = {}
	local List = {}
	
	for i in Result do
		table.insert(List, i)
	end
	table.sort(List)
	
	for i1, Value in List do
		if i1 > 100 then break end
		T[Value] = serializeValue(Result[Value], p15)
	end
	return T
end

local function invalidInput(Message)
	return { status = "invalid_input", message = Message }
end

local function notInGame()
	return {
		status = "not_in_game",
		message = "The user is not in the game."
	}
end

local function notFound(Path)
	return {
		status = "not_found",
		message = "No instance exists at the requested path.",
		path = Path
	}
end

local function getOptionalString(p16, p17) --[[ Line: 449 | Recovered 4 calls inlined by the compiler ]]
	if typeof(p16) == "table" then
		local v1 = p16[p17]
		
		return if typeof(v1) == "string" and v1 ~= "" then v1 else nil
	else
		return nil
	end
end

local function getBoundedInteger(p16, p17, p18, MinValue: number, MaxValue: number) --[[ Line: 457 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(p16) == "table" and typeof(p16[p17]) == "number" then math.clamp(math.floor(p16[p17]), MinValue, MaxValue) else p18
end

local function getKeywords(p16)
	-- upvalues: getOptionalString (copy)
	local Keywords = getOptionalString(p16, "keywords")
	if Keywords == nil then
		return {}
	end
	local List = {}
	
	for i in string.gmatch(string.lower(Keywords), "[^,%s]+") do
		table.insert(List, i)
	end
	return List
end

local function matchesFilters(p17, InstanceType, List): boolean
	if InstanceType ~= nil then
		local Success, Result = pcall(p17.IsA, p17, InstanceType)
		
		if not Success or not Result then
			return false
		end
	end
	local Lowered = string.lower(p17.Name)
	
	for _, Value in List do
		if not string.find(Lowered, Value, 1, true) then
			return false
		end
	end
	return true
end

local function makeSearchMatch(_instance, Path)
	local Parent = _instance.Parent
	local Success, Result = pcall(_instance.GetChildren, _instance)
	
	return {
		_instance = _instance,
		name = _instance.Name,
		className = _instance.ClassName,
		path = Path,
		parentName = if Parent == nil then nil else Parent.Name,
		childrenCount = #(if Success and typeof(Result) == "table" then Result else {})
	}
end

return {
	NOT_IN_GAME_MESSAGE = "The user is not in the game.",
	NOT_FOUND_MESSAGE = "No instance exists at the requested path.",
	getInstancePath = function(p18, p19)
		-- upvalues: getDisplayPath (copy), defaultDependencies (copy)
		return getDisplayPath(p18, p19 or defaultDependencies())
	end,
	resolveInstancePath = function(p18, ClassName, p19)
		-- upvalues: resolvePath (copy), defaultDependencies (copy)
		local ResolvePathResult, ResolvePathResult2 = resolvePath(p18, p19 or defaultDependencies())
		
		return if ResolvePathResult == nil or ResolvePathResult.ClassName ~= ClassName then nil else ResolvePathResult2
	end,
	searchClientDataModel = function(p18, p19)
		-- upvalues: defaultDependencies (copy), resolvePath (copy), getKeywords (copy), getChildPathEntries (copy), matchesFilters (copy), makeSearchMatch (copy), countDescendantsByInstance (copy), getOptionalString (copy), getBoundedInteger (copy), appendPathSegment (copy)
		local p20 = p19 or defaultDependencies()
		
		if p20.gameId == 0 then
			return {
				status = "not_in_game",
				message = "The user is not in the game."
			}
		end
		local Path = getOptionalString(p18, "path")
		local ResolvePathResult, ResolvePathResult2 = resolvePath(Path, p20)
		
		if ResolvePathResult == nil or ResolvePathResult2 == nil then
			return {
				status = "not_found",
				message = "No instance exists at the requested path.",
				path = Path or ""
			}
		end
		local MaxDepth: number = getBoundedInteger(p18, "max_depth", 3, 0, 10)
		local HeadLimit: number = getBoundedInteger(p18, "head_limit", 200, 1, 200)
		local InstanceType = getOptionalString(p18, "instance_type")
		local Keywords = getKeywords(p18)
		local List = {}
		
		if ResolvePathResult2 == "" then
			for _, Value in getChildPathEntries(ResolvePathResult) do
				table.insert(List, {
					depth = 1,
					instance = Value.instance,
					path = Value.segment
				})
			end
		else
			table.insert(List, {
				depth = 0,
				instance = ResolvePathResult,
				path = ResolvePathResult2
			})
		end
		local Matches = {}
		local TotalFound = 0
		local Count = 0
		local Index = 1
		local Flag = false
		while Index <= #List do
			if Count >= 10000 then
				Flag = true
				break
			end
			local Item = List[Index]
			Index += 1
			Count += 1
			
			if matchesFilters(Item.instance, InstanceType, Keywords) then
				TotalFound += 1
				
				if #Matches < HeadLimit then
					table.insert(Matches, (makeSearchMatch(Item.instance, Item.path)))
				else
					Flag = true
				end
			end
			if Item.depth < MaxDepth then
				for _, Value1 in getChildPathEntries(Item.instance) do
					if Count + (#List - Index + 1) >= 10000 then
						Flag = true
						break
					else
						local Path1 = Item.path
						local Segment = Value1.segment
						table.insert(List, {
							instance = Value1.instance,
							path = appendPathSegment(Path1, Segment),
							depth = Item.depth + 1
						})
					end
				end
			end
		end
		if #Matches > 0 then
			local CountDescendantsByInstanceResult, CountDescendantsByInstanceResult2 = countDescendantsByInstance(ResolvePathResult)
			
			for _, Match in Matches do
				Match.totalDescendants = CountDescendantsByInstanceResult[Match._instance] or 0
				Match._instance = nil
			end
			Flag = Flag or CountDescendantsByInstanceResult2
		end
		return {
			status = "ok",
			matches = Matches,
			count = #Matches,
			totalFound = TotalFound,
			truncated = Flag
		}
	end,
	inspectClientInstance = function(p21, p22)
		-- upvalues: defaultDependencies (copy), resolvePath (copy), summarizeChildren (copy), collectProperties (copy), collectAttributes (copy), getOptionalString (copy)
		local p23 = p22 or defaultDependencies()
		
		if p23.gameId == 0 then
			return {
				status = "not_in_game",
				message = "The user is not in the game."
			}
		end
		local Path = getOptionalString(p21, "path")
		if Path == nil then
			return { status = "invalid_input", message = "path is required" }
		else
			local ResolvePathResult, ResolvePathResult2 = resolvePath(Path, p23)
			
			return if ResolvePathResult == nil or ResolvePathResult2 == nil then {
				status = "not_found",
				message = "No instance exists at the requested path.",
				path = Path
			} else {
				status = "ok",
				instance = {
					name = ResolvePathResult.Name,
					className = ResolvePathResult.ClassName,
					path = ResolvePathResult2,
					properties = collectProperties(ResolvePathResult, p23),
					attributes = collectAttributes(ResolvePathResult, p23),
					children = summarizeChildren(ResolvePathResult, ResolvePathResult2)
				}
			}
		end
	end
}