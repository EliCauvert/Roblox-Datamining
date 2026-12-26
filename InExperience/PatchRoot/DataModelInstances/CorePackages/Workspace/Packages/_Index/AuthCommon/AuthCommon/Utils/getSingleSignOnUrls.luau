-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies

return function(p1)
	-- upvalues: GetAppFeaturePoliciesFunction (copy), UrlBuilder (copy)
	local AppFeaturePolicies = if p1 then p1 else GetAppFeaturePoliciesFunction()
	local UrlAuthRoutes = AppFeaturePolicies.getUrlAuthRoutes()
	local T = {}
	local LinkedAuthEndpointsEnabled = AppFeaturePolicies.getLinkedAuthEndpointsEnabled()
	
	if UrlAuthRoutes.account then
		T.account = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.account)
	end
	if LinkedAuthEndpointsEnabled and UrlAuthRoutes.linkedLogin then
		T.connect = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.linkedLogin)
	elseif UrlAuthRoutes.connect then
		T.connect = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.connect)
	end
	if UrlAuthRoutes.disconnect then
		T.disconnect = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.disconnect)
	end
	if LinkedAuthEndpointsEnabled and UrlAuthRoutes.externalLogin then
		T.login = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.externalLogin)
	elseif UrlAuthRoutes.login then
		T.login = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.login)
	end
	if LinkedAuthEndpointsEnabled and UrlAuthRoutes.linkedSignup then
		T.signup = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.linkedSignup)
	elseif UrlAuthRoutes.signup then
		T.signup = UrlBuilder.fromString("auth" .. ":" .. UrlAuthRoutes.signup)
	end
	if LinkedAuthEndpointsEnabled then
		T.linkingPlatform = AppFeaturePolicies.getLinkingPlatform()
	end
	return T
end