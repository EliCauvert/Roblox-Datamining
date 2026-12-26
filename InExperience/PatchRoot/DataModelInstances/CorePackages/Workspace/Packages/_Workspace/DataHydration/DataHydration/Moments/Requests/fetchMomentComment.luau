-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local ConvertApiCommentToCommentModule = require(DataHydration.Moments.Util.convertApiCommentToComment)

local function commentPath(p1, p2): string --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	return `moment-comments-api/v1/moments/{p1}/comments/{p2}`
end

return function(p1, p2, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpClientModule (copy), ConvertApiCommentToCommentModule (copy), commentPath (copy)
	local ConstructApiUrlModuleResult, ConstructApiUrlModuleResult2 = ConstructApiUrlModule(commentPath(p1, p2))
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "moments.get-comment",
		url = ConstructApiUrlModuleResult,
		headers = ConstructApiUrlModuleResult2,
		network = Network,
		decode = function(p3)
			-- upvalues: ConvertApiCommentToCommentModule (upval)
			return ConvertApiCommentToCommentModule(p3)
		end
	})
end