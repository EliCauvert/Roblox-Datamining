-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local function getCurrentUser(): string --[[ Line: 5 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy)
	return if Players.LocalPlayer and Players.LocalPlayer.UserId > 0 then tostring(Players.LocalPlayer.UserId) else "0"
end

local function getUserKey(UserId): string --[[ Line: 14 | Recovered 2 calls inlined by the compiler ]]
	return "u_" .. tostring(UserId or "0")
end

local function getValuesForAllUsers(Key)
	-- upvalues: AppStorageService (copy), HttpService (copy)
	local Item = AppStorageService:GetItem(Key)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Item (copy)
		return HttpService:JSONDecode(Item)
	end)
	
	return if Success and type(Result) == "table" then Result else { default = Item }
end

local function setValuesForAllUsers(Key, Input) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy), AppStorageService (copy)
	AppStorageService:SetItem(Key, (HttpService:JSONEncode(Input)))
end

local Module = {}
Module.__index = Module

function Module.new(Str: string)
	-- upvalues: Players (copy), Module (copy), getCurrentUser (copy)
	if not Str then
		Str = getCurrentUser()
	end
	local Data = { userId = tostring(Str) }
	setmetatable(Data, Module)
	
	return Data
end

function Module:GetItem(Key)
	-- upvalues: getValuesForAllUsers (copy), getUserKey (copy)
	local ValuesForAllUsers = getValuesForAllUsers(Key)
	local ValuesForAllUser = ValuesForAllUsers[getUserKey(self.userId)]
	
	if ValuesForAllUser == nil then
		ValuesForAllUser = ValuesForAllUsers.default
	end
	return ValuesForAllUser
end

function Module:SetItem(Key, Json)
	-- upvalues: getValuesForAllUsers (copy), HttpService (copy), AppStorageService (copy), setValuesForAllUsers (copy), getUserKey (copy)
	local ValuesForAllUsers = getValuesForAllUsers(Key)
	ValuesForAllUsers[getUserKey(self.userId)] = Json
	setValuesForAllUsers(Key, ValuesForAllUsers)
end

function Module:Flush()
	-- upvalues: AppStorageService (copy)
	AppStorageService:Flush()
end

Module.getItem = Module.GetItem
Module.setItem = Module.SetItem
Module.flush = Module.Flush

return Module