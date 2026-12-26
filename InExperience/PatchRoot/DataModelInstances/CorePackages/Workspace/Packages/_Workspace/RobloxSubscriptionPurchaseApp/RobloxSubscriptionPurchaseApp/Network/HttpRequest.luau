-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local PromiseModule = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent.Promise)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.http = p1 or game:GetService("HttpService")
	
	return Meta
end

function Module.get(p1, Url)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.new(function(Callback, Callback1)
		-- upvalues: p1 (copy), Url (copy)
		p1.http:RequestInternal({
			Method = "GET",
			Url = Url,
			Headers = { Accept = "application/json" }
		}):Start(function(_, p2)
			-- upvalues: Callback (copy), p1 (upval), Callback1 (copy)
			if p2.StatusCode == 200 then
				Callback(p1.http:JSONDecode(p2.Body))
			else
				Callback1({ status = p2.StatusCode, body = p2.Body })
			end
		end)
	end)
end

function Module.post(p1, Url, Input)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.new(function(Callback1, Callback)
		-- upvalues: p1 (copy), Url (copy), Input (copy)
		p1.http:RequestInternal({
			Method = "POST",
			Url = Url,
			Headers = {
				["Content-Type"] = "application/json",
				Accept = "application/json"
			},
			Body = p1.http:JSONEncode(Input)
		}):Start(function(_, p2)
			-- upvalues: Callback1 (copy), p1 (upval), Callback (copy)
			if p2.StatusCode == 200 then
				Callback1(p1.http:JSONDecode(p2.Body))
			else
				Callback({ status = p2.StatusCode, body = p2.Body })
			end
		end)
	end)
end

return Module