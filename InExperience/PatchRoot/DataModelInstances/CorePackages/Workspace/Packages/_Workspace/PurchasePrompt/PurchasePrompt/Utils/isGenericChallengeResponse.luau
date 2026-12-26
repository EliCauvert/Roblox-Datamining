-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetFFlagEnablePerformPurchaseGCSHandlingModule = require(script.Parent.Parent.Flags.GetFFlagEnablePerformPurchaseGCSHandling)

function isGenericChallengeResponse(p1): boolean
	-- upvalues: GetFFlagEnablePerformPurchaseGCSHandlingModule (copy)
	return type(p1) == "string" and (GetFFlagEnablePerformPurchaseGCSHandlingModule() and (p1:match("rblx%-challenge%-response") ~= nil and (p1:match("rblx%-challenge%-id") ~= nil and (p1:match("rblx%-challenge%-metadata") ~= nil and p1:match("rblx%-challenge%-type") ~= nil))))
end

return isGenericChallengeResponse