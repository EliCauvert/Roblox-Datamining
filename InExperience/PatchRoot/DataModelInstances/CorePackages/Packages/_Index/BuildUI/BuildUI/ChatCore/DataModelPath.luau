local ChatTypesModule = require(script.Parent.chatTypes)

local function _(p1)
	local Success, Result = pcall(p1.GetChildren, p1)
	
	return if Success and typeof(Result) == "table" then Result else {}
end

local function getChildPathEntries(Parent)
	local Success, Result = pcall(Parent.GetChildren, Parent)
	local Result1 = if Success and typeof(Result) == "table" then Result else {}
	local t = {}
	
	for _, value in Result1 do
		t[value.Name] = (t[value.Name] or 0) + 1
	end
	local t1 = {}
	local List = {}
	
	for _, value1 in Result1 do
		local Name: string = value1.Name
		local v1 = (t1[Name] or 0) + 1
		t1[Name] = v1
		table.insert(List, {
			instance = value1,
			segment = (if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")) .. (if t[Name] > 1 then `[{v1}]` else "")
		})
	end
	return List
end

local _ = function(p1)
	-- upvalues: getChildPathEntries (copy)
	if p1.Parent ~= nil then
		for _, value in getChildPathEntries(p1.Parent) do
			if value.instance == p1 then
				return value.segment
			end
		end
	end
	local Name: string = p1.Name
	
	return if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
end

local function splitPath(Text: string)
	local List = {}
	
	for i in string.gmatch((if string.sub(Text, 1, 7) == "rbx-dm:" then string.sub(Text, 8) else Text):gsub("^game%.", ""):gsub("^game$", ""), "[^%.]+") do
		if i ~= "" then
			table.insert(List, i)
		end
	end
	return List
end

local _ = function(p2, Name, Count)
	local Count1 = 0
	local Success, Result = pcall(p2.GetChildren, p2)
	local Result1 = if Success and typeof(Result) == "table" then Result else {}
	for _, value in Result1 do
		if value.Name == Name then
			Count1 += 1
			
			if Count1 == Count then
				return value
			end
		end
	end
	return nil
end

local _ = function(p3)
	return function(ChildName)
		-- upvalues: p3 (copy)
		if p3 == game then
			local Success, Result = pcall(game.GetService, game, ChildName)
			
			if Success then
				return Result
			end
		end
		return if p3 == nil or typeof(p3.FindFirstChild) ~= "function" then nil else p3:FindFirstChild(ChildName)
	end
end

local function getInstancePath(Parent, p3): string
	-- upvalues: getChildPathEntries (copy)
	local Game1 = if p3 == nil or p3.root == nil then game else p3.root
	local LocalPlayer = if p3 == nil then nil else p3.localPlayer
	local List = {}
	local Parent1 = Parent
	while Parent1 ~= nil and Parent1 ~= Game1 do
		if LocalPlayer ~= nil and Parent1 == LocalPlayer then
			table.insert(List, 1, "LocalPlayer")
			table.insert(List, 1, "Players")
			break
		end
		local v2 = 1
		local Segment = nil
		
		if Parent1.Parent == nil then break end
		for _, value in getChildPathEntries(Parent1.Parent) do
			if value.instance == Parent1 then
				Segment = value.segment
				table.insert(List, v2, Segment)
				Parent1 = Parent1.Parent
			else
				continue
			end
		end
		local Name: string = Parent1.Name
		Segment = if Name == "" then "%00" else Name:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
	end
	return table.concat(List, ".")
end

return {
	URI_PREFIX = "rbx-dm:",
	MIME_TYPE = "datamodel.instance/v1",
	escapePathSegment = function(Text: string)
		return if Text == "" then "%00" else Text:gsub("%%", "%%25"):gsub("%.", "%%2E"):gsub("%[", "%%5B"):gsub("%]", "%%5D")
	end,
	unescapePathSegment = function(Text: string)
		return if Text == "%00" then "" else Text:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
	end,
	parsePathSegment = function(Text: string)
		local Match, Match2 = string.match(Text, "^(.*)%[(%d+)%]$")
		local Match1 = Match or Text
		
		return if Match1 == "%00" then "" else Match1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%"), tonumber(Match2) or 1
	end,
	getInstancePath = getInstancePath,
	toResourceAttachment = function(p4, p5)
		-- upvalues: getInstancePath (copy)
		if p4 == nil then
			return nil
		else
			local InstancePath = getInstancePath(p4, p5)
			
			return if InstancePath == "" then nil else {
				type = "resource_link",
				mimeType = "datamodel.instance/v1",
				name = if typeof(p4.Name) == "string" and p4.Name ~= "" then p4.Name else InstancePath,
				uri = "rbx-dm:" .. InstancePath
			}
		end
	end,
	resolveInstancePath = function(Text: string, p4)
		-- upvalues: splitPath (copy)
		local Game1 = if p4 == nil or p4.root == nil then game else p4.root
		
		if Text == nil or Text == "" then
			return nil
		end
		local Segment = if string.sub(Text, 1, 7) == "rbx-dm:" then string.sub(Text, 8) else Text
		
		if Segment == "" or string.lower(Segment) == "game" then
			return Game1
		end
		local SplitPathResult = splitPath(Segment)
		
		if #SplitPathResult == 0 then
			return Game1
		end
		local GetService = if p4 == nil or p4.getService == nil then function(ChildName)
			-- upvalues: Game1 (copy)
			if Game1 == game then
				local Success, Result = pcall(game.GetService, game, ChildName)
				
				if Success then
					return Result
				end
			end
			return if Game1 == nil or typeof(Game1.FindFirstChild) ~= "function" then nil else Game1:FindFirstChild(ChildName)
		end else p4.getService
		local Players = if p4 == nil then nil else p4.players
		local LocalPlayer = if p4 == nil then nil else p4.localPlayer
		local Text1: string = SplitPathResult[1]
		local Match, Match2 = string.match(Text1, "^(.*)%[(%d+)%]$")
		local Match1 = Match or Text1
		local _25 = if Match1 == "%00" then "" else Match1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
		local _: number = tonumber(Match2) or 1
		local Service = GetService(_25)
		
		if Service == nil then
			return nil
		end
		local LocalPlayer1 = nil
		for i = 2, #SplitPathResult do
			local Text2: string = SplitPathResult[i]
			local Match3, Match2_1 = string.match(Text2, "^(.*)%[(%d+)%]$")
			local Match3_1 = Match3 or Text2
			local _251 = if Match3_1 == "%00" then "" else Match3_1:gsub("%%2E", "."):gsub("%%5B", "["):gsub("%%5D", "]"):gsub("%%25", "%%")
			local Number: number = tonumber(Match2_1) or 1
			
			if Players == nil or Service ~= Players or _251 ~= "LocalPlayer" then
				local Count = 0
				local Success, Result = pcall(Service.GetChildren, Service)
				local Result1 = if Success and typeof(Result) == "table" then Result else {}
				LocalPlayer1 = nil
				
				for _, value in Result1 do
					if value.Name == _251 then
						Count += 1
						
						if Count == Number then
							LocalPlayer1 = value
							break
						end
					end
				end
			else
				LocalPlayer1 = LocalPlayer
			end
			if LocalPlayer1 == nil then
				return nil
			end
			Service = LocalPlayer1
		end
		return Service
	end,
	mergeResourceAttachments = function(List, List1)
		-- upvalues: ChatTypesModule (copy)
		if #List1 == 0 then
			return List
		end
		if #List == 0 then
			return List1
		end
		local List2 = {}
		local t = {}
		
		for _, value in List do
			local ResourceAttachmentUri = ChatTypesModule.getResourceAttachmentUri(value)
			
			if not t[ResourceAttachmentUri] then
				t[ResourceAttachmentUri] = true
				table.insert(List2, value)
			end
		end
		for _, value1 in List1 do
			local ResourceAttachmentUri = ChatTypesModule.getResourceAttachmentUri(value1)
			
			if not t[ResourceAttachmentUri] then
				t[ResourceAttachmentUri] = true
				table.insert(List2, value1)
			end
		end
		return List2
	end
}