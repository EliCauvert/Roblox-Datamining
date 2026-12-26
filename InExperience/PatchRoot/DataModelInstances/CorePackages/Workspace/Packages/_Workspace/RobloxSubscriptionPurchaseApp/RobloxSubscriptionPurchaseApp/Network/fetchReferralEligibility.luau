-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Url = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent.Http).Url
local HttpRequestModule = require(script.Parent.HttpRequest)
local Text = Url.APIS_URL .. "subscriptions/v2/referral-eligibility?"

return function(p1)
	-- upvalues: Text (copy), Url (copy), HttpRequestModule (copy)
	local Text1 = Text .. Url:makeQueryString({ referrerId = tostring(p1) })
	
	return HttpRequestModule.new():get(Text1):andThen(function(Result)
		return if Result and Result.eligibility == "Eligible" then { eligible = true, reason = nil } else {
			eligible = false,
			reason = if Result then Result.ineligibilityReason else nil
		}
	end, function()
		return { eligible = false, reason = nil }
	end)
end