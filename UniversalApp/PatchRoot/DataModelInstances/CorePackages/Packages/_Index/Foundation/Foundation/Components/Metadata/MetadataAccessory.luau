local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local AvatarIconModule = require(Foundation.Components.AvatarIcon)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(script.Parent.useMetadataVariants)

local function MetadataAccessoryElement(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), MetadataAccessoryElement (copy), AccessoryTypeModule (copy), AvatarIconModule (copy), ViewModule (copy), IconModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(16, MetadataAccessoryElement)
	local Config = nil
	
	if type(Frame.config) == "string" then
		local CgResultEntry = CgResult[2]
		
		if CgResult[1] ~= Frame.config then
			CgResultEntry = { iconName = Frame.config }
			CgResult[1] = Frame.config
			CgResult[2] = CgResultEntry
		end
		Config = CgResultEntry
	else
		Config = Frame.config
	end
	if Config.type == AccessoryTypeModule.Avatar then
		local UserId = Config.userId
		local _ = CgResult[15]
		local CgResultEntry = CgResult[16]
		
		if CgResult[10] ~= Frame.LayoutOrder or CgResult[11] ~= Frame.testId or CgResult[12] ~= Frame.variant.avatarSize or CgResult[13] ~= Frame.variant.avatarTag or CgResult[14] ~= UserId then
			local JsxResult = ReactCompilerRuntimeModule.jsx(AvatarIconModule, {
				userId = UserId,
				size = Frame.variant.avatarSize,
				testId = Frame.testId
			})
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Frame.variant.avatarTag,
				LayoutOrder = Frame.LayoutOrder
			}, { Avatar = JsxResult })
			local TestId = Frame.testId
			local AvatarSize = Frame.variant.avatarSize
			local AvatarTag = Frame.variant.avatarTag
			CgResult[10] = Frame.LayoutOrder
			CgResult[11] = TestId
			CgResult[12] = AvatarSize
			CgResult[13] = AvatarTag
			CgResult[14] = UserId
			CgResult[15] = JsxResult
			CgResult[16] = CgResultEntry
		end
		return CgResultEntry
	else
		local IconName = Config.iconName
		local IconVariant = Config.iconVariant
		local CgResultEntry1 = CgResult[9]
		
		if CgResult[3] ~= Frame.LayoutOrder or CgResult[4] ~= Frame.testId or CgResult[5] ~= Frame.variant.iconSize or CgResult[6] ~= Frame.variant.style or CgResult[7] ~= IconName or CgResult[8] ~= IconVariant then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = IconName,
				variant = IconVariant,
				size = Frame.variant.iconSize,
				style = Frame.variant.style,
				LayoutOrder = Frame.LayoutOrder,
				testId = Frame.testId
			})
			local TestId = Frame.testId
			local IconSize = Frame.variant.iconSize
			local Style = Frame.variant.style
			CgResult[3] = Frame.LayoutOrder
			CgResult[4] = TestId
			CgResult[5] = IconSize
			CgResult[6] = Style
			CgResult[7] = IconName
			CgResult[8] = IconVariant
			CgResult[9] = CgResultEntry1
		end
		return CgResultEntry1
	end
end

ReactCompilerRuntimeModule.am(MetadataAccessoryElement, { "LayoutOrder", "config", "testId", "variant" })

return MetadataAccessoryElement