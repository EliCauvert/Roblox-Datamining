-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local HttpService = game:GetService("HttpService")
local AppStorageUtilitiesModule = require(script:FindFirstAncestor("AuthCommon").Utils.AppStorageUtilities)
local Set = { google = true, apple = true }

local function isStringKeyed(List): boolean
	for i in List do
		if type(i) ~= "string" then
			return false
		end
	end
	return true
end

local function readMetadataMap()
	-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
		local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
		
		if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
			return {}
		else
			return HttpService:JSONDecode(AccountSwitcherMetadataMap)
		end
	end)
	
	if Success and type(Result) == "table" then
		local Flag = true
		
		for i in Result do
			if type(i) ~= "string" then
				Flag = false
				break
			end
		end
		if Flag then
			return Result
		end
	end
	return nil
end

local function writeMetadataMap(p1)
	-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
	pcall(function()
		-- upvalues: AppStorageUtilitiesModule (upval), p1 (copy), HttpService (upval)
		AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(p1) == nil then "" else HttpService:JSONEncode(p1))
		AppStorageUtilitiesModule.flush()
	end)
end

local function toFreshProvider(PendingSsoLinkedToast)
	-- upvalues: Set (copy)
	if type(PendingSsoLinkedToast) ~= "table" then
		return nil
	end
	local Provider = PendingSsoLinkedToast.provider
	local QueuedAt = PendingSsoLinkedToast.queuedAt
	
	if type(Provider) == "string" and Set[Provider] and type(QueuedAt) == "number" then
		local Elapsed = os.time() - QueuedAt
		
		return if Elapsed < 0 or Elapsed > 600 then nil else Provider
	else
		return nil
	end
end

return {
	queue = function(Provider)
		-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
				return {}
			else
				return HttpService:JSONDecode(AccountSwitcherMetadataMap)
			end
		end)
		local Flag = false
		local v1 = nil
		
		if Success and type(Result) == "table" then
			local Flag1 = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag1 = false
					break
				end
			end
			if Flag1 then
				v1 = Result
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			v1 = nil
		end
		if v1 ~= nil then
			v1.PendingSsoLinkedToast = { provider = Provider, queuedAt = os.time() }
			pcall(function()
				-- upvalues: AppStorageUtilitiesModule (upval), v1 (copy), HttpService (upval)
				AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(v1) == nil then "" else HttpService:JSONEncode(v1))
				AppStorageUtilitiesModule.flush()
			end)
		end
	end,
	clear = function()
		-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
				return {}
			else
				return HttpService:JSONDecode(AccountSwitcherMetadataMap)
			end
		end)
		local Flag = false
		local v2 = nil
		
		if Success and type(Result) == "table" then
			local Flag1 = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag1 = false
					break
				end
			end
			if Flag1 then
				v2 = Result
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			v2 = nil
		end
		if v2 ~= nil and v2.PendingSsoLinkedToast ~= nil then
			v2.PendingSsoLinkedToast = nil
			pcall(function()
				-- upvalues: AppStorageUtilitiesModule (upval), v2 (copy), HttpService (upval)
				AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(v2) == nil then "" else HttpService:JSONEncode(v2))
				AppStorageUtilitiesModule.flush()
			end)
		end
	end,
	consume = function()
		-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy), Set (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
				return {}
			else
				return HttpService:JSONDecode(AccountSwitcherMetadataMap)
			end
		end)
		local Flag = false
		local v3 = nil
		
		if Success and type(Result) == "table" then
			local Flag1 = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag1 = false
					break
				end
			end
			if Flag1 then
				v3 = Result
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			v3 = nil
		end
		local PendingSsoLinkedToast = if v3 then v3.PendingSsoLinkedToast else nil
		
		if PendingSsoLinkedToast == nil then
			return nil
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
				return {}
			else
				return HttpService:JSONDecode(AccountSwitcherMetadataMap)
			end
		end)
		local Flag2 = false
		local Input = nil
		
		if Success1 and type(Result1) == "table" then
			local Flag3 = true
			
			for i1 in Result1 do
				if type(i1) ~= "string" then
					Flag3 = false
					break
				end
			end
			if Flag3 then
				Input = Result1
			else
				Flag2 = true
			end
		else
			Flag2 = true
		end
		if Flag2 then
			Input = nil
		end
		if Input ~= nil and Input.PendingSsoLinkedToast ~= nil then
			Input.PendingSsoLinkedToast = nil
			pcall(function()
				-- upvalues: AppStorageUtilitiesModule (upval), Input (copy), HttpService (upval)
				AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(Input) == nil then "" else HttpService:JSONEncode(Input))
				AppStorageUtilitiesModule.flush()
			end)
		end
		if type(PendingSsoLinkedToast) ~= "table" then
			return nil
		end
		local Provider = PendingSsoLinkedToast.provider
		local QueuedAt = PendingSsoLinkedToast.queuedAt
		
		if type(Provider) == "string" and Set[Provider] and type(QueuedAt) == "number" then
			local Elapsed = os.time() - QueuedAt
			
			return if Elapsed < 0 or Elapsed > 600 then nil else Provider
		else
			return nil
		end
	end
}