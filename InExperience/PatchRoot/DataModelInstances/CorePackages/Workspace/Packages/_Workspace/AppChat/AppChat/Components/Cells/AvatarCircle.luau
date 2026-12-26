-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local AvatarOneToOneModule = require(script.AvatarOneToOne)
local AvatarGroupModule = require(script.AvatarGroup)
local Config = { presenceIndicatorSize = 14 }

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy), AvatarOneToOneModule (copy), AvatarGroupModule (copy)
	local UnionResult = CryoModule.Dictionary.union(p1, Config)
	
	if #UnionResult.thumbnails == 1 then
		return ReactModule.createElement(AvatarOneToOneModule, {
			circleColor3 = UnionResult.circleColor3,
			circleDividerColor3 = UnionResult.circleDividerColor3,
			circleDividerTransparency = UnionResult.circleDividerTransparency,
			circleInteriorBackgroundColor3 = UnionResult.circleInteriorBackgroundColor3,
			circleInteriorBackgroundTransparency = UnionResult.circleInteriorBackgroundTransparency,
			circleTransparency = UnionResult.circleTransparency,
			onActivated = UnionResult.onActivated,
			overlaySize = UnionResult.overlaySize,
			presenceImage = UnionResult.presenceImage,
			presenceImageColor3 = UnionResult.presenceImageColor3,
			presenceImageTransparency = UnionResult.presenceImageTransparency,
			presenceIndicatorSize = UnionResult.presenceIndicatorSize,
			selectable = UnionResult.selectable,
			showNewPresenceImage = UnionResult.showNewPresenceImage,
			thumbnail = UnionResult.thumbnails[1]
		})
	else
		return ReactModule.createElement(AvatarGroupModule, {
			circleColor3 = UnionResult.circleColor3,
			circleDividerColor3 = UnionResult.circleDividerColor3,
			circleDividerTransparency = UnionResult.circleDividerTransparency,
			circleInteriorBackgroundColor3 = UnionResult.circleInteriorBackgroundColor3,
			circleInteriorBackgroundTransparency = UnionResult.circleInteriorBackgroundTransparency,
			circleTransparency = UnionResult.circleTransparency,
			onActivated = UnionResult.onActivated,
			overlaySize = UnionResult.overlaySize,
			selectable = UnionResult.selectable,
			thumbnails = UnionResult.thumbnails
		})
	end
end