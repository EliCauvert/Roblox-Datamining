local Parent = script:FindFirstAncestor("UserInfoHeaderWidget").Parent
local TextWidthModule = require(Parent.LayoutCore.textWidth)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local BadgeCapModule = require(script.Parent.badgeCap)
local BadgeMinWidthModule = require(script.Parent.badgeMinWidth)
local BadgeNameModule = require(script.Parent.badgeName)
local BadgeWidthModule = require(script.Parent.badgeWidth)
local Character = utf8.char(8230)

return function(p1, p2)
	-- upvalues: BadgeNameModule (copy), BadgeMinWidthModule (copy), WholePixelsModule (copy), BadgeCapModule (copy), TextWidthModule (copy), Character (copy), BadgeWidthModule (copy)
	local BadgeNameModuleResult: string = BadgeNameModule(p1)
	local BadgeMinWidthModuleResult = BadgeMinWidthModule(p1, p2)
	
	if p1 == nil or BadgeNameModuleResult == nil or BadgeMinWidthModuleResult == nil then
		return {
			{
				name = "hidden",
				slot = "trailing",
				min = 0,
				isHidden = true
			}
		}
	end
	local WholePixelsModuleResult = WholePixelsModule(p2.Size.Size_900)
	local NewWholePixelsModuleResult = WholePixelsModuleResult + WholePixelsModule(p2.Gap.Small)
	local BadgeCapModuleResult: number = BadgeCapModule(p2)
	local HeadingSmall = p2.Typography.HeadingSmall
	local TextWidthModuleResult: number = TextWidthModule(BadgeNameModuleResult, HeadingSmall, 1e999)
	local BadgeCapModuleResult1 = if TextWidthModuleResult == nil then BadgeCapModuleResult else math.ceil(TextWidthModuleResult)
	local NewBadgeMinWidthModuleResult = BadgeMinWidthModuleResult + BadgeCapModuleResult1
	local TextWidthModuleResult1: number = TextWidthModule(string.sub(BadgeNameModuleResult, 1, (utf8.offset(BadgeNameModuleResult, 2) or #BadgeNameModuleResult + 1) - 1) .. Character, HeadingSmall, 1e999)
	local Smallest = math.min(BadgeCapModuleResult, BadgeWidthModule({
		isVerified = false,
		hasRobloxSubscription = false,
		displayName = p1.displayName,
		username = p1.username
	}, p2) or NewWholePixelsModuleResult + BadgeCapModuleResult1)
	local Smallest1 = math.min(Smallest, NewWholePixelsModuleResult + (if TextWidthModuleResult1 == nil then 0 else math.ceil(TextWidthModuleResult1)))
	local List = {}
	
	if TextWidthModuleResult ~= nil and NewBadgeMinWidthModuleResult <= BadgeCapModuleResult then
		table.insert(List, {
			name = "full",
			slot = "trailing",
			min = NewBadgeMinWidthModuleResult,
			max = NewBadgeMinWidthModuleResult
		})
	end
	table.insert(List, {
		name = "ellipsized",
		slot = "trailing",
		rank = 20,
		min = Smallest1,
		max = Smallest
	})
	table.insert(List, {
		name = "avatar",
		slot = "trailing",
		rank = 30,
		min = WholePixelsModuleResult
	})
	table.insert(List, {
		name = "hidden",
		slot = "trailing",
		min = 0,
		isHidden = true,
		rank = 40
	})
	
	return List
end