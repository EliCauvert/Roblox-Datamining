-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local ErrorsModule = require(script.Parent.Errors)
local OffersDebugLoggerModule = require(InExperienceOffers.Internal.OffersDebugLogger)
local LogCounterModule = require(InExperienceOffers.Internal.logCounter)
local GetAllUserOffersFailedCounterModule = require(InExperienceOffers.Events.GetAllUserOffersFailedCounter)
local _ = require(InExperienceOffers.Types)
local Text = Url.APIS_URL .. "checkout/v1/offers"

local function buildUserOffersUrl(List): string --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Url (copy), Text (copy)
	return `{Text}?{Url:makeQueryString({ featureKeys = table.concat(List, ",") })}`
end

return function(p1)
	-- upvalues: PromiseModule (copy), LogCounterModule (copy), GetAllUserOffersFailedCounterModule (copy), Url (copy), Text (copy), OffersDebugLoggerModule (copy), HttpRbxApiService (copy), ErrorsModule (copy), HttpService (copy), buildUserOffersUrl (copy)
	return PromiseModule.new(function(Callback1, Callback)
		-- upvalues: LogCounterModule (upval), GetAllUserOffersFailedCounterModule (upval), p1 (copy), Url (upval), Text (upval), OffersDebugLoggerModule (upval), HttpRbxApiService (upval), ErrorsModule (upval), HttpService (upval), buildUserOffersUrl (upval)
		local function rejectFetch(GetAllUserOffersHttpRequestFailed) --[[ Line: 51 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: LogCounterModule (upval), GetAllUserOffersFailedCounterModule (upval), Callback (copy)
			LogCounterModule(GetAllUserOffersFailedCounterModule, 1, { errorKind = GetAllUserOffersHttpRequestFailed.kind })
			Callback(GetAllUserOffersHttpRequestFailed)
		end
		
		task.spawn(function()
			-- upvalues: p1 (upval), Url (upval), Text (upval), OffersDebugLoggerModule (upval), HttpRbxApiService (upval), ErrorsModule (upval), LogCounterModule (upval), GetAllUserOffersFailedCounterModule (upval), Callback (copy), HttpService (upval), Callback1 (copy), rejectFetch (copy), buildUserOffersUrl (upval)
			local UserOffersUrl: string = buildUserOffersUrl(p1)
			OffersDebugLoggerModule.logLazy(function(): string
				-- upvalues: UserOffersUrl (copy)
				return "getAllUserOffers: GET " .. UserOffersUrl
			end)
			local StartTimerResult = OffersDebugLoggerModule.startTimer()
			local Success, Result = pcall(function()
				-- upvalues: HttpRbxApiService (upval), UserOffersUrl (copy)
				return HttpRbxApiService:GetAsyncFullUrl(UserOffersUrl)
			end)
			
			if not Success then
				OffersDebugLoggerModule.logElapsed("getAllUserOffers: HTTP error", StartTimerResult)
				OffersDebugLoggerModule.logLazy(function(): string
					-- upvalues: Result (copy)
					return "getAllUserOffers: HTTP error detail=" .. tostring(Result)
				end)
				local GetAllUserOffersHttpRequestFailed = ErrorsModule.networkError("getAllUserOffers: HTTP request failed", Result)
				rejectFetch(GetAllUserOffersHttpRequestFailed)
				
				return
			end
			OffersDebugLoggerModule.logElapsed("getAllUserOffers: HTTP response received", StartTimerResult)
			local Success1, Result1 = pcall(function()
				-- upvalues: HttpService (upval), Result (copy)
				return HttpService:JSONDecode(Result)
			end)
			
			if not Success1 then
				OffersDebugLoggerModule.logLazy(function(): string
					-- upvalues: Result1 (copy)
					return "getAllUserOffers: JSON parse error=" .. tostring(Result1)
				end)
				local GetAllUserOffersResponseBodyIsNotValidJson = ErrorsModule.parseError("getAllUserOffers: response body is not valid JSON", Result1)
				rejectFetch(GetAllUserOffersResponseBodyIsNotValidJson)
				
				return
			end
			if typeof(Result1) == "table" and typeof(Result1.offers) == "table" then
				Callback1(Result1)
			else
				OffersDebugLoggerModule.log("getAllUserOffers: schema error, missing offers")
				local GetAllUserOffersMalformedResponseExpectedOffers = ErrorsModule.schemaError("getAllUserOffers: malformed response, expected { offers = ... }", Result1)
				rejectFetch(GetAllUserOffersMalformedResponseExpectedOffers)
			end
		end)
	end)
end