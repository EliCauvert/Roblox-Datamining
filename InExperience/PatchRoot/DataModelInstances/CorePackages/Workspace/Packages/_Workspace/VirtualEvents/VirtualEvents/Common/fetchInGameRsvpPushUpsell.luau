-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local HttpService = game:GetService("HttpService")
local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local NotificationsUpsellModule = require(Parent.NotificationsUpsell)
local PromiseModule = require(Parent.Promise)
local UrlBuilderModule = require(Parent.UrlBuilder)
local UrlBuilder = UrlBuilderModule.UrlBuilder
local UrlBase = UrlBuilderModule.UrlBase
local _ = require(VirtualEvents.Common.InGameRsvpPushUpsellTypes)
local LoggerModule = require(VirtualEvents.logger)
local FIntInGameRsvpPushUpsellTimeoutMsModule = require(VirtualEvents.Flags.FIntInGameRsvpPushUpsellTimeoutMs)
local PromptType = {
	OsPrompt = "PushNotificationsUpsellInGameOsPrompt",
	Settings = "PushNotificationsUpsellInGameSettings"
}
local List = { "title", "body", "confirm" }
local Module = {
	PromptType = PromptType,
	_sendRequest = function(Options, Callback)
		-- upvalues: HttpService (copy)
		HttpService:RequestInternal(Options):Start(function(_, p1)
			-- upvalues: Callback (copy)
			Callback(p1)
		end)
	end,
	_buildClientAttributes = function()
		-- upvalues: NotificationsUpsellModule (copy)
		return NotificationsUpsellModule.PushPermissionClientAttributes.build()
	end
}

local function getPromptsUrl(Input): string
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy)
	return `{UrlBuilder.new({
		path = "modals-api/v1/prompts",
		base = UrlBase.APIS,
		query = {
			entryPoint = "InExperienceEventRsvpGoing",
			promptStyle = "Modal"
		}
	})()}&clientAttributes={HttpService:UrlEncode(HttpService:JSONEncode(Input))}`
end

local function asTable(CustomPrompts) --[[ Line: 84 | Recovered 4 calls inlined by the compiler ]]
	return if type(CustomPrompts) == "table" then CustomPrompts else nil
end

local function readTranslations(p1)
	-- upvalues: asTable (copy)
	local T = {}
	local AsTableResult = asTable(p1)
	local Translations = if AsTableResult then AsTableResult.translations or AsTableResult.Translations else nil
	local AsTableResult1 = asTable(Translations)
	
	if AsTableResult1 then
		for i, Value in AsTableResult1 do
			if type(i) == "string" and type(Value) == "string" then
				T[i] = Value
			end
		end
	end
	return T
end

local function parsePrompt(p2)
	-- upvalues: PromptType (copy), readTranslations (copy), List (copy), LoggerModule (copy), asTable (copy)
	local AsTableResult = asTable(p2)
	local CustomPrompts = if AsTableResult then AsTableResult.customPrompts else nil
	local AsTableResult1 = asTable(CustomPrompts)
	
	if AsTableResult1 == nil then
		return nil
	end
	local PromptTypeEntry = nil
	local AsTableResultEntry = nil
	for _, Path in { "OsPrompt", "Settings" } do
		PromptTypeEntry = PromptType[Path]
		AsTableResultEntry = AsTableResult1[PromptTypeEntry]
		
		if AsTableResultEntry ~= nil then
			local Translations = readTranslations(AsTableResultEntry)
			
			for _, Value in List do
				if Translations[Value] == nil or Translations[Value] == "" then
					LoggerModule:warning("In-game RSVP push upsell {} has no {} translation", PromptTypeEntry, Value)
					
					return nil
				end
			end
			return {
				promptType = PromptTypeEntry,
				path = Path,
				translations = Translations
			}
		end
	end
	return nil
end

local function request(Url, Method, Body)
	-- upvalues: PromiseModule (copy), Module (copy)
	return PromiseModule.new(function(Callback, Callback1)
		-- upvalues: Module (upval), Url (copy), Method (copy), Body (copy)
		Module._sendRequest({
			Url = Url,
			Method = Method,
			Headers = if Method == "POST" then { ["Content-Type"] = "application/json" } else { Accept = "application/json" },
			Body = Body
		}, function(p3)
			-- upvalues: Method (upval), Callback (copy), Callback1 (copy), Url (upval)
			local StatusCode: number = p3.StatusCode
			
			if if Method == "POST" then typeof(StatusCode) == "number" and (StatusCode >= 200 and StatusCode < 300) else StatusCode == 200 then
				Callback(p3)
			else
				Callback1(`{Method} {Url} failed: {tostring(p3.StatusCode)}`)
			end
		end)
	end)
end

