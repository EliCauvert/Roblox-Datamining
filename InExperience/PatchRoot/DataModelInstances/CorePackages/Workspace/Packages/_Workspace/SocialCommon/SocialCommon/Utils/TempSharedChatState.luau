local HttpService = game:GetService("HttpService")
local Flag = false

local function _()
	local Success, Result = pcall(function()
		return game:GetService("AppStorageService")
	end)
	
	return if Success then Result else nil
end

local function readAll()
	-- upvalues: Flag (ref), HttpService (copy)
	local Success, Result = pcall(function()
		return game:GetService("AppStorageService")
	end)
	local Result1 = if Success then Result else nil
	local Flag1 = nil
	
	if Flag then
		local Result2
		Flag1, Result2 = pcall(function()
			return game:GetEngineFeature("RegisterTCEducationBannerImpressionsCountKey")
		end)
		
		if Flag1 then
			Flag1 = false
			
			if Result2 == true then
				local Success1, Result3 = pcall(function()
					return game:GetService("AppStorageService")
				end)
				Flag1 = (if Success1 then Result3 else nil) ~= nil
			end
		end
	else
		Flag1 = false
	end
	if not Flag1 or Result1 == nil then
		return {}
	end
	local Success2, Result4 = pcall(function()
		-- upvalues: Result1 (copy)
		return Result1:GetItem("TCEducationBannerImpressionsCount")
	end)
	
	if Success2 and type(Result4) == "string" and Result4 ~= "" then
		local Success3, Result5 = pcall(function()
			-- upvalues: HttpService (upval), Result4 (copy)
			return HttpService:JSONDecode(Result4)
		end)
		
		return if Success3 and type(Result5) == "table" then Result5 else {}
	else
		return {}
	end
end

return {
	enable = function()
		-- upvalues: Flag (ref)
		Flag = true
	end,
	isAvailable = function(): boolean
		-- upvalues: Flag (ref)
		if not Flag then
			return false
		end
		local Success, Result = pcall(function()
			return game:GetEngineFeature("RegisterTCEducationBannerImpressionsCountKey")
		end)
		
		if Success then
			Success = false
			
			if Result == true then
				local Success1, Result1 = pcall(function()
					return game:GetService("AppStorageService")
				end)
				Success = (if Success1 then Result1 else nil) ~= nil
			end
		end
		return Success
	end,
	read = function(p1)
		-- upvalues: readAll (copy)
		return readAll()[p1]
	end,
	write = function(Key, p1)
		-- upvalues: Flag (ref), readAll (copy), HttpService (copy)
		local Success, Result = pcall(function()
			return game:GetService("AppStorageService")
		end)
		local Result1 = if Success then Result else nil
		local Flag1 = nil
		
		if Flag then
			local Result2
			Flag1, Result2 = pcall(function()
				return game:GetEngineFeature("RegisterTCEducationBannerImpressionsCountKey")
			end)
			
			if Flag1 then
				Flag1 = false
				
				if Result2 == true then
					local Success1, Result3 = pcall(function()
						return game:GetService("AppStorageService")
					end)
					Flag1 = (if Success1 then Result3 else nil) ~= nil
				end
			end
		else
			Flag1 = false
		end
		if Flag1 and Result1 ~= nil then
			local All = readAll()
			All[Key] = p1
			pcall(function()
				-- upvalues: Result1 (copy), HttpService (upval), All (copy)
				Result1:SetItem("TCEducationBannerImpressionsCount", HttpService:JSONEncode(All))
			end)
			
			return
		end
	end,
	subscribe = function(p1, Callback)
		-- upvalues: Flag (ref), readAll (copy)
		local Success, Result = pcall(function()
			return game:GetService("AppStorageService")
		end)
		local Result1 = if Success then Result else nil
		local Flag1 = nil
		
		if Flag then
			local Result2
			Flag1, Result2 = pcall(function()
				return game:GetEngineFeature("RegisterTCEducationBannerImpressionsCountKey")
			end)
			
			if Flag1 then
				Flag1 = false
				
				if Result2 == true then
					local Success1, Result3 = pcall(function()
						return game:GetService("AppStorageService")
					end)
					Flag1 = (if Success1 then Result3 else nil) ~= nil
				end
			end
		else
			Flag1 = false
		end
		if Flag1 and Result1 ~= nil then
			local Success2, Result4 = pcall(function()
				-- upvalues: Result1 (copy), readAll (upval), p1 (copy), Callback (copy)
				return Result1.ItemWasSet:Connect(function(Key)
					-- upvalues: readAll (upval), p1 (upval), Callback (upval)
					if Key == "TCEducationBannerImpressionsCount" then
						local AllEntry = readAll()[p1]
						
						if AllEntry ~= nil then
							Callback(AllEntry)
						end
					end
				end)
			end)
			
			return if Success2 then function()
				-- upvalues: Result4 (copy)
				Result4:Disconnect()
			end else function() end
		else
			return function() end
		end
	end
}