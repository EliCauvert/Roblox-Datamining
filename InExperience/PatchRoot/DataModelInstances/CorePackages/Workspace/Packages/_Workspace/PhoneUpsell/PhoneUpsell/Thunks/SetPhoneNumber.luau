-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local HttpService = game:GetService("HttpService")
local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local PromiseModule = require(Parent.Promise)
local PostSetPhoneModule = require(PhoneUpsell.Http.Requests.PostSetPhone)
local IsStringPhoneFunction = require(Parent.AuthCommon).Utils.isStringPhone

return function(p1, p2, p3, p4, p5)
	-- upvalues: IsStringPhoneFunction (copy), PromiseModule (copy), PostSetPhoneModule (copy), HttpService (copy)
	return function()
		-- upvalues: IsStringPhoneFunction (upval), p3 (copy), p4 (copy), PromiseModule (upval), PostSetPhoneModule (upval), p1 (copy), p2 (copy), p5 (copy), HttpService (upval)
		if IsStringPhoneFunction(p3 .. p4) then
			return PostSetPhoneModule(p1, p2, p3, p4, p5):andThen(function(_)
				-- upvalues: PromiseModule (upval)
				return PromiseModule.resolve()
			end, function(p6)
				-- upvalues: HttpService (upval), PromiseModule (upval)
				local Code = if p6.Body then HttpService:JSONDecode(p6.Body).errors[1].code else 0
				
				return PromiseModule.reject({ PhoneRegexFailed = false, ErrorCode = Code })
			end)
		else
			return PromiseModule.reject({ PhoneRegexFailed = true })
		end
	end
end