function Module.fetch()
	-- upvalues: PromiseModule (copy), FIntInGameRsvpPushUpsellTimeoutMsModule (copy), LoggerModule (copy), Module (copy), getPromptsUrl (copy), HttpService (copy), parsePrompt (copy)
	return PromiseModule.new(function(Callback)
		-- upvalues: FIntInGameRsvpPushUpsellTimeoutMsModule (upval), LoggerModule (upval), Module (upval), getPromptsUrl (upval), PromiseModule (upval), HttpService (upval), parsePrompt (upval)
		local Flag = false
		
		local function settle(Result) --[[ Line: 164 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Flag (ref), Callback (copy)
			if not Flag then
				Flag = true
				Callback(Result)
			end
		end
		
		task.delay(FIntInGameRsvpPushUpsellTimeoutMsModule / 1000, function()
			-- upvalues: Flag (ref), LoggerModule (upval), FIntInGameRsvpPushUpsellTimeoutMsModule (upval), Callback (copy), settle (copy)
			if not Flag then
				LoggerModule:warning("In-game RSVP push upsell request timed out after {} ms", FIntInGameRsvpPushUpsellTimeoutMsModule)
				settle(nil)
			end
		end)
		Module._buildClientAttributes():andThen(function(Result)
			-- upvalues: getPromptsUrl (upval), PromiseModule (upval), Module (upval), HttpService (upval), parsePrompt (upval)
			if next(Result) == nil then
				return nil
			else
				local PromptsUrl = getPromptsUrl(Result)
				local Method = "GET"
				local Body = nil
				
				return PromiseModule.new(function(Callback, Callback1)
					-- upvalues: Module (upval), PromptsUrl (copy), Method (copy), Body (copy)
					Module._sendRequest({
						Url = PromptsUrl,
						Method = Method,
						Headers = if Method == "POST" then { ["Content-Type"] = "application/json" } else { Accept = "application/json" },
						Body = Body
					}, function(p3)
						-- upvalues: Method (upval), Callback (copy), Callback1 (copy), PromptsUrl (upval)
						local StatusCode: number = p3.StatusCode
						
						if if Method == "POST" then typeof(StatusCode) == "number" and (StatusCode >= 200 and StatusCode < 300) else StatusCode == 200 then
							Callback(p3)
						else
							Callback1(`{Method} {PromptsUrl} failed: {tostring(p3.StatusCode)}`)
						end
					end)
				end):andThen(function(Result)
					-- upvalues: HttpService (upval), PromiseModule (upval), parsePrompt (upval)
					local Success, Result1 = pcall(function()
						-- upvalues: HttpService (upval), Result (copy)
						return HttpService:JSONDecode(Result.Body)
					end)
					
					if Success then
						return (parsePrompt(Result1))
					else
						return PromiseModule.reject("invalid prompts response")
					end
				end)
			end
		end):andThen(settle, function(p3)
			-- upvalues: Flag (ref), LoggerModule (upval), Callback (copy), settle (copy)
			if not Flag then
				LoggerModule:warning("In-game RSVP push upsell request failed: {}", (tostring(p3)))
				settle(nil)
			end
		end)
	end)
end

local function postPromptEvent(Path, PromptId)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy), PromiseModule (copy), Module (copy), LoggerModule (copy)
	local Url = UrlBuilder.new({ base = UrlBase.APIS, path = Path })()
	local Json = HttpService:JSONEncode({ promptType = PromptId, promptId = PromptId })
	local Method = "POST"
	PromiseModule.new(function(Callback, Callback1)
		-- upvalues: Module (upval), Url (copy), Method (copy), Json (copy)
		Module._sendRequest({
			Url = Url,
			Method = Method,
			Headers = if Method == "POST" then { ["Content-Type"] = "application/json" } else { Accept = "application/json" },
			Body = Json
		}, function(p3)
			-- upvalues: Method (upval), Callback (copy), Callback1 (copy), Url (upval)
			local StatusCode: number = p3.StatusCode
			
			if if Method == "POST" then typeof(StatusCode) == "number" and (StatusCode >= 200 and StatusCode < 300) else StatusCode == 200 then
				Callback(p3)
			else
				Callback1(`{Method} {Url} failed: {tostring(p3.StatusCode)}`)
			end
		end)
	end):catch(function(Err)
		-- upvalues: LoggerModule (upval)
		LoggerModule:warning("In-game RSVP push upsell event failed: {}", (tostring(Err)))
	end)
end

function Module.reportImpression(PromptId)
	-- upvalues: postPromptEvent (copy)
	postPromptEvent("modals-api/v1/prompts/impression", PromptId)
end

function Module.reportDismiss(PromptId)
	-- upvalues: postPromptEvent (copy)
	postPromptEvent("modals-api/v1/prompts/dismiss", PromptId)
end

return Module