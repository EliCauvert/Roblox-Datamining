local _ = script:FindFirstAncestor("HttpClient").Parent
local HttpService = game:GetService("HttpService")

local function parseApiError(p1)
	if typeof(p1) == "table" then
		local Code = p1.code
		local Message = p1.message
		
		return if typeof(Code) == "number" and typeof(Message) == "string" then { code = Code, message = Message, details = p1.details } else nil
	else
		return nil
	end
end

local function parseLegacyError(p1)
	if typeof(p1) ~= "table" then
		return nil
	end
	local Errors = p1.errors
	
	if typeof(Errors) ~= "table" then
		return nil
	end
	local Errors1 = {}
	
	for _, _error in Errors do
		if typeof(_error) == "table" then
			local Code = _error.code
			local Message = _error.message
			
			if typeof(Code) == "number" and typeof(Message) == "string" then
				table.insert(Errors1, {
					code = Code,
					message = Message,
					userFacingMessage = _error.userFacingMessage,
					field = _error.field
				})
			end
		end
	end
	return if #Errors1 == 0 then nil else { errors = Errors1 }
end

local function _(Buf)
	return if Buf == nil then nil elseif typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf
end

local _ = function(Buf)
	-- upvalues: HttpService (copy)
	local Text = if Buf == nil then nil elseif typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf
	
	if Text == nil or Text == "" then
		return nil, false
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
		
		return if Success then Result else nil, not Success
	end
end

local function envelopeFailure(p2)
	-- upvalues: parseApiError (copy), parseLegacyError (copy)
	local ParseApiErrorResult = parseApiError(p2)
	
	if ParseApiErrorResult then
		return `api error {ParseApiErrorResult.code}: {ParseApiErrorResult.message}`, ParseApiErrorResult.code
	end
	local ParseLegacyErrorResult = parseLegacyError(p2)
	
	if ParseLegacyErrorResult then
		local Error1 = ParseLegacyErrorResult.errors[1]
		
		return `api error {Error1.code}: {Error1.message}`, Error1.code
	else
		return nil, nil
	end
end

return {
	isJsonResponse = function(p2): boolean
		local ContentType = if p2.headers then p2.headers["content-type"] else nil
		
		return ContentType ~= nil and string.find(string.lower(ContentType), "json", 1, true) ~= nil
	end,
	isSuccess = function(p2: number): boolean
		return p2 == 304 or p2 >= 200 and p2 < 300
	end,
	legacyErrorCodes = function(p2)
		-- upvalues: HttpService (copy)
		local Codes = {}
		
		if p2 == nil then
			return Codes
		end
		local ResponseBody = p2.responseBody
		local Text = if ResponseBody == nil then nil elseif typeof(ResponseBody) == "buffer" then buffer.tostring(ResponseBody) else ResponseBody
		local v1 = nil
		
		if Text == nil or Text == "" then
			v1 = nil
		else
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
			v1 = if Success then Result else nil
			local _ = not Success
		end
		local Errors = if typeof(v1) == "table" then v1.errors else nil
		
		if typeof(Errors) == "table" then
			for _, _error in Errors do
				local Code = if typeof(_error) == "table" then _error.code else nil
				
				if typeof(Code) == "number" then
					table.insert(Codes, Code)
				end
			end
		end
		return Codes
	end,
	encodeJson = function(Input)
		-- upvalues: HttpService (copy)
		return HttpService:JSONEncode(Input), "application/json"
	end,
	getUserAgent = function()
		-- upvalues: HttpService (copy)
		return HttpService:GetUserAgent()
	end,
	tryJsonDecode = function(Buf)
		-- upvalues: HttpService (copy)
		local Text = if Buf == nil then nil elseif typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf
		
		if Text == nil or Text == "" then
			return nil
		else
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
			local _ = not Success
			
			return if Success then Result else nil
		end
	end,
	encodeRaw = function(p3)
		return function(p4)
			-- upvalues: p3 (copy)
			local ValueType = typeof(p4)
			
			if ValueType ~= "string" and ValueType ~= "buffer" then
				error(`encodeRaw: expected string or buffer body, got {ValueType}`)
			end
			return p4, p3
		end
	end,
	jsonEnvelopeFailure = function(p3)
		-- upvalues: envelopeFailure (copy), HttpService (copy)
		local ResponseBody = p3.responseBody
		local Text = if ResponseBody == nil then nil elseif typeof(ResponseBody) == "buffer" then buffer.tostring(ResponseBody) else ResponseBody
		local v2 = nil
		
		if Text == nil or Text == "" then
			v2 = nil
		else
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
			v2 = if Success then Result else nil
			local _ = not Success
		end
		return envelopeFailure(v2)
	end,
	decodeJson = function(Callback)
		-- upvalues: HttpService (copy), parseApiError (copy), parseLegacyError (copy)
		return function(p3)
			-- upvalues: HttpService (upval), parseApiError (upval), parseLegacyError (upval), Callback (copy)
			local ResponseBody = p3.responseBody
			local Text = if ResponseBody == nil then nil elseif typeof(ResponseBody) == "buffer" then buffer.tostring(ResponseBody) else ResponseBody
			local v2 = nil
			local v3 = nil
			
			if Text == nil or Text == "" then
				v2 = nil
				v3 = false
			else
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, Text)
				v2 = if Success then Result else nil
				v3 = not Success
			end
			local ParseApiErrorResult = parseApiError(v2)
			local Message = nil
			local Code = nil
			
			if ParseApiErrorResult then
				Message = `api error {ParseApiErrorResult.code}: {ParseApiErrorResult.message}`
				Code = ParseApiErrorResult.code
			else
				local ParseLegacyErrorResult = parseLegacyError(v2)
				
				if ParseLegacyErrorResult then
					local Error1 = ParseLegacyErrorResult.errors[1]
					Message = `api error {Error1.code}: {Error1.message}`
					Code = Error1.code
				else
					Message = nil
					Code = nil
				end
			end
			if Message then
				return nil, Message, Code
			end
			local StatusCode: number = p3.statusCode
			
			if StatusCode ~= 304 and (StatusCode < 200 or StatusCode >= 300) then
				local ResponseBody1 = p3.responseBody
				
				return nil, `http {p3.statusCode}: {(if ResponseBody1 == nil then nil elseif typeof(ResponseBody1) == "buffer" then buffer.tostring(ResponseBody1) else ResponseBody1) or ""}`, p3.statusCode
			elseif v3 then
				return nil, `http {p3.statusCode}: response body is not valid JSON`, p3.statusCode
			else
				return Callback(v2), nil, nil
			end
		end
	end
}