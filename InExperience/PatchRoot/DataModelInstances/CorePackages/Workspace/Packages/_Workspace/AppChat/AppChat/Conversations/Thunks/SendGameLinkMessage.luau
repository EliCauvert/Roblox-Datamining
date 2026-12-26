-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local HttpModule = require(Parent.Http)
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.LuauPolyfill)
local SendTextMessageModule = require(script.Parent.SendTextMessage)
local NewResult = require(AppChat.Logger):new(script.Name)
local Url = HttpModule.Url
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("SendGameLinkMessageHttpRetryCount", 4) else nil
})

local function fetchRootPlaceId(p1)
	-- upvalues: Url (copy), ConfigResult (copy)
	return ConfigResult(`{Url.GAME_URL}v1/games?universeIds={p1}`, "GET"):andThen(function(Result)
		local Data = Result and (Result.responseBody and Result.responseBody.data)
		local Entry = Data and Data[1]
		
		return Entry and Entry.rootPlaceId or nil
	end)
end

return function(p1, p2)
	-- upvalues: Url (copy), ConfigResult (copy), PromiseModule (copy), SendTextMessageModule (copy), NewResult (copy)
	return function(p3)
		-- upvalues: p2 (copy), Url (upval), ConfigResult (upval), PromiseModule (upval), SendTextMessageModule (upval), p1 (copy), NewResult (upval)
		return ConfigResult(`{Url.GAME_URL}v1/games?universeIds={p2}`, "GET"):andThen(function(Result)
			local Data = Result and (Result.responseBody and Result.responseBody.data)
			local Entry = Data and Data[1]
			
			return Entry and Entry.rootPlaceId or nil
		end):andThen(function(Result)
			-- upvalues: PromiseModule (upval), p2 (upval), Url (upval), p3 (copy), SendTextMessageModule (upval), p1 (upval)
			if Result then
				return p3:dispatch(SendTextMessageModule(p1, `{Url.BASE_URL}games/{Result}`, nil))
			else
				return PromiseModule.reject(`no root place id for universe {p2}`)
			end
		end):catch(function(Err)
			-- upvalues: NewResult (upval), p2 (upval), PromiseModule (upval)
			NewResult:warning(`SendGameLinkMessage failed for universe {p2}: {tostring(Err)}`)
			
			return PromiseModule.reject(Err)
		end)
	end
end