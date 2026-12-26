-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local _ = require(Parent.Signals)
local GetFFlagEdpPlayerFeedbackEnabledFunction = require(Parent.SharedFlags).GetFFlagEdpPlayerFeedbackEnabled
local _ = require(script.Parent.UserVoteFeedbackMetadataStoreTypes)

return {
	calculateDerivedField = function(p1, p2, _)
		-- upvalues: GetFFlagEdpPlayerFeedbackEnabledFunction (copy)
		return if p1 == "isHidden" then not GetFFlagEdpPlayerFeedbackEnabledFunction() or not p2 or not p2.canSubmitReview else nil
	end
}