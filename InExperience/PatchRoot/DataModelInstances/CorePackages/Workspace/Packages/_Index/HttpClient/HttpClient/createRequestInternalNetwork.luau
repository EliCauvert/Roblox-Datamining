-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)
local FFlagHttpClientMrRouterHeadersModule = require(script.Parent.Flags.FFlagHttpClientMrRouterHeaders)
local MrRouterHeadersModule = if FFlagHttpClientMrRouterHeadersModule then require(script:FindFirstAncestor("HttpClient").Parent.MrRouterHeaders) else nil

local function toLowerKeyedHeaders(Headers)
	if typeof(Headers) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, Header in Headers do
		T[tostring(i):lower()] = tostring(Header)
	end
	return T
end

return function(p1)
	-- upvalues: FFlagHttpClientMrRouterHeadersModule (copy), MrRouterHeadersModule (ref), HttpService (copy), toLowerKeyedHeaders (copy)
	local TransportFailuresAsResponses = p1 ~= nil and p1.transportFailuresAsResponses
	
	return {
		request = function(p2, Callback)
			-- upvalues: FFlagHttpClientMrRouterHeadersModule (upval), MrRouterHeadersModule (upval), HttpService (upval), TransportFailuresAsResponses (copy), toLowerKeyedHeaders (upval)
			local RequestInternalResult = HttpService:RequestInternal({
				Url = p2.url,
				Method = p2.method,
				Headers = if FFlagHttpClientMrRouterHeadersModule then MrRouterHeadersModule.injectMrRouterHeaders(p2.headers) else p2.headers,
				Body = p2.body,
				OnMessage = p2.onMessage,
				Priority = p2.priority
			})
			local Flag = false
			RequestInternalResult:Start(function(p3, p4)
				-- upvalues: Flag (ref), TransportFailuresAsResponses (upval), Callback (copy), toLowerKeyedHeaders (upval)
				if Flag then return end
				Flag = true
				
				if typeof(p4) == "table" and (p3 or TransportFailuresAsResponses) then
					local Stats = nil
					
					if typeof(p4.Stats) == "table" then
						Stats = {}
						
						for i, Stat in p4.Stats do
							if typeof(i) == "string" and typeof(Stat) == "number" then
								Stats[i] = Stat
							elseif i == "WasRequestRetried" and typeof(Stat) == "boolean" then
								Stats[i] = if Stat then 1 else 0
							end
						end
					end
					Callback(true, {
						statusCode = tonumber(p4.StatusCode) or 0,
						responseBody = p4.Body,
						headers = toLowerKeyedHeaders(p4.Headers),
						httpError = p4.HttpError,
						stats = Stats,
						wasTransportFailure = if TransportFailuresAsResponses then not p3 else nil
					})
				elseif TransportFailuresAsResponses then
					Callback(false, (tostring(p4 or "RequestInternal failed")))
				else
					Callback(false, (tostring(p4 and p4.StatusMessage or "RequestInternal failed")))
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), RequestInternalResult (copy)
				if not Flag then
					Flag = true
					pcall(function()
						-- upvalues: RequestInternalResult (upval)
						RequestInternalResult:Cancel()
					end)
				end
			end
		end
	}
end