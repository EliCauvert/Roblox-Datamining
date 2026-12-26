-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.HttpClient)
local CreatorApiHttpModule = require(Parent.DataHydration.CreatorApiHttp)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceManageDevProductModule1 = FFlagBuildExperienceManageDevProductModule or FFlagBuildExperienceMonetizationNativeUIModule

local function getHeader(Headers, Text: string)
	if Headers == nil then
		return nil
	end
	for i, Header in Headers do
		if string.lower(i) == string.lower(Text) then
			return Header
		end
	end
	return nil
end

local function getCsrfToken(Str) --[[ Line: 33 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: getHeader (copy)
	return (getHeader(Str.headers, "x-csrf-token"))
end

local function withoutQuery(Text: string): string --[[ Line: 37 | Recovered 5 calls inlined by the compiler ]]
	return string.match(Text, "^[^?]+") or Text
end

local function getRequestId(Str) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getHeader (copy)
	return getHeader(Str.headers, "x-request-id") or getHeader(Str.headers, "x-correlation-id")
end

local function getResponseCode(Text: string) --[[ Line: 45 | Recovered 1 call inlined by the compiler ]]
	return if typeof(Text) == "table" then Text.statusCode else tonumber(string.match(Text, "status:%s*(%d%d%d)")) or tonumber(string.match(Text, "HTTP%s+(%d%d%d)"))
end

local function classifyStartFailure(p1): string
	local Lowered = string.lower((tostring(p1)))
	
	return if string.find(Lowered, "x-api-key", 1, true) then "missing-open-cloud-api-key" elseif string.find(Lowered, "accept", 1, true) and string.find(Lowered, "header", 1, true) then "restricted-accept-header" else "request-start-failure"
end

local function emit(p1, p2, p3)
	-- upvalues: FFlagBuildExperienceManageDevProductModule1 (copy)
	local Log = if p1 == nil then nil else p1.log
	
	if Log ~= nil then
		pcall(Log, p2)
		
		return
	end
	if FFlagBuildExperienceManageDevProductModule1 and p3 then
		warn(p2)
	end
end

local function reportRequestStart(p1, p2, p3)
	-- upvalues: getHeader (copy), withoutQuery (copy)
	local DeveloperProduct = if p1 == nil or p1.label == nil then "DeveloperProduct" else p1.label
	local ContentType = getHeader(p2.headers, "content-type") or "<none>"
	local Url: string = p2.url
	local Message: string = `[{DeveloperProduct}] request transport=RequestInternal method={p2.method} url={withoutQuery(Url)} contentType={ContentType} retryCount={p3}`
	local Log = if p1 == nil then nil else p1.log
	
	if Log ~= nil then
		pcall(Log, Message)
	end
end

local function reportResponse(p1, p2, p3, p4, p5: string, p6)
	-- upvalues: getHeader (copy), FFlagBuildExperienceManageDevProductModule1 (copy), getResponseCode (copy), getRequestId (copy), getCsrfToken (copy), withoutQuery (copy)
	local DeveloperProduct = if p1 == nil or p1.label == nil then "DeveloperProduct" else p1.label
	local ResponseCode = getResponseCode(p5)
	local RequestId = if typeof(p5) == "table" then getRequestId(p5) else nil
	local HasCsrfToken: boolean = typeof(p5) == "table" and getCsrfToken(p5) ~= nil
	local Url: string = p2.url
	local Message: string = `[{DeveloperProduct}] response transport=RequestInternal method={p2.method} url={withoutQuery(Url)} responseCode={tostring(ResponseCode)} requestId={RequestId or "none"} csrfTokenPresent={tostring(HasCsrfToken)} retryCount={p3} willRetry={tostring(p6)} transportSuccess={tostring(p4)}`
	local NoP13: boolean = not p4 or (ResponseCode == nil or ResponseCode >= 400)
	local Log = if p1 == nil then nil else p1.log
	
	if Log ~= nil then
		pcall(Log, Message)
		
		return
	end
	if FFlagBuildExperienceManageDevProductModule1 and NoP13 then
		warn(Message)
	end
end

local function reportStartFailure(p1, p2, p3, p4)
	-- upvalues: classifyStartFailure (copy), FFlagBuildExperienceManageDevProductModule1 (copy), withoutQuery (copy)
	local Url: string = p2.url
	local Message: string = `[{if p1 == nil or p1.label == nil then "DeveloperProduct" else p1.label}] request transport=RequestInternal method={p2.method} url={withoutQuery(Url)} retryCount={p3} startFailure={classifyStartFailure(p4)}`
	local Log = if p1 == nil then nil else p1.log
	
	if Log ~= nil then
		pcall(Log, Message)
		
		return
	end
	if FFlagBuildExperienceManageDevProductModule1 then
		warn(Message)
	end
end

local function withCsrfRetry(p5, p6)
	-- upvalues: getHeader (copy), reportResponse (copy), classifyStartFailure (copy), FFlagBuildExperienceManageDevProductModule1 (copy), withoutQuery (copy), getCsrfToken (copy)
	return {
		request = function(p7, Callback)
			-- upvalues: p6 (copy), getHeader (upval), p5 (copy), reportResponse (upval), classifyStartFailure (upval), FFlagBuildExperienceManageDevProductModule1 (upval), withoutQuery (upval), getCsrfToken (upval)
			local Flag = false
			local List = {}
			
			local function startAttempt(p8, p9)
				-- upvalues: p6 (upval), getHeader (upval), p5 (upval), Flag (ref), reportResponse (upval), startAttempt (copy), Callback (copy), classifyStartFailure (upval), FFlagBuildExperienceManageDevProductModule1 (upval), List (copy), withoutQuery (upval), getCsrfToken (upval)
				local v1 = p6
				local DeveloperProduct = if v1 == nil or v1.label == nil then "DeveloperProduct" else v1.label
				local ContentType = getHeader(p8.headers, "content-type") or "<none>"
				local Url: string = p8.url
				local Message: string = `[{DeveloperProduct}] request transport=RequestInternal method={p8.method} url={withoutQuery(Url)} contentType={ContentType} retryCount={p9}`
				local Log = if v1 == nil then nil else v1.log
				
				if Log ~= nil then
					pcall(Log, Message)
				end
				local Flag1 = false
				local Success, Result = pcall(p5.request, p8, function(p10, p11)
					-- upvalues: Flag1 (ref), Flag (upval), p9 (copy), getHeader (upval), reportResponse (upval), p6 (upval), p8 (copy), startAttempt (upval), Callback (upval), getCsrfToken (upval)
					Flag1 = true
					
					if Flag then return end
					local v2 = if p10 and typeof(p11) == "table" and p9 == 0 then getCsrfToken(p11) else nil
					local Enabled: boolean = if p10 and typeof(p11) == "table" and p11.statusCode == 403 then v2 ~= nil else false
					reportResponse(p6, p8, p9, p10, p11, Enabled)
					
					if not Enabled then
						Callback(p10, p11)
						
						return
					end
					local Headers = {}
					
					if p8.headers ~= nil then
						for i, Header in p8.headers do
							Headers[i] = Header
						end
					end
					Headers["x-csrf-token"] = v2
					startAttempt({
						url = p8.url,
						method = p8.method,
						headers = Headers,
						body = p8.body,
						onMessage = p8.onMessage,
						priority = p8.priority
					}, p9 + 1)
				end)
				
				if not Success then
					if not Flag1 then
						local Url1: string = p8.url
						local Message1: string = `[{if p6 == nil or p6.label == nil then "DeveloperProduct" else p6.label}] request transport=RequestInternal method={p8.method} url={withoutQuery(Url1)} retryCount={p9} startFailure={classifyStartFailure(Result)}`
						local Log1 = if p6 == nil then nil else p6.log
						
						if Log1 == nil then
							if FFlagBuildExperienceManageDevProductModule1 then
								warn(Message1)
							end
						else
							pcall(Log1, Message1)
						end
					end
					error(Result, 0)
				end
				table.insert(List, Result)
			end
			
			startAttempt(p7, 0)
			
			return function()
				-- upvalues: Flag (ref), List (copy)
				if Flag then return end
				Flag = true
				
				for _, Value in List do
					Value()
				end
			end
		end
	}
end

return function(p10, p11)
	-- upvalues: CreatorApiHttpModule (copy), getHeader (copy), reportResponse (copy), classifyStartFailure (copy), FFlagBuildExperienceManageDevProductModule1 (copy)
	local WithoutRestrictedAcceptHeaderResult = CreatorApiHttpModule.withoutRestrictedAcceptHeader(p10)
	
	return {
		request = function(p12, Callback)
			-- upvalues: p11 (copy), getHeader (upval), WithoutRestrictedAcceptHeaderResult (copy), reportResponse (upval), classifyStartFailure (upval), FFlagBuildExperienceManageDevProductModule1 (upval)
			local Flag = false
			local List = {}
			
			local function startAttempt(p13, p14)
				-- upvalues: p11 (upval), getHeader (upval), WithoutRestrictedAcceptHeaderResult (upval), Flag (ref), reportResponse (upval), startAttempt (copy), Callback (copy), classifyStartFailure (upval), FFlagBuildExperienceManageDevProductModule1 (upval), List (copy), withoutQuery (upval), getCsrfToken (upval)
				local v2 = p11
				local DeveloperProduct = if v2 == nil or v2.label == nil then "DeveloperProduct" else v2.label
				local ContentType = getHeader(p13.headers, "content-type") or "<none>"
				local Url: string = p13.url
				local Message: string = `[{DeveloperProduct}] request transport=RequestInternal method={p13.method} url={withoutQuery(Url)} contentType={ContentType} retryCount={p14}`
				local Log = if v2 == nil then nil else v2.log
				
				if Log ~= nil then
					pcall(Log, Message)
				end
				local Flag1 = false
				local Success, Result = pcall(WithoutRestrictedAcceptHeaderResult.request, p13, function(p15, p16)
					-- upvalues: Flag1 (ref), Flag (upval), p14 (copy), getHeader (upval), reportResponse (upval), p11 (upval), p13 (copy), startAttempt (upval), Callback (upval), getCsrfToken (upval)
					Flag1 = true
					
					if Flag then return end
					local v3 = if p15 and typeof(p16) == "table" and p14 == 0 then getCsrfToken(p16) else nil
					local Enabled: boolean = if p15 and typeof(p16) == "table" and p16.statusCode == 403 then v3 ~= nil else false
					reportResponse(p11, p13, p14, p15, p16, Enabled)
					
					if not Enabled then
						Callback(p15, p16)
						
						return
					end
					local Headers = {}
					
					if p13.headers ~= nil then
						for i, Header in p13.headers do
							Headers[i] = Header
						end
					end
					Headers["x-csrf-token"] = v3
					startAttempt({
						url = p13.url,
						method = p13.method,
						headers = Headers,
						body = p13.body,
						onMessage = p13.onMessage,
						priority = p13.priority
					}, p14 + 1)
				end)
				
				if not Success then
					if not Flag1 then
						local Url1: string = p13.url
						local Message1: string = `[{if p11 == nil or p11.label == nil then "DeveloperProduct" else p11.label}] request transport=RequestInternal method={p13.method} url={withoutQuery(Url1)} retryCount={p14} startFailure={classifyStartFailure(Result)}`
						local Log1 = if p11 == nil then nil else p11.log
						
						if Log1 == nil then
							if FFlagBuildExperienceManageDevProductModule1 then
								warn(Message1)
							end
						else
							pcall(Log1, Message1)
						end
					end
					error(Result, 0)
				end
				table.insert(List, Result)
			end
			
			startAttempt(p12, 0)
			
			return function()
				-- upvalues: Flag (ref), List (copy)
				if Flag then return end
				Flag = true
				
				for _, Value in List do
					Value()
				end
			end
		end
	}
end