-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local HttpRequestModule = require(script.Parent.HttpRequest)
local RobloxPlusAmpFeatureName = game:DefineFastString("RobloxPlusAmpFeatureName", "IsRobloxPlusSubscribed")
local RobloxPlusAmpNamespace = game:DefineFastString("RobloxPlusAmpNamespace", "subscriptions/PlusSubscription")

return function()
	-- upvalues: Url (copy), RobloxPlusAmpFeatureName (copy), RobloxPlusAmpNamespace (copy), HttpRequestModule (copy), PromiseModule (copy)
	local Text = Url.APIS_URL .. "access-management/v1/feature-access?" .. Url:makeQueryString({
		featureNames = RobloxPlusAmpFeatureName,
		namespace = RobloxPlusAmpNamespace
	})
	
	return HttpRequestModule.new():get(Text):andThen(function(Result)
		local Features = Result and Result.features
		
		return if type(Features) == "table" and #Features > 0 then Features[1].access else nil
	end):catch(function()
		-- upvalues: PromiseModule (upval)
		return PromiseModule.resolve(nil)
	end)
end