-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local Categories = {
	ValidationEnumsModule.UploadCategory.EMOTE_ANIMATION,
	ValidationEnumsModule.UploadCategory.ANIMATION
}
local RequiredData = { ValidationEnumsModule.SharedDataMember.curveAnimations }
local PrereqTests = {
	ValidationEnumsModule.ValidationModule.CurveAnimDataAvailable
}

local function isTimeStamp(Text: string): boolean --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	return #Text <= 30 and string.match(Text, "^[0-9]+$") ~= nil
end

return {
	categories = Categories,
	requiredData = RequiredData,
	expectedFailures = {},
	prereqTests = PrereqTests,
	run = function(p1, p2)
		-- upvalues: CollectionService (copy), ErrorSourceStringsModule (copy), isTimeStamp (copy)
		local List = nil
		for _, CurveAnimation in p2.curveAnimations do
			for _, Child in CurveAnimation:GetChildren() do
				local Descendants = Child:GetDescendants()
				table.insert(Descendants, Child)
				List = {}
				
				for _, Descendant in Descendants do
					if #CollectionService:GetTags(Descendant) > 0 then
						table.insert(List, Descendant:GetFullName())
					end
				end
				if #List > 0 then
					p1:fail(ErrorSourceStringsModule.Keys.InstanceTagsFound, { ProblematicDescendantPaths = table.concat(List, ", ") })
					break
				end
			end
			local Tags = CollectionService:GetTags(CurveAnimation)
			local CountTags = #Tags
			
			if CountTags > 0 then
				if not (CountTags > 1) then
					local Tag: string = Tags[1]
					
					if isTimeStamp(Tag) then
						continue
					end
				end
				p1:fail(ErrorSourceStringsModule.Keys.CurveAnim_InvalidTags)
				break
			end
		end
	end
}