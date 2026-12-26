-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local SignalsModule = require(Parent.Signals)
local HttpStoreModule = require(Parent.HttpStore)
local HttpModule = require(Parent.Http)
local _ = require(Groups.Common.Types)
local FFlagLuaAppUseAppHttpStore = require(Parent.SharedFlags).FFlagLuaAppUseAppHttpStore
local InternalHttpStoreModule = require(Parent.InternalHttpStore)
local GroupsUrl = HttpModule.Url.GROUPS_URL

local function createApiResponse(p1)
	-- upvalues: SignalsModule (copy), HttpService (copy)
	return SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), HttpService (upval)
		local v1 = p1(p2)
		
		if v1.status == "Success" then
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
			
			return {
				status = if Success then "Success" else "Failed",
				data = if Success then Result else nil,
				error = if Success then nil else "JSON parse error",
				statusCode = v1.response.StatusCode
			}
		elseif v1.status == "Failed" then
			local Response = v1.response
			
			return {
				status = "Failed",
				data = nil,
				error = if Response then Response.ErrorMessage else "Request failed",
				statusCode = if Response then Response.StatusCode else nil
			}
		else
			return {
				status = "Loading",
				data = nil,
				error = nil,
				statusCode = nil
			}
		end
	end)
end

local function fetchGet(Str, Formatted)
	-- upvalues: InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy), HttpService (copy)
	local HttpStore = InternalHttpStoreModule.GetHttpStore()
	
	if FFlagLuaAppUseAppHttpStore then
		HttpStore = HttpStoreModule.Instance.get()
	end
	local FetchResult, FetchResult2 = HttpStore.fetch(Str, { Method = "GET", Url = Formatted })
	
	return SignalsModule.createComputed(function(p1)
		-- upvalues: FetchResult (copy), HttpService (upval)
		local v1 = FetchResult(p1)
		
		if v1.status == "Success" then
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
			
			return {
				status = if Success then "Success" else "Failed",
				data = if Success then Result else nil,
				error = if Success then nil else "JSON parse error",
				statusCode = v1.response.StatusCode
			}
		elseif v1.status == "Failed" then
			local Response = v1.response
			
			return {
				status = "Failed",
				data = nil,
				error = if Response then Response.ErrorMessage else "Request failed",
				statusCode = if Response then Response.StatusCode else nil
			}
		else
			return {
				status = "Loading",
				data = nil,
				error = nil,
				statusCode = nil
			}
		end
	end), FetchResult2
end

