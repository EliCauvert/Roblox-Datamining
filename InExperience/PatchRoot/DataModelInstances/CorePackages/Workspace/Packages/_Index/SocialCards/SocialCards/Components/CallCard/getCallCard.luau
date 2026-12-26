-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("SocialCards").Parent
local UrlBuilderModule = require(Parent.UrlBuilder)
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local _ = require(script.Parent.parseCallCard)
local UrlBuilder = UrlBuilderModule.UrlBuilder
local UrlBase = UrlBuilderModule.UrlBase

return function(CallId, Callback)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy)
	HttpService:RequestInternal({
		Method = "GET",
		Headers = { Accept = "application/json" },
		Url = UrlBuilder.new({
			path = "call/v2/get-call-card",
			base = UrlBase.APIS,
			query = { callId = CallId }
		})()
	}):Start(function(_, p1)
		-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (upval), HttpService (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), Callback (copy)
		if p1.StatusCode == 200 then
			if not FFlagFriendsCallingDebugTraceLuaModule then
				Callback(HttpService:JSONDecode(p1.Body))
				
				return
			end
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), p1 (copy)
				return HttpService:JSONDecode(p1.Body)
			end)
			
			if Success and (typeof(Result) == "table" and (typeof(Result.callCard) == "table" and typeof(Result.callCard.status) == "string")) then
				Callback(Result)
			else
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.CallCardRefreshDecodeFailed, FriendsCallingTelemetryEventTypeModule.Error, CallId, {
					error = if Success then "invalid callCard" else tostring(Result)
				})
			end
		elseif FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.CallCardRefreshFailed, FriendsCallingTelemetryEventTypeModule.Error, CallId, {
				httpStatus = p1.StatusCode,
				httpError = if p1.HttpError == nil then nil else tostring(p1.HttpError),
				error = p1.ErrorMessage
			})
		end
	end)
end