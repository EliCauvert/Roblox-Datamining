local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AvatarModule = require(Foundation.Components.Avatar)
local BadgeModule = require(Foundation.Components.Badge)
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local FlagsModule = require(Foundation.Utility.Flags)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local NormalizeIconNameFunction = IconMigrationUtilsModule.normalizeIconName
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local _ = require(Foundation.Providers.Style.Tokens)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local _ = require(Foundation.Enums.InputSize)
local config = {
	isIconSize = true,
	colorNamespace = require(Foundation.Enums.ColorNamespace).Color
}
local list = { false }

local function Accessory(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), Accessory (copy), AccessoryTypeModule (copy), list (copy), config (copy), AvatarModule (copy), ReactModule (copy), PresentationContextModule (copy), ViewModule (copy), TextModule (copy), BadgeModule (copy), FlagsModule (copy), IsBuilderOrMigratedIconFunction (copy), ImageModule (copy), NormalizeIconNameFunction (copy), IconModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(36, Accessory)
	
	if Frame.accessory == nil then
		return nil
	end
	local Text = (("" .. tostring("align-x-center align-y-center")) .. " ") .. tostring(Frame.iconVariant.tag)
	
	if Frame.accessory.type == AccessoryTypeModule.Avatar then
		local Entry = list[1]
		
		if Entry == false then
			Entry = { value = config }
			list[1] = Entry
		end
		local _ = CgResult[34]
		local _ = CgResult[35]
		local CgResultEntry = CgResult[36]
		
		if CgResult[28] ~= Frame.LayoutOrder or CgResult[29] ~= Frame.accessory.userId or CgResult[30] ~= Frame.size or CgResult[31] ~= Frame.testId or CgResult[32] ~= Frame.tokens.Color.Shift.Shift_200 or CgResult[33] ~= Text then
			local JsxResult = ReactCompilerRuntimeModule.jsx(AvatarModule, {
				userId = Frame.accessory.userId,
				backplateStyle = Frame.tokens.Color.Shift.Shift_200,
				size = Frame.size
			})
			local Element = ReactModule.createElement(PresentationContextModule.Provider, Entry, { Avatar = JsxResult })
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = Frame.LayoutOrder,
				tag = Text,
				testId = Frame.testId
			}, { Avatar = Element })
			local UserId = Frame.accessory.userId
			local Size = Frame.size
			local TestId = Frame.testId
			local Shift200 = Frame.tokens.Color.Shift.Shift_200
			CgResult[28] = Frame.LayoutOrder
			CgResult[29] = UserId
			CgResult[30] = Size
			CgResult[31] = TestId
			CgResult[32] = Shift200
			CgResult[33] = Text
			CgResult[34] = JsxResult
			CgResult[35] = Element
			CgResult[36] = CgResultEntry
		end
		return CgResultEntry
	elseif Frame.accessory.type == "Hint" then
		local _ = CgResult[26]
		local CgResultEntry = CgResult[27]
		
		if CgResult[23] ~= Frame.LayoutOrder or CgResult[24] ~= Frame.accessory.text or CgResult[25] ~= Frame.testId then
			local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "auto-xy text-caption-medium content-muted",
				Text = Frame.accessory.text
			})
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row align-y-center auto-xy padding-x-xsmall radius-small bg-shift-200",
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			}, { Text = JsxResult })
			local Text1 = Frame.accessory.text
			local TestId = Frame.testId
			CgResult[23] = Frame.LayoutOrder
			CgResult[24] = Text1
			CgResult[25] = TestId
			CgResult[26] = JsxResult
			CgResult[27] = CgResultEntry
		end
		return CgResultEntry
	elseif Frame.accessory.type == "Badge" then
		local CgResultEntry = CgResult[22]
		
		if CgResult[17] ~= Frame.LayoutOrder or CgResult[18] ~= Frame.accessory.icon or CgResult[19] ~= Frame.accessory.text or CgResult[20] ~= Frame.accessory.variant or CgResult[21] ~= Frame.testId then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(BadgeModule, {
				LayoutOrder = Frame.LayoutOrder,
				text = Frame.accessory.text,
				icon = Frame.accessory.icon,
				variant = Frame.accessory.variant,
				testId = Frame.testId
			})
			local Icon = Frame.accessory.icon
			local Text2 = Frame.accessory.text
			local Variant = Frame.accessory.variant
			local TestId = Frame.testId
			CgResult[17] = Frame.LayoutOrder
			CgResult[18] = Icon
			CgResult[19] = Text2
			CgResult[20] = Variant
			CgResult[21] = TestId
			CgResult[22] = CgResultEntry
		end
		return CgResultEntry
	elseif FlagsModule.FoundationBaseMenuAccessorySizing and not IsBuilderOrMigratedIconFunction(Frame.accessory.iconName) then
		local Text3 = ("" .. tostring(Frame.testId)) .. "--media"
		local _ = CgResult[15]
		local CgResultEntry = CgResult[16]
		
		if CgResult[10] ~= Frame.LayoutOrder or CgResult[11] ~= Frame.accessory.iconName or CgResult[12] ~= Frame.testId or CgResult[13] ~= Text or CgResult[14] ~= Text3 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
				tag = "size-full-full radius-xsmall",
				Image = Frame.accessory.iconName,
				ScaleType = Enum.ScaleType.Crop,
				testId = Text3
			})
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = Frame.LayoutOrder,
				tag = Text,
				testId = Frame.testId
			}, { Media = JsxResult })
			local IconName = Frame.accessory.iconName
			local TestId = Frame.testId
			CgResult[10] = Frame.LayoutOrder
			CgResult[11] = IconName
			CgResult[12] = TestId
			CgResult[13] = Text
			CgResult[14] = Text3
			CgResult[15] = JsxResult
			CgResult[16] = CgResultEntry
		end
		return CgResultEntry
	else
		local NormalizeIconNameResult = if FlagsModule.FoundationBaseMenuAccessorySizing then NormalizeIconNameFunction(Frame.accessory.iconName) else nil
		local Name = if FlagsModule.FoundationBaseMenuAccessorySizing then NormalizeIconNameResult.name else Frame.accessory.iconName
		local Variant = FlagsModule.FoundationBaseMenuAccessorySizing and NormalizeIconNameResult.variant or Frame.accessory.iconVariant
		local _ = CgResult[8]
		local CgResultEntry1 = CgResult[9]
		
		if CgResult[1] ~= Frame.LayoutOrder or (CgResult[2] ~= Frame.iconVariant.size or CgResult[3] ~= Frame.iconVariant.style or CgResult[4] ~= Frame.testId or CgResult[5] ~= Text or CgResult[6] ~= Name or CgResult[7] ~= Variant) then
			local JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Name,
				variant = Variant,
				style = Frame.iconVariant.style,
				size = Frame.iconVariant.size
			})
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = Frame.LayoutOrder,
				tag = Text,
				testId = Frame.testId
			}, { Icon = JsxResult })
			local Size = Frame.iconVariant.size
			local Style = Frame.iconVariant.style
			local TestId = Frame.testId
			CgResult[1] = Frame.LayoutOrder
			CgResult[2] = Size
			CgResult[3] = Style
			CgResult[4] = TestId
			CgResult[5] = Text
			CgResult[6] = Name
			CgResult[7] = Variant
			CgResult[8] = JsxResult
			CgResult[9] = CgResultEntry1
		end
		return CgResultEntry1
	end
end

return Accessory