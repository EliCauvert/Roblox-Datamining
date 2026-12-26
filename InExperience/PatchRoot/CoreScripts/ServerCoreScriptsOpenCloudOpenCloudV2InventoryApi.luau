-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local OpenCloudService = game:GetService("OpenCloudService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

function returnInvalidArgumentError(Message)
	-- upvalues: HttpService (copy)
	return {
		StatusCode = 400,
		Body = HttpService:JSONEncode({ code = "INVALID_ARGUMENT", message = Message })
	}
end

function verifyPlayerOnServer(Player)
	-- upvalues: Players (copy)
	local VerifyPlayerResult = verifyPlayer(Player)
	
	if VerifyPlayerResult ~= nil then
		return VerifyPlayerResult
	end
	for _, Player1 in ipairs((Players:GetPlayers())) do
		if Player1.UserId == Player.UserId then
			return nil
		end
	end
	return returnInvalidArgumentError("Player not found on server.")
end

function verifyPlayer(Player: Player)
	if typeof(Player) == "Instance" and Player.ClassName == "Player" then
		return nil
	else
		return returnInvalidArgumentError("user argument not a Player instance.")
	end
end

function verifyString(p1)
	if typeof(p1) == "string" then
		return nil
	else
		return returnInvalidArgumentError("Argument not a string.")
	end
end

function verifyNumber(p1)
	if typeof(p1) == "number" then
		return nil
	else
		return returnInvalidArgumentError("Argument not a number.")
	end
end

function getUrlPrefix(): string
	-- upvalues: RunService (copy)
	return if RunService:IsStudio() then "user" else "rcc"
end

function createListInventoryItemsUrl(p1, p2, p3, p4): string
	-- upvalues: ContentProvider (copy)
	local Formatted = string.format("%s%s/cloud/v2/users/%d/inventory-items", string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "http:", "https:"), "www", "apis"), getUrlPrefix(), p1)
	
	if p2 == nil and p3 == nil and p4 == nil then
		return Formatted
	end
	local List = {}
	
	if p2 ~= nil then
		table.insert(List, string.format("maxPageSize=%d", p2))
	end
	if p3 ~= nil then
		table.insert(List, string.format("pageToken=%s", p3))
	end
	if p4 ~= nil then
		table.insert(List, string.format("filter=%s", p4))
	end
	return (string.format("%s?%s", Formatted, table.concat(List, "&")))
end

function listInventoryItems(p1)
	-- upvalues: OpenCloudService (copy)
	if p1.user == nil then
		return returnInvalidArgumentError("user argument was not provided.")
	end
	local VerifyPlayerOnServerResult = verifyPlayerOnServer(p1.user)
	
	if VerifyPlayerOnServerResult ~= nil then
		return VerifyPlayerOnServerResult
	end
	if p1.maxPageSize ~= nil then
		local VerifyNumberResult = verifyNumber(p1.maxPageSize)
		
		if VerifyNumberResult ~= nil then
			return VerifyNumberResult
		end
	end
	if p1.pageToken ~= nil then
		local VerifyStringResult = verifyString(p1.pageToken)
		
		if VerifyStringResult ~= nil then
			return VerifyStringResult
		end
	end
	if p1.filter ~= nil then
		local VerifyStringResult = verifyString(p1.filter)
		
		if VerifyStringResult ~= nil then
			return VerifyStringResult
		end
	end
	return OpenCloudService:HttpRequestAsync({
		Url = createListInventoryItemsUrl(p1.user.UserId, p1.maxPageSize, p1.pageToken, p1.filter),
		Request_Type = "GET"
	})
end

OpenCloudService:RegisterOpenCloud("v2", "listInventoryItems", listInventoryItems)
OpenCloudService:RegistrationComplete()