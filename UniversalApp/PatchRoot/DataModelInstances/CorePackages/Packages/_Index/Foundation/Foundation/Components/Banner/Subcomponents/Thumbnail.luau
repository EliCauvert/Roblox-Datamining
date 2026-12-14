local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local _ = require(Parent.React)
local AvatarModule = require(Foundation.Components.Avatar)
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local AvatarSizeModule = require(Foundation.Enums.AvatarSize)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local IconSizeModule = require(Foundation.Enums.IconSize)
local _ = require(Foundation.Enums.UserPresence)

local function Thumbnail(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), Thumbnail (copy), UseTokensModule (copy), CardDensityModule (copy), AvatarSizeModule (copy), AvatarModule (copy), ImageModule (copy), IconModule (copy), IconSizeModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(20, Thumbnail)
	local UseTokensModuleResult = UseTokensModule()
	local Size1200 = if Frame.density == CardDensityModule.Compact then UseTokensModuleResult.Size.Size_1200 else UseTokensModuleResult.Size.Size_1600
	local Content = nil
	
	if Frame.thumbnail.type == "Avatar" then
		local Large = if Frame.density == CardDensityModule.Compact then AvatarSizeModule.Large else AvatarSizeModule.XLarge
		local Text = ("" .. tostring(Frame.testId)) .. "--thumbnail-avatar"
		local CgResultEntry = CgResult[15]
		
		if CgResult[11] ~= Frame.thumbnail.userId or CgResult[12] ~= Frame.thumbnail.userPresence or CgResult[13] ~= Large or CgResult[14] ~= Text then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(AvatarModule, {
				userId = Frame.thumbnail.userId,
				size = Large,
				userPresence = Frame.thumbnail.userPresence,
				testId = Text
			})
			local UserPresence = Frame.thumbnail.userPresence
			CgResult[11] = Frame.thumbnail.userId
			CgResult[12] = UserPresence
			CgResult[13] = Large
			CgResult[14] = Text
			CgResult[15] = CgResultEntry
		end
		Content = CgResultEntry
	else
		local JsxResult = nil
		if Frame.thumbnail.type == "Image" then
			local Text1 = ("" .. tostring(Frame.testId)) .. "--thumbnail-image"
			local CgResultEntry1 = CgResult[10]
			
			if CgResult[8] ~= Frame.thumbnail.image or CgResult[9] ~= Text1 then
				CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ImageModule, {
					tag = "size-full radius-medium",
					Image = Frame.thumbnail.image,
					ScaleType = Enum.ScaleType.Crop,
					testId = Text1
				})
				CgResult[8] = Frame.thumbnail.image
				CgResult[9] = Text1
				CgResult[10] = CgResultEntry1
			end
			JsxResult = CgResultEntry1
		else
			local JsxResult1 = nil
			if Frame.thumbnail.type == "Icon" then
				local Name = if typeof(Frame.thumbnail.icon) == "table" then Frame.thumbnail.icon.name else Frame.thumbnail.icon
				local Variant = if typeof(Frame.thumbnail.icon) == "table" then Frame.thumbnail.icon.variant else nil
				local Text3 = ("" .. tostring(Frame.testId)) .. "--thumbnail-icon"
				local JsxResult2 = CgResult[7]
				
				if CgResult[4] ~= Name or CgResult[5] ~= Variant or CgResult[6] ~= Text3 then
					JsxResult2 = ReactCompilerRuntimeModule.jsx(IconModule, {
						name = Name,
						variant = Variant,
						size = IconSizeModule.Large,
						testId = Text3
					})
					CgResult[4] = Name
					CgResult[5] = Variant
					CgResult[6] = Text3
					CgResult[7] = JsxResult2
				end
				JsxResult1 = JsxResult2
			else
				local Text2 = ("" .. tostring(Frame.testId)) .. "--thumbnail-slot"
				local CgResultEntry2 = CgResult[3]
				
				if CgResult[1] ~= Frame.thumbnail.children or CgResult[2] ~= Text2 then
					CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
						tag = "align-x-center align-y-center size-full clip",
						testId = Text2
					}, Frame.thumbnail.children)
					CgResult[1] = Frame.thumbnail.children
					CgResult[2] = Text2
					CgResult[3] = CgResultEntry2
				end
				JsxResult1 = CgResultEntry2
			end
			JsxResult = JsxResult1
		end
		Content = JsxResult
	end
	local _UDim2 = UDim2.fromOffset(Size1200, Size1200)
	local Text = ("" .. tostring(Frame.testId)) .. "--thumbnail"
	local CgResultEntry = CgResult[20]
	
	if CgResult[16] ~= Frame.LayoutOrder or CgResult[17] ~= Content or CgResult[18] ~= _UDim2 or CgResult[19] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "align-x-center align-y-center",
			Size = _UDim2,
			LayoutOrder = Frame.LayoutOrder,
			testId = Text
		}, { Content = Content })
		CgResult[16] = Frame.LayoutOrder
		CgResult[17] = Content
		CgResult[18] = _UDim2
		CgResult[19] = Text
		CgResult[20] = CgResultEntry
	end
	return CgResultEntry
end

return Thumbnail