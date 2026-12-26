-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local GetPaymentFromPlatformModule = require(Parent.Utils.getPaymentFromPlatform)
local _ = require(Parent.Utils.getPaymentFromPlatformLegacy)
local GetHasAmazonUserAgentModule = require(Parent.Utils.getHasAmazonUserAgent)
local GetHasQuestUserAgentModule = require(Parent.Utils.getHasQuestUserAgent)
local GetFFlagEnableLuobuInGameUpsellModule = require(Parent.Flags.GetFFlagEnableLuobuInGameUpsell)

return function(p1)
	-- upvalues: GetHasAmazonUserAgentModule (copy), GetFFlagEnableLuobuInGameUpsellModule (copy), GetHasQuestUserAgentModule (copy), GetPaymentFromPlatformModule (copy)
	local HasAmazonUserAgentModule = GetHasAmazonUserAgentModule()
	
	return GetPaymentFromPlatformModule(p1, GetFFlagEnableLuobuInGameUpsellModule(), HasAmazonUserAgentModule, (GetHasQuestUserAgentModule()))
end