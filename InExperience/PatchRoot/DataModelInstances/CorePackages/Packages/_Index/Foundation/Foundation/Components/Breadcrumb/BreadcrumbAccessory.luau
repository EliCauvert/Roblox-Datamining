-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Uiblox = require(Parent.BuilderIcons).Migration.uiblox
local AvatarIconModule = require(Foundation.Components.AvatarIcon)
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local _ = require(Foundation.Enums.AvatarIconSize)
local _ = require(Foundation.Enums.IconSize)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: AccessoryTypeModule (copy), ReactModule (copy), AvatarIconModule (copy), IsBuilderOrMigratedIconFunction (copy), IconModule (copy), IsMigratedFunction (copy), Uiblox (copy), ImageModule (copy)
	local Variant = Frame.variant
	local Data = if type(Frame.config) == "string" then { iconName = Frame.config } else Frame.config
	
	if Data.type == AccessoryTypeModule.Avatar then
		return ReactModule.createElement(AvatarIconModule, {
			userId = Data.userId,
			size = Variant.avatarSize,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	end
	local IconName = Data.iconName
	
	if IsBuilderOrMigratedIconFunction(IconName) then
		return ReactModule.createElement(IconModule, {
			name = if IsMigratedFunction(IconName) then Uiblox[IconName].name else IconName,
			variant = if IsMigratedFunction(IconName) then Uiblox[IconName].variant else Data.iconVariant,
			size = Variant.iconSize,
			style = Variant.style,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	else
		return ReactModule.createElement(ImageModule, {
			Image = IconName,
			tag = Variant.tag,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	end
end)