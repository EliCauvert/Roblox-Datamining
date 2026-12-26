-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local ErrorCodes = require(script.Parent.Acp.AcpProtocol).ErrorCodes
local _ = require(script.Parent.Types.store)
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local Map = {
	[ErrorCodes.InsufficientFunds] = "payment_required",
	[ErrorCodes.Forbidden] = "ineligible",
	[ErrorCodes.MissingThumbnail] = "missing_thumbnail"
}

if FFlagBuildAdsFundedNotCreatedError then
	Map[ErrorCodes.AdCreditFundedNotCreated] = "funded_not_created"
end
return function(p1)
	-- upvalues: Map (copy)
	local ResponseCode = if type(p1) == "table" and type(p1.responseCode) == "number" then p1.responseCode else nil
	
	return {
		kind = if ResponseCode == nil then "unknown" else Map[ResponseCode] or "unknown",
		code = ResponseCode,
		message = if type(p1) == "table" and type(p1.errorMessage) == "string" then p1.errorMessage else tostring(p1)
	}
end