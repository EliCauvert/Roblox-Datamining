-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.FollowingStoreTypes)
local FollowingUpdateErrorTypeEnumModule = require(script.Parent.FollowingUpdateErrorTypeEnum)
local Map = {
	[2] = FollowingUpdateErrorTypeEnumModule.Blocked,
	[3] = FollowingUpdateErrorTypeEnumModule.Blocked,
	[8] = FollowingUpdateErrorTypeEnumModule.SelfFollow,
	[9] = FollowingUpdateErrorTypeEnumModule.FloodLimit,
	[14] = FollowingUpdateErrorTypeEnumModule.Captcha,
	[429] = FollowingUpdateErrorTypeEnumModule.FloodLimit,
	[503] = FollowingUpdateErrorTypeEnumModule.Unavailable
}

return function(p1)
	-- upvalues: Map (copy), FollowingUpdateErrorTypeEnumModule (copy)
	local ResponseCode = if type(p1) == "table" then p1.responseCode else nil
	local Entry = if type(ResponseCode) == "number" then Map[ResponseCode] else nil
	
	return {
		type = "error",
		errorType = if Entry == nil then FollowingUpdateErrorTypeEnumModule.NetworkError else Entry,
		responseCode = ResponseCode
	}
end