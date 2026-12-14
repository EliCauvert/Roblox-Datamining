local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local BadgeModule = require(Foundation.Components.Badge)
local BuilderIconsModule = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Enums.IconSize)
local ImageModule = require(Foundation.Components.Image)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local _ = require(Foundation.Enums.StatusIndicatorShape)
local _ = require(Foundation.Enums.StatusIndicatorVariant)
local _ = require(Foundation.Components.Types)
local GetIconScaleModule = require(Foundation.Utility.getIconScale)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local Uiblox = BuilderIconsModule.Migration.uiblox

local function TabItemAccessory(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), TabItemAccessory (copy), BadgeModule (copy), ReactModule (copy), StatusIndicatorModule (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), IconModule (copy), GetIconScaleModule (copy), ImageModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(33, TabItemAccessory)
	
	if Frame.accessory.type == "Badge" then
		local CgResultEntry = CgResult[33]
		
		if CgResult[28] ~= Frame.LayoutOrder or CgResult[29] ~= Frame.accessory.icon or CgResult[30] ~= Frame.accessory.text or CgResult[31] ~= Frame.accessory.variant or CgResult[32] ~= Frame.testId then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(BadgeModule, {
				text = Frame.accessory.text,
				icon = Frame.accessory.icon,
				variant = Frame.accessory.variant,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local Icon = Frame.accessory.icon
			local Text = Frame.accessory.text
			local Variant = Frame.accessory.variant
			local TestId = Frame.testId
			CgResult[28] = Frame.LayoutOrder
			CgResult[29] = Icon
			CgResult[30] = Text
			CgResult[31] = Variant
			CgResult[32] = TestId
			CgResult[33] = CgResultEntry
		end
		return CgResultEntry
	elseif Frame.accessory.type == "StatusIndicator" then
		local CgResultEntry2 = nil
		if Frame.accessory.value then
			local CgResultEntry = CgResult[25]
			
			if CgResult[20] ~= Frame.LayoutOrder or CgResult[21] ~= Frame.accessory.max or CgResult[22] ~= Frame.accessory.value or CgResult[23] ~= Frame.accessory.variant or CgResult[24] ~= Frame.testId then
				CgResultEntry = {
					value = Frame.accessory.value,
					variant = Frame.accessory.variant,
					max = Frame.accessory.max,
					LayoutOrder = Frame.LayoutOrder,
					testId = Frame.testId
				}
				local Max = Frame.accessory.max
				local Value = Frame.accessory.value
				local Variant = Frame.accessory.variant
				local TestId = Frame.testId
				CgResult[20] = Frame.LayoutOrder
				CgResult[21] = Max
				CgResult[22] = Value
				CgResult[23] = Variant
				CgResult[24] = TestId
				CgResult[25] = CgResultEntry
			end
			CgResultEntry2 = CgResultEntry
		else
			local CgResultEntry1 = CgResult[19]
			
			if CgResult[15] ~= Frame.LayoutOrder or CgResult[16] ~= Frame.accessory.shape or CgResult[17] ~= Frame.accessory.variant or CgResult[18] ~= Frame.testId then
				CgResultEntry1 = {
					variant = Frame.accessory.variant,
					shape = Frame.accessory.shape,
					LayoutOrder = Frame.LayoutOrder,
					testId = Frame.testId
				}
				local Shape = Frame.accessory.shape
				local Variant = Frame.accessory.variant
				local TestId = Frame.testId
				CgResult[15] = Frame.LayoutOrder
				CgResult[16] = Shape
				CgResult[17] = Variant
				CgResult[18] = TestId
				CgResult[19] = CgResultEntry1
			end
			CgResultEntry2 = CgResultEntry1
		end
		local CgResultEntry = CgResult[27]
		
		if CgResult[26] ~= CgResultEntry2 then
			CgResultEntry = ReactModule.createElement(StatusIndicatorModule, CgResultEntry2)
			CgResult[26] = CgResultEntry2
			CgResult[27] = CgResultEntry
		end
		return CgResultEntry
	elseif IsBuilderOrMigratedIconFunction(Frame.accessory.iconName) then
		local Name = if IsMigratedFunction(Frame.accessory.iconName) then Uiblox[Frame.accessory.iconName].name else Frame.accessory.iconName
		local Variant = if IsMigratedFunction(Frame.accessory.iconName) then Uiblox[Frame.accessory.iconName].variant else Frame.accessory.iconVariant
		local CgResultEntry = CgResult[14]
		
		if CgResult[8] ~= Frame.LayoutOrder or CgResult[9] ~= Frame.contentStyle or CgResult[10] ~= Frame.iconSize or CgResult[11] ~= Frame.testId or CgResult[12] ~= Name or CgResult[13] ~= Variant then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Name,
				variant = Variant,
				size = Frame.iconSize,
				style = Frame.contentStyle,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local ContentStyle = Frame.contentStyle
			local IconSize = Frame.iconSize
			local TestId = Frame.testId
			CgResult[8] = Frame.LayoutOrder
			CgResult[9] = ContentStyle
			CgResult[10] = IconSize
			CgResult[11] = TestId
			CgResult[12] = Name
			CgResult[13] = Variant
			CgResult[14] = CgResultEntry
		end
		return CgResultEntry
	else
		local IconScaleModule, IconScaleModule2 = GetIconScaleModule(Frame.accessory.iconName, Frame.iconSize)
		
		if not IconScaleModule then
			return nil
		end
		local _UDim2 = UDim2.fromOffset(IconScaleModule.X, IconScaleModule.Y)
		local CgResultEntry = CgResult[7]
		
		if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.accessory.iconName or CgResult[3] ~= Frame.contentStyle or CgResult[4] ~= Frame.testId or CgResult[5] ~= IconScaleModule2 or CgResult[6] ~= _UDim2 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = Frame.accessory.iconName,
				Size = _UDim2,
				imageStyle = Frame.contentStyle,
				scale = IconScaleModule2,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local IconName = Frame.accessory.iconName
			local ContentStyle = Frame.contentStyle
			local TestId = Frame.testId
			CgResult[1] = Frame.LayoutOrder
			CgResult[2] = IconName
			CgResult[3] = ContentStyle
			CgResult[4] = TestId
			CgResult[5] = IconScaleModule2
			CgResult[6] = _UDim2
			CgResult[7] = CgResultEntry
		end
		return CgResultEntry
	end
end

return {
	resolve = function(IconName, IconName1, IconName2, p1)
		local Config = if IconName2 == nil then if typeof(IconName) == "string" then { iconName = IconName } else IconName elseif typeof(IconName2) == "string" then { iconName = IconName2 } else {
			iconName = IconName2.name,
			iconVariant = IconName2.variant
		}
		
		if p1 ~= nil then
			return Config, {
				type = "StatusIndicator",
				variant = p1.variant,
				shape = p1.shape,
				value = p1.value,
				max = p1.max
			}
		elseif typeof(IconName1) == "string" then
			return Config, { iconName = IconName1 }
		else
			return Config, IconName1
		end
	end,
	TabItemAccessory = TabItemAccessory
}