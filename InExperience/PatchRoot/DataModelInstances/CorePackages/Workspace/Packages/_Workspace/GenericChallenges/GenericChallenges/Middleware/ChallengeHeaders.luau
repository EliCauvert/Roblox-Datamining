-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ConstantsModule = require(GenericChallenges.Utils.constants)
local GenericTypeModule = require(GenericChallenges.Types.GenericType)
local Base64 = require(GenericChallenges.Parent.AuthCommon).Utils.Base64
local HttpService = game:GetService("HttpService")
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: ConstantsModule (copy), Base64 (copy), HttpService (copy), GenericTypeModule (copy), Module (copy)
	local ChallengeId = p1[ConstantsModule.challengeIdHeader]
	local DecodeResult = Base64.Decode(p1[ConstantsModule.challengeMetadataHeader])
	
	return (setmetatable({
		challengeId = ChallengeId,
		challengeMetadata = {
			raw = p1[ConstantsModule.challengeMetadataHeader],
			decoded = DecodeResult,
			typed = HttpService:JSONDecode(DecodeResult)
		},
		challengeType = {
			raw = p1[ConstantsModule.challengeTypeHeader],
			typed = GenericTypeModule.fromRawValue(p1[ConstantsModule.challengeTypeHeader])
		}
	}, Module))
end

return Module