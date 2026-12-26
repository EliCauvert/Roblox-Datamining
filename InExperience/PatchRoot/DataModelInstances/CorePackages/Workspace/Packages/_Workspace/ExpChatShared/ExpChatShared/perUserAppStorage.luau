-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local function getLocalUserKey(): string --[[ Line: 12 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return if LocalPlayer == nil then "" else tostring(LocalPlayer.UserId)
end

local function readLookup(Key)
	-- upvalues: AppStorageService (copy), HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval), Key (copy)
		return AppStorageService:GetItem(Key)
	end)
	
	if Success and type(Result) == "string" and Result ~= "" then
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		return if Success1 and type(Result1) == "table" then Result1 else {}
	else
		return {}
	end
end

local function writeLookup(Key, Input)
	-- upvalues: HttpService (copy), AppStorageService (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	return if Success and type(Result) == "string" then pcall(function()
		-- upvalues: AppStorageService (upval), Key (copy), Result (copy)
		AppStorageService:SetItem(Key, Result)
		AppStorageService:Flush()
	end) else false
end

return {
	getEntry = function(p1)
		-- upvalues: Players (copy), readLookup (copy), getLocalUserKey (copy)
		local LocalUserKey: string = getLocalUserKey()
		
		if LocalUserKey == "" then
			return {}
		else
			local LookupEntry = readLookup(p1)[LocalUserKey]
			
			return if type(LookupEntry) == "table" then LookupEntry else {}
		end
	end,
	updateEntry = function(p1, Callback)
		-- upvalues: Players (copy), readLookup (copy), writeLookup (copy), getLocalUserKey (copy)
		local LocalUserKey: string = getLocalUserKey()
		
		if LocalUserKey == "" then return end
		local Lookup = readLookup(p1)
		local LookupEntry = Lookup[LocalUserKey]
		local CallbackResult = Callback(if type(LookupEntry) == "table" then LookupEntry else {})
		
		if CallbackResult ~= nil then
			Lookup[LocalUserKey] = CallbackResult
			writeLookup(p1, Lookup)
		end
	end
}