-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.Http)
local PromiseModule = require(Parent.Promise)
local _ = require(AppChat.AppChatData.Ports.createHttpPort)

local function decodeBody(p1) --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	local PostBody = if p1 == nil then nil else p1.postBody
	
	if type(PostBody) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), PostBody (copy)
			return HttpService:JSONDecode(PostBody)
		end)
		
		return if Success then Result else PostBody
	else
		return PostBody
	end
end

return function()
	-- upvalues: HttpService (copy), PromiseModule (copy), decodeBody (copy)
	local T = {}
	local List = {}
	
	return {
		request = function(Endpoint, Url, Method, p1)
			-- upvalues: HttpService (upval), List (copy), T (copy), PromiseModule (upval), decodeBody (upval)
			local Data = { endpoint = Endpoint, url = Url, method = Method }
			local DecodeBodyResult = decodeBody(p1)
			Data.body = DecodeBodyResult
			table.insert(List, Data)
			local Entry = T[Endpoint]
			
			if Entry == nil then
				return PromiseModule.reject(`AppChatData.Testing: no response scripted for {Endpoint}`)
			end
			local EntryResult = if type(Entry) == "function" then Entry(Data) else Entry
			local Status = EntryResult.status or 200
			local Data1 = {
				responseBody = EntryResult.body,
				responseCode = Status,
				StatusCode = Status
			}
			
			if Status >= 200 and Status < 300 then
				return PromiseModule.resolve(Data1)
			end
			if EntryResult.body ~= nil then
				Data1.Body = HttpService:JSONEncode(EntryResult.body)
			end
			return PromiseModule.reject(Data1)
		end,
		respond = function(Key, p2)
			-- upvalues: T (copy)
			T[Key] = p2
		end,
		getCalls = function(Endpoint)
			-- upvalues: List (copy)
			if Endpoint == nil then
				return table.clone(List)
			end
			local List1 = {}
			
			for _, Value in List do
				if Value.endpoint == Endpoint then
					table.insert(List1, Value)
				end
			end
			return List1
		end
	}
end