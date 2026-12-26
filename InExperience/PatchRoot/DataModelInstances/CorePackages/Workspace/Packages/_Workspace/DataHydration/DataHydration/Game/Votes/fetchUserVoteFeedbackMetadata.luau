-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpRequestModule = require(Parent.HttpRequest)
local _ = require(Parent.Http)
local UserVoteFeedbackMetdataUrlBuilderModule = require(script.Parent.UserVoteFeedbackMetdataUrlBuilder)

return function(p1)
	-- upvalues: UserVoteFeedbackMetdataUrlBuilderModule (copy), HttpRequestModule (copy)
	local UserVoteFeedbackMetadataUrl = UserVoteFeedbackMetdataUrlBuilderModule.buildUserVoteFeedbackMetadataUrl(p1)
	
	return HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.HttpRbxApi(p2, p3, p4)
		end
	})(UserVoteFeedbackMetadataUrl, "GET")
end