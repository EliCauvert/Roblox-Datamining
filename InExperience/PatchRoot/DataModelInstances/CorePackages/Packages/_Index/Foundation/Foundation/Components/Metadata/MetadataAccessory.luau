-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local AvatarIconModule = require(Foundation.Components.AvatarIcon)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(script.Parent.useMetadataVariants)

return function(Frame: Frame)
	-- upvalues: AccessoryTypeModule (copy), ReactModule (copy), ViewModule (copy), AvatarIconModule (copy), IconModule (copy)
	local Variant = Frame.variant
	local Data = if type(Frame.config) == "string" then { iconName = Frame.config } else Frame.config
	
	if Data.type == AccessoryTypeModule.Avatar then
		return ReactModule.createElement(ViewModule, { tag = Variant.avatarTag, LayoutOrder = Frame.LayoutOrder }, {
			Avatar = ReactModule.createElement(AvatarIconModule, {
				userId = Data.userId,
				size = Variant.avatarSize,
				testId = Frame.testId
			})
		})
	else
		return ReactModule.createElement(IconModule, {
			name = Data.iconName,
			variant = Data.iconVariant,
			size = Variant.iconSize,
			style = Variant.style,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	end
end