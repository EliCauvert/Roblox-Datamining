-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local CryoModule = require(script:FindFirstAncestor("SocialCommon").Parent.Cryo)

return function(p1)
	-- upvalues: Players (copy), AppStorageService (copy), HttpService (copy), CryoModule (copy)
	local IsKeyAvailableInEngine = p1.isKeyAvailableInEngine
	local DismissedValue = p1.dismissedValue
	local AppStorageKey = p1.appStorageKey
	local PlayersService = p1.PlayersService or Players
	local AppStorageService1 = p1.AppStorageService or AppStorageService
	
	local function getLocalUserId() --[[ Line: 31 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: PlayersService (copy)
		local LocalPlayer = PlayersService.LocalPlayer
		
		return if LocalPlayer and LocalPlayer.UserId and LocalPlayer.UserId > 0 then tostring(LocalPlayer.UserId) else nil
	end
	
	local function updateStoredValue(JoinResult) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: HttpService (upval), AppStorageService1 (copy), AppStorageKey (copy)
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), JoinResult (copy)
			return HttpService:JSONEncode(JoinResult)
		end)
		
		if Success then
			AppStorageService1:SetItem(AppStorageKey, Result)
			AppStorageService1:Flush()
		end
	end
	
	local function getStoredValue()
		-- upvalues: AppStorageService1 (copy), AppStorageKey (copy), HttpService (upval)
		local Item = AppStorageService1:GetItem(AppStorageKey) or ""
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Item (copy)
			return HttpService:JSONDecode(Item)
		end)
		
		return if Success and type(Result) == "table" then Result else nil
	end
	
	local function setImpressionCountPerUser(p2, p3)
		-- upvalues: AppStorageService1 (copy), AppStorageKey (copy), HttpService (upval), CryoModule (upval), updateStoredValue (copy)
		local Item = AppStorageService1:GetItem(AppStorageKey) or ""
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Item (copy)
			return HttpService:JSONDecode(Item)
		end)
		local JoinResult = CryoModule.Dictionary.join((if Success and type(Result) == "table" then Result else nil) or {}, { [p2] = p3 })
		updateStoredValue(JoinResult)
	end
	
	local function getImpressionCountPerUser(p2): number
		-- upvalues: AppStorageService1 (copy), AppStorageKey (copy), HttpService (upval)
		local Item = AppStorageService1:GetItem(AppStorageKey) or ""
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Item (copy)
			return HttpService:JSONDecode(Item)
		end)
		local Result1 = if Success and type(Result) == "table" then Result else nil
		
		return Result1 and Result1[p2] and tonumber(Result1[p2]) or 0
	end
	
	local function setValue(DismissedValue) --[[ Line: 76 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: PlayersService (copy), IsKeyAvailableInEngine (copy), setImpressionCountPerUser (copy), getLocalUserId (copy)
		local LocalUserId = getLocalUserId()
		
		if IsKeyAvailableInEngine and LocalUserId then
			setImpressionCountPerUser(LocalUserId, DismissedValue)
		end
	end
	
	return {
		getValue = function()
			-- upvalues: PlayersService (copy), IsKeyAvailableInEngine (copy), AppStorageService1 (copy), AppStorageKey (copy), HttpService (upval), DismissedValue (copy), getLocalUserId (copy)
			local LocalUserId = getLocalUserId()
			
			if IsKeyAvailableInEngine and LocalUserId then
				local Item = AppStorageService1:GetItem(AppStorageKey) or ""
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), Item (copy)
					return HttpService:JSONDecode(Item)
				end)
				local Result1 = if Success and type(Result) == "table" then Result else nil
				
				return Result1 and Result1[LocalUserId] and tonumber(Result1[LocalUserId]) or 0
			else
				return DismissedValue
			end
		end,
		incrementValue = function()
			-- upvalues: PlayersService (copy), IsKeyAvailableInEngine (copy), AppStorageService1 (copy), AppStorageKey (copy), HttpService (upval), DismissedValue (copy), setImpressionCountPerUser (copy), getLocalUserId (copy), setValue (copy)
			local LocalUserId = getLocalUserId()
			local Number = nil
			
			if IsKeyAvailableInEngine and LocalUserId then
				local Item = AppStorageService1:GetItem(AppStorageKey) or ""
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), Item (copy)
					return HttpService:JSONDecode(Item)
				end)
				local Result1 = if Success and type(Result) == "table" then Result else nil
				Number = Result1 and Result1[LocalUserId] and tonumber(Result1[LocalUserId]) or 0
			else
				Number = DismissedValue
			end
			local NewNumber = Number + 1
			setValue(NewNumber)
		end,
		dismissValue = function()
			-- upvalues: DismissedValue (copy), PlayersService (copy), IsKeyAvailableInEngine (copy), setImpressionCountPerUser (copy), getLocalUserId (copy), setValue (copy)
			setValue(DismissedValue)
		end
	}
end