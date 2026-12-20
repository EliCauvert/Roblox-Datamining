local _ = script:FindFirstAncestor("RobloxAppHost").Parent
local HttpService = game:GetService("HttpService")
local config = {
	sessionid = true,
	userid = true,
	userids = true,
	username = true,
	usernames = true,
	displayname = true,
	displaynames = true
}
local Patterns = { "friend", "presence" }

local function isStrippedKey(Text: string): boolean
	-- upvalues: config (copy), Patterns (copy)
	local Lowered = string.lower((string.gsub(Text, "_", "")))
	
	if config[Lowered] then
		return true
	end
	for _, pattern in Patterns do
		if string.find(Lowered, pattern, 1, true) then
			return true
		end
	end
	return false
end

local function _(p1): boolean
	return p1 == "PLATFORM_APP" or p1 == 2
end

local function stripInto(List, p1, p2)
	-- upvalues: isStrippedKey (copy), stripInto (copy)
	if type(List) ~= "table" then return end
	for i, value in List do
		if type(i) == "string" and isStrippedKey(i) then
			List[i] = nil
			local v1 = p1[i]
			p1[i] = (if type(v1) == "number" then v1 else 0) + 1
		elseif not p2 or i ~= "templates" then
			stripInto(value, p1, false)
		end
	end
end

local _ = function(Text: string): string
	return (string.gsub(Text, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0"))
end

local function templateIds(p3)
	local List = {}
	local Templates = p3.templates
	
	if type(Templates) == "table" then
		for template in Templates do
			table.insert(List, template)
		end
	end
	table.sort(List)
	
	return List
end

return {
	PLATFORM_APP = "PLATFORM_APP",
	refusalForRequest = function(p4)
		local IsPLATFORMAPP: boolean = p4 == "PLATFORM_APP" or p4 == 2
		
		return if IsPLATFORMAPP then nil else `the request did not carry client_capabilities.platform = PLATFORM_APP (it carried {if p4 == nil then "none" else tostring(p4)}), so the server may have answered with web templates`
	end,
	stripUserData = function(p5)
		-- upvalues: stripInto (copy)
		local t = {}
		stripInto(p5, t, true)
		
		return t
	end,
	stripFrames = function(List)
		-- upvalues: stripInto (copy)
		local t = {}
		
		for _, value in List do
			stripInto(value, t, true)
		end
		return t
	end,
	templateIdsOfFrames = function(List)
		-- upvalues: templateIds (copy)
		local t = {}
		
		for _, value in List do
			for _, value1 in templateIds(value) do
				t[value1] = true
			end
		end
		local List1 = {}
		
		for i in t do
			table.insert(List1, i)
		end
		table.sort(List1)
		
		return List1
	end,
	findUser = function(Input, p5)
		-- upvalues: HttpService (copy)
		local Json: string = HttpService:JSONEncode(Input)
		
		if p5.userId ~= nil and string.find(Json, `%f[%d]{p5.userId}%f[%D]`) then
			return "the signed-in user's id"
		end
		local Name: string = p5.name
		
		if Name == nil or Name == "" or not string.find(Json, `%f[%w_]{string.gsub(Name, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")}%f[^%w_]`) then
			local DisplayName: string = p5.displayName
			
			return if DisplayName == nil or DisplayName == "" or not string.find(Json, `%f[%w_]{string.gsub(DisplayName, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")}%f[^%w_]`) then nil else "the signed-in user's display name"
		else
			return "the signed-in user's name"
		end
	end,
	templateIds = templateIds,
	webTemplateIds = function(List)
		local List1 = {}
		
		for _, value in List do
			if string.find(`{value}-`, "%-web%-") or string.find(`{value}-`, "^web%-") then
				table.insert(List1, value)
			end
		end
		return List1
	end,
	provenanceFor = function(p5)
		local Capabilities = {}
		
		for _, capability in p5.capabilities do
			table.insert(Capabilities, capability)
		end
		local TemplateIds = {}
		
		for _, templateId in p5.templateIds do
			table.insert(TemplateIds, templateId)
		end
		return {
			source = "dev/roblox-app-host capture panel",
			platform = "PLATFORM_APP",
			endpoint = p5.endpoint,
			capabilities = Capabilities,
			signedIn = p5.signedIn,
			date = p5.date,
			cachedTemplateMapSent = p5.cachedTemplateMapSent,
			templateIds = TemplateIds,
			strippedKeys = p5.strippedKeys,
			frameCount = p5.frameCount
		}
	end
}