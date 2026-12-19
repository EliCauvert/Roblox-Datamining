local TextWidthModule = require(script:FindFirstAncestor("UserInfoHeaderWidget").Parent.LayoutCore.textWidth)
local BadgeNameModule = require(script.Parent.badgeName)
local BadgeMinWidthModule = require(script.Parent.badgeMinWidth)
local BadgeCapModule = require(script.Parent.badgeCap)

return function(p1, p2): number?
	-- upvalues: BadgeNameModule (copy), BadgeCapModule (copy), BadgeMinWidthModule (copy), TextWidthModule (copy)
	local BadgeNameModuleResult = BadgeNameModule(p1)
	
	if p1 == nil or BadgeNameModuleResult == nil then
		return nil
	else
		local BadgeCapModuleResult: number = BadgeCapModule(p2)
		local BadgeMinWidthModuleResult: number = BadgeMinWidthModule(p1, p2)
		local Largest = math.max(0, BadgeCapModuleResult - BadgeMinWidthModuleResult)
		
		return (math.min(BadgeCapModuleResult, BadgeMinWidthModuleResult + math.ceil(TextWidthModule(BadgeNameModuleResult, p2.Typography.HeadingSmall, Largest) or Largest)))
	end
end