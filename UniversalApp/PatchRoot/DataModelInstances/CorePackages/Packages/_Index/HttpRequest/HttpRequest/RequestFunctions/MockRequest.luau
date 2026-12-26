-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CryoModule = require(script:FindFirstAncestor("HttpRequest").Parent.Cryo)

return function(Url, Method, p1)
	-- upvalues: CryoModule (copy)
	return {
		Start = function(_, Callback: (any, any) -> ())
			-- upvalues: p1 (copy), CryoModule (upval), Url (copy), Method (copy)
			local MockResponseResult = if type(p1.mockResponse) == "function" then p1.mockResponse() elseif p1.mockResponse then p1.mockResponse else {}
			local JoinResult = CryoModule.Dictionary.join({ Url = Url, Method = Method }, MockResponseResult)
			Callback(p1.success, JoinResult)
		end,
		Cancel = function()
			-- upvalues: p1 (copy)
			if p1.cancel then
				p1.cancel()
			end
		end
	}
end