return {
	GetUserGroupsWithRoles = function(Text)
		-- upvalues: GroupsUrl (copy), InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy), HttpService (copy)
		local Text1 = "GetUserGroupsWithRoles_" .. Text
		local Formatted = string.format("%sv1/users/%s/groups/roles?includeLocked=true", GroupsUrl, Text)
		local HttpStore = InternalHttpStoreModule.GetHttpStore()
		
		if FFlagLuaAppUseAppHttpStore then
			HttpStore = HttpStoreModule.Instance.get()
		end
		local FetchResult, FetchResult2 = HttpStore.fetch(Text1, { Method = "GET", Url = Formatted })
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: FetchResult (copy), HttpService (upval)
			local v1 = FetchResult(p1)
			
			if v1.status == "Success" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
				
				return {
					status = if Success then "Success" else "Failed",
					data = if Success then Result else nil,
					error = if Success then nil else "JSON parse error",
					statusCode = v1.response.StatusCode
				}
			elseif v1.status == "Failed" then
				local Response = v1.response
				
				return {
					status = "Failed",
					data = nil,
					error = if Response then Response.ErrorMessage else "Request failed",
					statusCode = if Response then Response.StatusCode else nil
				}
			else
				return {
					status = "Loading",
					data = nil,
					error = nil,
					statusCode = nil
				}
			end
		end), FetchResult2
	end,
	GetPrimaryGroupRole = function(Text)
		-- upvalues: GroupsUrl (copy), InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy), HttpService (copy)
		local Text1 = "GetPrimaryGroupRole_" .. Text
		local Formatted = string.format("%sv1/users/%s/groups/primary/role", GroupsUrl, Text)
		local HttpStore = InternalHttpStoreModule.GetHttpStore()
		
		if FFlagLuaAppUseAppHttpStore then
			HttpStore = HttpStoreModule.Instance.get()
		end
		local FetchResult, FetchResult2 = HttpStore.fetch(Text1, { Method = "GET", Url = Formatted })
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: FetchResult (copy), HttpService (upval)
			local v1 = FetchResult(p1)
			
			if v1.status == "Success" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
				
				return {
					status = if Success then "Success" else "Failed",
					data = if Success then Result else nil,
					error = if Success then nil else "JSON parse error",
					statusCode = v1.response.StatusCode
				}
			elseif v1.status == "Failed" then
				local Response = v1.response
				
				return {
					status = "Failed",
					data = nil,
					error = if Response then Response.ErrorMessage else "Request failed",
					statusCode = if Response then Response.StatusCode else nil
				}
			else
				return {
					status = "Loading",
					data = nil,
					error = nil,
					statusCode = nil
				}
			end
		end), FetchResult2
	end,
	GetGroupPolicies = function(Tbl)
		-- upvalues: GroupsUrl (copy), HttpService (copy), InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy)
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		local Text = "GetGroupPolicies_" .. table.concat(Copy, "_")
		local Formatted = string.format("%sv1/groups/policies", GroupsUrl)
		local Json = HttpService:JSONEncode({ groupIds = Tbl })
		local HttpStore = InternalHttpStoreModule.GetHttpStore()
		
		if FFlagLuaAppUseAppHttpStore then
			HttpStore = HttpStoreModule.Instance.get()
		end
		local FetchResult, FetchResult2 = HttpStore.fetch(Text, {
			Method = "POST",
			Url = Formatted,
			Body = Json,
			Headers = { ["Content-Type"] = "application/json" }
		})
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: FetchResult (copy), HttpService (upval)
			local v1 = FetchResult(p1)
			
			if v1.status == "Success" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
				
				return {
					status = if Success then "Success" else "Failed",
					data = if Success then Result else nil,
					error = if Success then nil else "JSON parse error",
					statusCode = v1.response.StatusCode
				}
			elseif v1.status == "Failed" then
				local Response = v1.response
				
				return {
					status = "Failed",
					data = nil,
					error = if Response then Response.ErrorMessage else "Request failed",
					statusCode = if Response then Response.StatusCode else nil
				}
			else
				return {
					status = "Loading",
					data = nil,
					error = nil,
					statusCode = nil
				}
			end
		end), FetchResult2
	end,
	GetGroupsMetadata = function()
		-- upvalues: GroupsUrl (copy), InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy), HttpService (copy)
		local Formatted = string.format("%sv1/groups/metadata", GroupsUrl)
		local HttpStore = InternalHttpStoreModule.GetHttpStore()
		
		if FFlagLuaAppUseAppHttpStore then
			HttpStore = HttpStoreModule.Instance.get()
		end
		local GetGroupsMetadata, GetGroupsMetadata2 = HttpStore.fetch("GetGroupsMetadata", { Method = "GET", Url = Formatted })
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: GetGroupsMetadata (copy), HttpService (upval)
			local v1 = GetGroupsMetadata(p1)
			
			if v1.status == "Success" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
				
				return {
					status = if Success then "Success" else "Failed",
					data = if Success then Result else nil,
					error = if Success then nil else "JSON parse error",
					statusCode = v1.response.StatusCode
				}
			elseif v1.status == "Failed" then
				local Response = v1.response
				
				return {
					status = "Failed",
					data = nil,
					error = if Response then Response.ErrorMessage else "Request failed",
					statusCode = if Response then Response.StatusCode else nil
				}
			else
				return {
					status = "Loading",
					data = nil,
					error = nil,
					statusCode = nil
				}
			end
		end), GetGroupsMetadata2
	end,
	GetGroupRoles = function(Text)
		-- upvalues: GroupsUrl (copy), InternalHttpStoreModule (copy), FFlagLuaAppUseAppHttpStore (copy), HttpStoreModule (copy), SignalsModule (copy), HttpService (copy)
		local Text1 = "GetGroupRoles_" .. Text
		local Formatted = string.format("%sv1/groups/%s/roles", GroupsUrl, Text)
		local HttpStore = InternalHttpStoreModule.GetHttpStore()
		
		if FFlagLuaAppUseAppHttpStore then
			HttpStore = HttpStoreModule.Instance.get()
		end
		local FetchResult, FetchResult2 = HttpStore.fetch(Text1, { Method = "GET", Url = Formatted })
		
		return SignalsModule.createComputed(function(p1)
			-- upvalues: FetchResult (copy), HttpService (upval)
			local v1 = FetchResult(p1)
			
			if v1.status == "Success" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
				
				return {
					status = if Success then "Success" else "Failed",
					data = if Success then Result else nil,
					error = if Success then nil else "JSON parse error",
					statusCode = v1.response.StatusCode
				}
			elseif v1.status == "Failed" then
				local Response = v1.response
				
				return {
					status = "Failed",
					data = nil,
					error = if Response then Response.ErrorMessage else "Request failed",
					statusCode = if Response then Response.StatusCode else nil
				}
			else
				return {
					status = "Loading",
					data = nil,
					error = nil,
					statusCode = nil
				}
			end
		end), FetchResult2
	end,
	GetGroupMembers = function(Text, Input, p1)
		-- upvalues: GroupsUrl (copy), HttpService (copy), fetchGet (copy)
		local p2 = p1 or 100
		local Text1 = "GetGroupMembers_" .. Text .. "_" .. (Input or "") .. "_" .. tostring(p2)
		local Formatted = string.format("%sv2/groups/%s/users?sortOrder=Asc&limit=%d", GroupsUrl, Text, p2)
		
		if Input then
			Formatted ..= "&cursor=" .. HttpService:UrlEncode(Input)
		end
		return fetchGet(Text1, Formatted)
	end,
	GetGroupRoleMembers = function(Text, p1, Input, p2)
		-- upvalues: GroupsUrl (copy), HttpService (copy), fetchGet (copy)
		local p3 = p2 or 100
		local Text1 = "GetGroupRoleMembers_" .. Text .. "_" .. tostring(p1) .. "_" .. (Input or "") .. "_" .. tostring(p3)
		local Formatted = string.format("%sv2/groups/%s/users?roleSetId=%d&sortOrder=Asc&limit=%d", GroupsUrl, Text, p1, p3)
		
		if Input then
			Formatted ..= "&cursor=" .. HttpService:UrlEncode(Input)
		end
		return fetchGet(Text1, Formatted)
	end
}