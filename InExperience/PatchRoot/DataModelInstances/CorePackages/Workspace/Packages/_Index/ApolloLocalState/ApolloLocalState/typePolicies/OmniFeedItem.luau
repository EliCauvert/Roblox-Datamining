-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ApolloLocalState").Parent
local GetFFlagEnableMergeOmniFeedSortsFunction = require(script.Parent.Parent.Flags).GetFFlagEnableMergeOmniFeedSorts
local _ = require(Parent.ApolloClient)
local MakeMergeOverlappingArraysPolicyModule = require(script.Parent.utils.makeMergeOverlappingArraysPolicy)
local MakeDefaultReadPolicyModule = require(script.Parent.utils.makeDefaultReadPolicy)

return {
	fields = {
		topicLayoutData = { read = MakeDefaultReadPolicyModule({}) },
		recommendations = {
			read = MakeDefaultReadPolicyModule({}),
			merge = if GetFFlagEnableMergeOmniFeedSortsFunction() then MakeMergeOverlappingArraysPolicyModule("contentId") else nil
		},
		experiences = {},
		hasMoreRows = {}
	}
}