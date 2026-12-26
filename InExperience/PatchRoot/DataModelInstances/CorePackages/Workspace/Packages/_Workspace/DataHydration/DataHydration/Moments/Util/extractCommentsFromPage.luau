-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.Parent.MomentsTypes)
local ConvertApiCommentToCommentModule = require(DataHydration.Moments.Util.convertApiCommentToComment)

return function(p1)
	-- upvalues: ConvertApiCommentToCommentModule (copy)
	local T = {}
	
	if type(p1) ~= "table" or type(p1.comments) ~= "table" then
		return T
	end
	for _, Comment in p1.comments do
		local ConvertApiCommentToCommentModuleResult = ConvertApiCommentToCommentModule(Comment)
		
		if ConvertApiCommentToCommentModuleResult ~= nil then
			T[ConvertApiCommentToCommentModuleResult.commentId] = ConvertApiCommentToCommentModuleResult
		end
	end
	return T
end