-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local NewResult = require(Parent.UrlBuilder).UrlBuilder.new({
	path = "phone-number-api/v1/phone-prefix-list",
	base = require(Parent.Http).Url.APIS_URL
})

return function(Callback)
	-- upvalues: NewResult (copy)
	return Callback(NewResult(), "GET")
end