-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	categories = { ValidationEnumsModule.UploadCategory.ANIMATION_PACK },
	requiredData = { ValidationEnumsModule.SharedDataMember.contentIds },
	expectedFailures = {},
	prereqTests = {
		ValidationEnumsModule.ValidationModule.ExpectedRootSchema
	},
	run = function(p1, p2)
		-- upvalues: ErrorSourceStringsModule (copy)
		for AnimationId, ContentId in p2.contentIds do
			if #ContentId > 1 then
				local List = {}
				
				for _, Value in ContentId do
					table.insert(List, Value.instance:GetFullName())
				end
				p1:fail(ErrorSourceStringsModule.Keys.AnimationPack_DuplicateAnimationId, {
					animationId = AnimationId,
					instancePaths = table.concat(List, ", ")
				})
			end
		end
	end
}