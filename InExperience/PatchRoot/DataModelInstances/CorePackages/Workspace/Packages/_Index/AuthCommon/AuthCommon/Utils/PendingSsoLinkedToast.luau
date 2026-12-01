local HttpService = game:GetService("HttpService")
local AppStorageUtilitiesModule = require(script:FindFirstAncestor("AuthCommon").Utils.AppStorageUtilities)
local config = { google = true, apple = true }

local function _(List): boolean
	for i in List do
		if type(i) ~= "string" then
			return false
		end
	end
	return true
end

local _ = function()
	-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
		local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
		
		return if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then {} else HttpService:JSONDecode(AccountSwitcherMetadataMap)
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

local _ = function(p1)
	-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
	pcall(function()
		-- upvalues: AppStorageUtilitiesModule (upval), p1 (copy), HttpService (upval)
		AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(p1) == nil then "" else HttpService:JSONEncode(p1))
		AppStorageUtilitiesModule.flush()
	end)
end

local _ = function(PendingSsoLinkedToast)
	-- upvalues: config (copy)
	if type(PendingSsoLinkedToast) ~= "table" then
		return nil
	end
	local Provider = PendingSsoLinkedToast.provider
	local QueuedAt = PendingSsoLinkedToast.queuedAt
	
	if type(Provider) == "string" and config[Provider] and type(QueuedAt) == "number" then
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
			
			return if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then {} else HttpService:JSONDecode(AccountSwitcherMetadataMap)
		end)
		local v1 = nil
		
		if Success and type(Result) == "table" then
			local Flag = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag = false
					break
				end
			end
			if Flag then
				v1 = Result
				if v1 ~= nil then
					v1.PendingSsoLinkedToast = { provider = Provider, queuedAt = os.time() }
					pcall(function()
						-- upvalues: AppStorageUtilitiesModule (upval), v1 (copy), HttpService (upval)
						AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(v1) == nil then "" else HttpService:JSONEncode(v1))
						AppStorageUtilitiesModule.flush()
					end)
					
					return
				end
				return
			end
		end
		v1 = nil
	end,
	clear = function()
		-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			return if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then {} else HttpService:JSONDecode(AccountSwitcherMetadataMap)
		end)
		local v2 = nil
		
		if Success and type(Result) == "table" then
			local Flag = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag = false
					break
				end
			end
			if Flag then
				v2 = Result
				if v2 ~= nil and v2.PendingSsoLinkedToast ~= nil then
					v2.PendingSsoLinkedToast = nil
					pcall(function()
						-- upvalues: AppStorageUtilitiesModule (upval), v2 (copy), HttpService (upval)
						AppStorageUtilitiesModule.setAccountSwitcherMetadataMap(if next(v2) == nil then "" else HttpService:JSONEncode(v2))
						AppStorageUtilitiesModule.flush()
					end)
					
					return
				end
				return
			end
		end
		v2 = nil
	end,
	consume = function()
		-- upvalues: AppStorageUtilitiesModule (copy), HttpService (copy), config (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
			local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
			
			return if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then {} else HttpService:JSONDecode(AccountSwitcherMetadataMap)
		end)
		local v3 = nil
		
		if Success and type(Result) == "table" then
			local Flag = true
			
			for i in Result do
				if type(i) ~= "string" then
					Flag = false
					break
				end
			end
			if Flag then
				v3 = Result
				local PendingSsoLinkedToast = if v3 then v3.PendingSsoLinkedToast else nil
				
				if PendingSsoLinkedToast == nil then
					return nil
				end
				local Success1, Result1 = pcall(function()
					-- upvalues: AppStorageUtilitiesModule (upval), HttpService (upval)
					local AccountSwitcherMetadataMap = AppStorageUtilitiesModule.getAccountSwitcherMetadataMap()
					
					return if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then {} else HttpService:JSONDecode(AccountSwitcherMetadataMap)
				end)
				local Input = nil
				
				if Success1 and type(Result1) == "table" then
					local Flag1 = true
					
					for i1 in Result1 do
						if type(i1) ~= "string" then
							Flag1 = false
							break
						end
					end
					if Flag1 then
						Input = Result1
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
						
						if type(Provider) == "string" and config[Provider] and type(QueuedAt) == "number" then
							local Elapsed = os.time() - QueuedAt
							
							return if Elapsed < 0 or Elapsed > 600 then nil else Provider
						else
							return nil
						end
					end
				end
				Input = nil
			end
		end
		v3 = nil
	end
}