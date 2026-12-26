-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MakeDefaultReadPolicyModule = require(script.Parent.utils.makeDefaultReadPolicy)
local GetFFlagEnableMergeOmniFeedSortsFunction = require(script.Parent.Parent.Flags).GetFFlagEnableMergeOmniFeedSorts
local MakeMergeOverlappingArraysPolicyModule = require(script.Parent.utils.makeMergeOverlappingArraysPolicy)

return {
	keyFields = { "pageType" },
	fields = {
		sorts = {
			merge = if GetFFlagEnableMergeOmniFeedSortsFunction() then MakeMergeOverlappingArraysPolicyModule("topicId") else nil
		},
		nextPageToken = { read = MakeDefaultReadPolicyModule("") },
		globalLayoutData = { read = MakeDefaultReadPolicyModule({}) }
	}
}