local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Uiblox = require(Parent.BuilderIcons).Migration.uiblox
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local ViewModule = require(Foundation.Components.View)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local UseCumulativeBackgroundModule = require(Foundation.Utility.useCumulativeBackground)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local AvatarGroupModule = require(Foundation.Components.AvatarGroup)
local _ = require(Foundation.Enums.AvatarGroupType)
local UseBackgroundStyleFunction = require(Foundation.Providers.Style.BackgroundStyleContext).useBackgroundStyle
local _ = require(Foundation.Components.Types)
local FlagsModule = require(Foundation.Utility.Flags)
local UseAccessoryVariantsModule = require(script.Parent.useAccessoryVariants)
local _ = require(Foundation.Enums.ChipSize)

local function AvatarGroupWrapper(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), AvatarGroupWrapper (copy), UseBackgroundStyleFunction (copy), UseCumulativeBackgroundModule (copy), ReactModule (copy), AvatarGroupModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(2, AvatarGroupWrapper)
	local UseBackgroundStyleResult = UseBackgroundStyleFunction()
	local Copy = table.clone(p1.config.props)
	Copy.size = p1.size
	Copy.backplateStyle = UseCumulativeBackgroundModule(UseBackgroundStyleResult, p1.chipBackgroundStyle)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= Copy then
		CgResultEntry = ReactModule.createElement(AvatarGroupModule, Copy)
		CgResult[1] = Copy
		CgResult[2] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), FlagsModule (copy), UseAccessoryVariantsModule (copy), AvatarGroupWrapper (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), IconModule (copy), ImageModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(18)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return if type(p1.config) == "string" then { isCircular = false, iconName = p1.config } else p1.config
	end, { p1.config })
	local UseAccessoryVariantsModuleResult = UseAccessoryVariantsModule(UseTokensModule(), p1.size, p1.isLeading, if FlagsModule.FoundationFixChipAccessoryLayout then UseMemoResult.type == "AvatarGroup" else UseMemoResult.type == "AvatarGroup" or UseMemoResult.isCircular or false, p1.isIconOnly)
	local Element = nil
	
	if UseMemoResult.type == "AvatarGroup" then
		local CResultEntry = CResult[11]
		
		if CResult[10] ~= p1 then
			CResultEntry = ReactModule.createElement(AvatarGroupWrapper, p1)
			CResult[10] = p1
			CResult[11] = CResultEntry
		end
		Element = CResultEntry
	elseif IsBuilderOrMigratedIconFunction(UseMemoResult.iconName) then
		local Name = if IsMigratedFunction(UseMemoResult.iconName) then Uiblox[UseMemoResult.iconName].name else UseMemoResult.iconName
		local Variant = if IsMigratedFunction(UseMemoResult.iconName) then Uiblox[UseMemoResult.iconName].variant else UseMemoResult.iconVariant
		local Offset = UseAccessoryVariantsModuleResult.accessory.Size.Y.Offset
		local ContentStyle = p1.contentStyle
		local CResultEntry1 = CResult[9]
		
		if CResult[5] ~= p1.contentStyle or CResult[6] ~= Offset or CResult[7] ~= Name or CResult[8] ~= Variant then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Name,
				variant = Variant,
				size = Offset,
				style = ContentStyle
			})
			CResult[5] = p1.contentStyle
			CResult[6] = Offset
			CResult[7] = Name
			CResult[8] = Variant
			CResult[9] = CResultEntry1
		end
		Element = CResultEntry1
	else
		local Size = UseAccessoryVariantsModuleResult.accessory.Size
		local ContentStyle1 = p1.contentStyle
		local CResultEntry2 = CResult[4]
		
		if CResult[1] ~= p1.contentStyle or CResult[2] ~= UseMemoResult.iconName or CResult[3] ~= Size then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = UseMemoResult.iconName,
				Size = Size,
				imageStyle = ContentStyle1
			})
			local IconName = UseMemoResult.iconName
			CResult[1] = p1.contentStyle
			CResult[2] = IconName
			CResult[3] = Size
			CResult[4] = CResultEntry2
		end
		Element = CResultEntry2
	end
	local Padding = UseAccessoryVariantsModuleResult.accessory.padding
	local IsDisabled = p1.isDisabled
	local LayoutOrder: number = if p1.isLeading then 1 else 3
	local TestId = p1.testId
	local CResultEntry = CResult[18]
	
	if CResult[12] ~= p1.isDisabled or CResult[13] ~= p1.testId or CResult[14] ~= UseMemoResult.onActivated or (CResult[15] ~= Padding or CResult[16] ~= LayoutOrder or CResult[17] ~= Element) then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "auto-xy",
			padding = Padding,
			onActivated = UseMemoResult.onActivated,
			isDisabled = IsDisabled,
			LayoutOrder = LayoutOrder,
			testId = TestId
		}, Element)
		local TestId1 = p1.testId
		local OnActivated = UseMemoResult.onActivated
		CResult[12] = p1.isDisabled
		CResult[13] = TestId1
		CResult[14] = OnActivated
		CResult[15] = Padding
		CResult[16] = LayoutOrder
		CResult[17] = Element
		CResult[18] = CResultEntry
	end
	return CResultEntry
end)