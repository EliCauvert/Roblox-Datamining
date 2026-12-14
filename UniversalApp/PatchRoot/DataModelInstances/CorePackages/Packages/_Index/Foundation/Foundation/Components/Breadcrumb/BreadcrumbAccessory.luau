local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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

local function BreadcrumbAccessory(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BreadcrumbAccessory (copy), AccessoryTypeModule (copy), AvatarIconModule (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), IconModule (copy), ImageModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(12, BreadcrumbAccessory)
	local Config = if type(Frame.config) == "string" then { iconName = Frame.config } else Frame.config
	
	if Config.type == AccessoryTypeModule.Avatar then
		local UserId = Config.userId
		local CgResultEntry = CgResult[12]
		
		if CgResult[8] ~= Frame.LayoutOrder or CgResult[9] ~= Frame.testId or CgResult[10] ~= Frame.variant.avatarSize or CgResult[11] ~= UserId then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(AvatarIconModule, {
				userId = UserId,
				size = Frame.variant.avatarSize,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local TestId = Frame.testId
			local AvatarSize = Frame.variant.avatarSize
			CgResult[8] = Frame.LayoutOrder
			CgResult[9] = TestId
			CgResult[10] = AvatarSize
			CgResult[11] = UserId
			CgResult[12] = CgResultEntry
		end
		return CgResultEntry
	else
		local IconName = Config.iconName
		
		if not IsBuilderOrMigratedIconFunction(IconName) then
			return ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = IconName,
				tag = Frame.variant.tag,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
		end
		local Name = if IsMigratedFunction(IconName) then Uiblox[IconName].name else IconName
		local Variant = if IsMigratedFunction(IconName) then Uiblox[IconName].variant else Config.iconVariant
		local CgResultEntry = CgResult[7]
		
		if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.testId or CgResult[3] ~= Frame.variant.iconSize or CgResult[4] ~= Frame.variant.style or CgResult[5] ~= Name or CgResult[6] ~= Variant then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Name,
				variant = Variant,
				size = Frame.variant.iconSize,
				style = Frame.variant.style,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local TestId = Frame.testId
			local IconSize = Frame.variant.iconSize
			local Style = Frame.variant.style
			CgResult[1] = Frame.LayoutOrder
			CgResult[2] = TestId
			CgResult[3] = IconSize
			CgResult[4] = Style
			CgResult[5] = Name
			CgResult[6] = Variant
			CgResult[7] = CgResultEntry
		end
		return CgResultEntry
	end
end

return ReactModule.memo(BreadcrumbAccessory)