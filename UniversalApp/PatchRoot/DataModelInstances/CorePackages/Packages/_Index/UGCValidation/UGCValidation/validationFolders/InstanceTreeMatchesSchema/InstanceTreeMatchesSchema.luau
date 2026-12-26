-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

return {
	categories = {
		ValidationEnumsModule.UploadCategory.LAYERED_CLOTHING,
		ValidationEnumsModule.UploadCategory.EYEBROW_EYELASH,
		ValidationEnumsModule.UploadCategory.RIGID_ACCESSORY,
		ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
		ValidationEnumsModule.UploadCategory.MAKEUP
	},
	requiredData = { ValidationEnumsModule.SharedDataMember.rootInstance },
	expectedFailures = {},
	run = function(p1, p2)
		-- upvalues: ConstantsModule (copy), ErrorSourceStringsModule (copy)
		local RootInstance = p2.rootInstance
		
		if ConstantsModule.BANNED_NAMES[RootInstance.Name] then
			p1:fail(ErrorSourceStringsModule.Keys.InstanceTreeBannedName, { InstancePath = RootInstance:GetFullName() })
		end
		for _, Descendant in RootInstance:GetDescendants() do
			for _, BannedClassName in ConstantsModule.BANNED_CLASS_NAMES do
				if Descendant:IsA(BannedClassName) then
					p1:fail(ErrorSourceStringsModule.Keys.InstanceTreeBannedClass, {
						InstancePath = Descendant:GetFullName(),
						ClassName = BannedClassName
					})
				end
			end
			if ConstantsModule.BANNED_NAMES[Descendant.Name] then
				p1:fail(ErrorSourceStringsModule.Keys.InstanceTreeBannedName, { InstancePath = Descendant:GetFullName() })
			end
		end
	end
}