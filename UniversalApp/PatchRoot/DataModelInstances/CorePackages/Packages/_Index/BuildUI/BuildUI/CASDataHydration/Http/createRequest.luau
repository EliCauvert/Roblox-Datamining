local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)
local CreateSignalFunction = require(script:FindFirstAncestor("BuildUI").Parent.Signals).createSignal

local function encodeJson(Input)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode(Input), "application/json"
end

local function _(p1, p2)
	local Success, Result, Result3, Result4 = pcall(p1, p2)
	
	if Success then
		return Result, Result3, Result4
	else
		return nil, `decode error: {tostring(Result)}`, nil
	end
end

return function(p1)
	-- upvalues: encodeJson (copy), CreateSignalFunction (copy)
	local Encode = p1.encode or encodeJson
	local Signal, Signal2 = CreateSignalFunction({ status = "pending" })
	local Headers = { Accept = "application/json" }
	
	if p1.headers then
		for i, header in p1.headers do
			Headers[i] = header
		end
	end
	local Body = nil
	
	if p1.body ~= nil then
		local EncodeResult2
		Body, EncodeResult2 = Encode(p1.body)
		Headers["Content-Type"] = Headers["Content-Type"] or EncodeResult2
	end
	local Flag = false
	local RequestResult = nil
	
	local function _(p2)
		-- upvalues: Flag (ref), Signal2 (copy)
		if not Flag then
			Flag = true
			Signal2({ status = "failed", error = `transport error: {p2}` })
			
			return
		end
	end
	
	local function settleResponse(Response)
		-- upvalues: Flag (ref), p1 (copy), Signal2 (copy)
		if Flag then return end
		Flag = true
		local Success, Result, Result3, Result4 = pcall(p1.decode, Response)
		local Result1 = nil
		local ErrorCode = nil
		local DecodeName = nil
		
		if Success then
			Result1 = Result
			DecodeName = Result3
			ErrorCode = Result4
		else
			Result1 = nil
			DecodeName = `decode error: {tostring(Result)}`
			ErrorCode = nil
		end
		if DecodeName == nil then
			Signal2({
				status = "succeeded",
				result = Result1,
				response = Response
			})
			
			return
		else
			Signal2({
				status = "failed",
				error = DecodeName,
				errorCode = ErrorCode,
				response = Response
			})
		end
	end
	
	local Success, Result = pcall(function()
		-- upvalues: RequestResult (ref), p1 (copy), Headers (copy), Body (ref), settleResponse (copy), Flag (ref), Signal2 (copy)
		RequestResult = p1.networkImpl.request({
			url = p1.url,
			method = p1.method,
			headers = Headers,
			body = Body,
			onMessage = p1.onMessage,
			priority = p1.priority
		}, function(p2, Response)
			-- upvalues: settleResponse (upval), Flag (upval), Signal2 (upval)
			if p2 then
				settleResponse(Response)
				
				return
			end
			local Text = tostring(Response)
			
			if not Flag then
				Flag = true
				Signal2({ status = "failed", error = `transport error: {Text}` })
				
				return
			end
		end)
	end)
	
	if not Success then
		local Text = tostring(Result)
		
		if not Flag then
			Flag = true
			Signal2({ status = "failed", error = `transport error: {Text}` })
		end
	end
	return {
		state = Signal,
		dispose = function()
			-- upvalues: Flag (ref), RequestResult (ref)
			if Flag then return end
			Flag = true
			local Callback: () -> () = RequestResult
			
			if Callback ~= nil then
				Callback()
			end
		end
	}
end