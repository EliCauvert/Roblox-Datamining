-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local HttpService = game:GetService("HttpService")
local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local PromiseModule = require(PhoneUpsell.Parent.Promise)
local PostResendPhoneCodeModule = require(PhoneUpsell.Http.Requests.PostResendPhoneCode)

return function(p1)
	-- upvalues: PostResendPhoneCodeModule (copy), PromiseModule (copy), HttpService (copy)
	return function()
		-- upvalues: PostResendPhoneCodeModule (upval), p1 (copy), PromiseModule (upval), HttpService (upval)
		return PostResendPhoneCodeModule(p1):andThen(function(_)
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve()
		end, function(p2)
			-- upvalues: HttpService (upval), PromiseModule (upval)
			local Code = if p2.Body then HttpService:JSONDecode(p2.Body).errors[1].code else 0
			
			return PromiseModule.reject({ ErrorCode = Code })
		end)
	end
end