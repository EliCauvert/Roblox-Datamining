local SendRequestFunction = require(script:FindFirstAncestor("GamePlayButton").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetUserSettingsAndOptions = {
		base = "apis",
		from = "modules/discovery/game-detail-rodux/src/GameDetails/GetUserSettingsAndOptions.lua:3-29",
		method = "GET",
		name = "GetUserSettingsAndOptions",
		path = "/user-settings-api/v1/user-settings/settings-and-options",
		retry = false,
		shouldSendAnalytics = false
	},
	PostFiatPaidAccessPurchase = {
		base = "apis",
		from = "modules/discovery/game-play-button/src/FiatPaidAccessPostPreparePurchaseRequest.lua:21-30",
		method = "POST",
		name = "PostFiatPaidAccessPurchase",
		path = "/fiat-paid-access-service/v1/purchase",
		retry = false,
		shouldSendAnalytics = false,
		body = {
			expected_base_price_id = { field = "expectedBasePriceId", kind = "field" },
			root_place_id = { field = "rootPlaceId", kind = "field" }
		}
	}
}

local function decodeGetUserSettingsAndOptions(p1)
	return p1
end

local function decodePostFiatPaidAccessPurchase(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetUserSettingsAndOptions = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUserSettingsAndOptions (copy)
		return SendRequestFunction(config.GetUserSettingsAndOptions, nil, { decode = p1 or decodeGetUserSettingsAndOptions })
	end,
	PostFiatPaidAccessPurchase = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodePostFiatPaidAccessPurchase (copy)
		return SendRequestFunction(config.PostFiatPaidAccessPurchase, p1, { decode = p2 or decodePostFiatPaidAccessPurchase })
	end
}