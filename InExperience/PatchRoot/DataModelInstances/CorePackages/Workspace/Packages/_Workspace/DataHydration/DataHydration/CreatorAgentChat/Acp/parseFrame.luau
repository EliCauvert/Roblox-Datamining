-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.Parent.types)

local function trim(Text: string) --[[ Line: 10 | Recovered 2 calls inlined by the compiler ]]
	return (Text:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function stripFrame(p1: string)
	-- upvalues: trim (copy)
	local TrimResult = trim(p1)
	
	if TrimResult == "" then
		return nil
	end
	if TrimResult:sub(1, 1) == ":" then
		return nil
	end
	if TrimResult:sub(1, 5) == "data:" then
		TrimResult = trim(TrimResult:sub(6))
		
		if TrimResult == "" or TrimResult == "[DONE]" then
			return nil
		end
	end
	return TrimResult
end

return function(p1)
	-- upvalues: stripFrame (copy), HttpService (copy)
	local StripFrameResult = stripFrame(p1)
	
	if StripFrameResult == nil then
		return nil
	end
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, StripFrameResult)
	
	if not Success or typeof(Result) ~= "table" then
		return nil
	elseif Result.jsonrpc == nil then
		return nil
	else
		local IsNotMethodMatch: boolean = typeof(Result.method) == "string" and Result.method ~= ""
		local HasId = Result.id ~= nil
		local IsTable = typeof(Result.error) == "table"
		
		if IsNotMethodMatch and not HasId then
			local Params = Result.params
			
			return if Params == nil or typeof(Params) == "table" then {
				kind = "notification",
				notification = { method = Result.method, params = Params or {} }
			} else nil
		else
			return if HasId and IsTable and not IsNotMethodMatch then {
				kind = "response",
				response = {
					result = nil,
					jsonrpc = Result.jsonrpc,
					id = Result.id,
					error = Result.error
				}
			} else nil
		end
	end
end