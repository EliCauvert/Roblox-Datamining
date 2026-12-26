-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local HttpService = game:GetService("HttpService")
local Base64 = require(Parent.AuthCommon).Utils.Base64
local _ = require(GenericChallenges.Types.ChallengeMetadata)

return function(p1)
	-- upvalues: HttpService (copy), Base64 (copy)
	if p1 == nil or p1 == "" then
		return nil
	else
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Base64 (upval), p1 (copy)
			return HttpService:JSONDecode(Base64.Decode(p1))
		end)
		
		return if Success and typeof(Result) == "table" then Result else nil
	end
end