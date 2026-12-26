-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: AppStorageService (copy), HttpService (copy), Module (copy)
	local Data = {
		_appStorageService = p1 or AppStorageService,
		_httpService = HttpService,
		_jsonDecodeCache = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:getCachedJsonForKey(p1, p2)
	local DecodeInternalResult = nil
	if self._jsonDecodeCache[p1] == nil or p2 then
		DecodeInternalResult = self:decodeInternal(p1)
		self._jsonDecodeCache[p1] = DecodeInternalResult
	else
		DecodeInternalResult = self._jsonDecodeCache[p1]
	end
	return DecodeInternalResult.result
end

function Module.decodeInternal(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1._appStorageService:GetItem(p2)
	end)
	
	if Success then
		local Success1, Result1 = pcall(function()
			-- upvalues: p1 (copy), Result (copy)
			return p1._httpService:JSONDecode(Result)
		end)
		
		return if Success1 then { result = Result1 } else { result = nil }
	else
		return { result = nil }
	end
end

Module.default = Module.new(nil)

return Module