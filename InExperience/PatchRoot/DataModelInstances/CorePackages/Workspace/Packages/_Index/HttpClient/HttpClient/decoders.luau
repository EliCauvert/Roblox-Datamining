-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local HttpService = game:GetService("HttpService")
local ParseApiErrorModule = require(script.Parent.parseApiError)
local ParseLegacyErrorModule = require(script.Parent.parseLegacyError)
local _ = require(script.Parent.types)
local IsSuccessFunction = require(script.Parent.httpStatus).isSuccess

local function bodyToString(Buf)
	if Buf == nil then
		return nil
	elseif typeof(Buf) == "buffer" then
		return buffer.tostring(Buf)
	else
		return Buf
	end
end

local function tryJsonDecode(Buf) --[[ Line: 21 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	local Text = if Buf == nil then nil elseif typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf
	
	if Text == nil or Text == "" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
		
		return if Success then Result else nil
	end
end

return {
	decodeJson = function(Callback)
		-- upvalues: HttpService (copy), ParseApiErrorModule (copy), IsSuccessFunction (copy), tryJsonDecode (copy)
		return function(p1)
			-- upvalues: HttpService (upval), ParseApiErrorModule (upval), IsSuccessFunction (upval), Callback (copy), tryJsonDecode (upval)
			local ResponseBody = p1.responseBody
			local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
			local ParseApiErrorModuleResult = ParseApiErrorModule(TryJsonDecodeResult)
			
			if ParseApiErrorModuleResult then
				return nil, `api error {ParseApiErrorModuleResult.code}: {ParseApiErrorModuleResult.message}`, ParseApiErrorModuleResult.code
			elseif IsSuccessFunction(p1.statusCode) then
				return Callback(TryJsonDecodeResult), nil, nil
			else
				local ResponseBody1 = p1.responseBody
				
				return nil, `http {p1.statusCode}: {(if ResponseBody1 == nil then nil elseif typeof(ResponseBody1) == "buffer" then buffer.tostring(ResponseBody1) else ResponseBody1) or ""}`, p1.statusCode
			end
		end
	end,
	decodeLegacyJson = function(Callback)
		-- upvalues: HttpService (copy), ParseLegacyErrorModule (copy), IsSuccessFunction (copy), tryJsonDecode (copy)
		return function(p1)
			-- upvalues: HttpService (upval), ParseLegacyErrorModule (upval), IsSuccessFunction (upval), Callback (copy), tryJsonDecode (upval)
			local ResponseBody = p1.responseBody
			local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
			local ParseLegacyErrorModuleResult = ParseLegacyErrorModule(TryJsonDecodeResult)
			
			if ParseLegacyErrorModuleResult then
				local Error = ParseLegacyErrorModuleResult.errors[1]
				
				return nil, `api error {Error.code}: {Error.message}`, Error.code
			elseif IsSuccessFunction(p1.statusCode) then
				return Callback(TryJsonDecodeResult), nil, nil
			else
				local ResponseBody1 = p1.responseBody
				
				return nil, `http {p1.statusCode}: {(if ResponseBody1 == nil then nil elseif typeof(ResponseBody1) == "buffer" then buffer.tostring(ResponseBody1) else ResponseBody1) or ""}`, p1.statusCode
			end
		end
	end
}