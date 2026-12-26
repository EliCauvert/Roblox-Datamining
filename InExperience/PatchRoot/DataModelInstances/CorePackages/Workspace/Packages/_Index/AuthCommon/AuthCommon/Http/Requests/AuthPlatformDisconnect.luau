-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local _ = require(Parent.Http)
local GetSingleSignOnUrlsModule = require(AuthCommon.Utils.getSingleSignOnUrls)
local ConsoleAuthRequestWrapperFunction = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local PromiseModule = require(Parent.Promise)

return function(p1)
	-- upvalues: GetSingleSignOnUrlsModule (copy), ConsoleAuthRequestWrapperFunction (copy), PromiseModule (copy)
	local DisconnectFunction = GetSingleSignOnUrlsModule().disconnect
	
	if DisconnectFunction then
		return ConsoleAuthRequestWrapperFunction(p1, DisconnectFunction(), "POST", { postBody = "", maxRetryCount = 0 })
	else
		return PromiseModule.reject({})
	end
end