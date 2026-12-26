-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")
local UrlBuilder = require(script:FindFirstAncestor("PhoneUpsell").Parent.UrlBuilder).UrlBuilder

return function(Callback, CountryCode, Prefix, Phone, Password)
	-- upvalues: UrlBuilder (copy), HttpService (copy)
	assert(type(CountryCode) == "string", "invalid country code in set phone number")
	assert(type(Prefix) == "string", "invalid prefix in set phone number")
	assert(type(Phone) == "string", "invalid phone number in set phone number")
	assert(type(Password) == "string" or Password == nil, "invalid password in set phone number")
	
	return Callback(UrlBuilder.fromString("accountinformation:phone")(), "POST", {
		postBody = HttpService:JSONEncode({
			password = Password,
			countryCode = CountryCode,
			prefix = Prefix,
			phone = Phone
		})
	})
end