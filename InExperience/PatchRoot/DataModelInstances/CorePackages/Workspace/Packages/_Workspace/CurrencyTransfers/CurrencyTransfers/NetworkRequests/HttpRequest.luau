-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local ErrorTransferModelModule = require(CurrencyTransfers.Models.ErrorTransferModel)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.http = p1 or game:GetService("HttpService")
	Meta.networkImpl = nil
	
	return Meta
end

function Module.fromNetworkImpl(NetworkImpl)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.http = nil
	Meta.networkImpl = NetworkImpl
	
	return Meta
end

local function rejectFromNetworkImpl(Callback: (any) -> (), p1)
	-- upvalues: HttpService (copy), ErrorTransferModelModule (copy)
	local StatusCode = p1 and p1.StatusCode or 0
	local Body = p1 and p1.Body
	local v1 = nil
	
	if type(Body) == "table" then
		v1 = Body
	elseif type(Body) == "string" and Body ~= "" then
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, Body)
		
		if Success then
			v1 = Result
		end
	end
	if v1 then
		Callback(ErrorTransferModelModule.format(v1))
	else
		Callback({ status = StatusCode, body = Body })
	end
end

function Module:get(Url)
	-- upvalues: PromiseModule (copy), rejectFromNetworkImpl (copy), ErrorTransferModelModule (copy)
	if self.networkImpl then
		return PromiseModule.new(function(Callback, p1)
			-- upvalues: self (copy), Url (copy), rejectFromNetworkImpl (upval)
			self.networkImpl(Url, "GET", { headers = { Accept = "application/json" } }):andThen(function(Result)
				-- upvalues: Callback (copy)
				Callback(Result.responseBody)
			end, function(p2)
				-- upvalues: rejectFromNetworkImpl (upval), p1 (copy)
				rejectFromNetworkImpl(p1, p2)
			end)
		end)
	else
		return PromiseModule.new(function(Callback, Callback1)
			-- upvalues: self (copy), Url (copy), ErrorTransferModelModule (upval)
			self.http:RequestInternal({
				Method = "GET",
				Url = Url,
				Headers = { Accept = "application/json" }
			}):Start(function(_, p1)
				-- upvalues: Callback (copy), self (upval), ErrorTransferModelModule (upval), Callback1 (copy)
				if p1.StatusCode == 200 then
					Callback(self.http:JSONDecode(p1.Body))
					
					return
				end
				if p1.StatusCode ~= 400 and p1.StatusCode ~= 403 then
					Callback1({ status = p1.StatusCode, body = p1.Body })
					
					return
				end
				local Data = if p1.Body and p1.Body ~= "" then self.http:JSONDecode(p1.Body) else nil
				
				if Data then
					Callback1((ErrorTransferModelModule.format(Data)))
				else
					Callback1({ status = p1.StatusCode, body = p1.Body })
				end
			end)
		end)
	end
end

function Module:post(Url, Input)
	-- upvalues: PromiseModule (copy), HttpService (copy), rejectFromNetworkImpl (copy), ErrorTransferModelModule (copy)
	if self.networkImpl then
		return PromiseModule.new(function(Callback, p1)
			-- upvalues: self (copy), Url (copy), HttpService (upval), Input (copy), rejectFromNetworkImpl (upval)
			self.networkImpl(Url, "POST", {
				headers = {
					["Content-Type"] = "application/json",
					Accept = "application/json"
				},
				postBody = HttpService:JSONEncode(Input)
			}):andThen(function(Result)
				-- upvalues: Callback (copy)
				Callback(Result.responseBody)
			end, function(p2)
				-- upvalues: rejectFromNetworkImpl (upval), p1 (copy)
				rejectFromNetworkImpl(p1, p2)
			end)
		end)
	else
		return PromiseModule.new(function(Callback, Callback1)
			-- upvalues: self (copy), Url (copy), Input (copy), ErrorTransferModelModule (upval)
			self.http:RequestInternal({
				Method = "POST",
				Url = Url,
				Headers = {
					["Content-Type"] = "application/json",
					Accept = "application/json"
				},
				Body = self.http:JSONEncode(Input)
			}):Start(function(_, p1)
				-- upvalues: Callback (copy), self (upval), ErrorTransferModelModule (upval), Callback1 (copy)
				if p1.StatusCode == 200 then
					Callback(self.http:JSONDecode(p1.Body))
					
					return
				end
				if p1.StatusCode ~= 400 and p1.StatusCode ~= 403 then
					Callback1({ status = p1.StatusCode, body = p1.Body })
					
					return
				end
				local Data = if p1.Body and p1.Body ~= "" then self.http:JSONDecode(p1.Body) else nil
				
				if Data then
					Callback1((ErrorTransferModelModule.format(Data)))
				else
					Callback1({ status = p1.StatusCode, body = p1.Body })
				end
			end)
		end)
	end
end

return Module