local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local _ = require(Parent.React)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local InputSizeModule = require(Foundation.Enums.InputSize)
local IconButtonModule = require(Foundation.Components.IconButton)
local ViewModule = require(Foundation.Components.View)
local _ = require(script.Parent.Parent.useCardVariants)
local Icon = BuilderIconsModule.Icon
local Small = InputSizeModule.Small

local function CardActions(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), CardActions (copy), ButtonVariantModule (copy), IconButtonModule (copy), Icon (copy), Small (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(17, CardActions)
	local _Vector2 = if p1.isInline then nil else Vector2.new(1, 0)
	local _UDim2 = if p1.isInline then nil else UDim2.fromScale(1, 0)
	local LayoutOrder = if p1.isInline then 2 else nil
	local Text = ("" .. tostring(p1.testId)) .. "--actions"
	local Overflow = nil
	
	if p1.onOverflow then
		local OverMedia = if p1.isOverMedia then ButtonVariantModule.OverMedia else ButtonVariantModule.Utility
		local Text1 = ("" .. tostring(p1.testId)) .. "--overflow"
		local CgResultEntry = CgResult[5]
		
		if CgResult[1] ~= p1.onOverflow or CgResult[2] ~= p1.overflowRef or CgResult[3] ~= OverMedia or CgResult[4] ~= Text1 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
				isCircular = true,
				LayoutOrder = 1,
				onActivated = p1.onOverflow,
				icon = Icon.ThreeDotsHorizontal,
				variant = OverMedia,
				size = Small,
				ref = p1.overflowRef,
				testId = Text1
			})
			local OverflowRef = p1.overflowRef
			CgResult[1] = p1.onOverflow
			CgResult[2] = OverflowRef
			CgResult[3] = OverMedia
			CgResult[4] = Text1
			CgResult[5] = CgResultEntry
		end
		Overflow = CgResultEntry
	else
		Overflow = nil
	end
	local Close = nil
	if p1.onClose then
		local OverMedia = if p1.isOverMedia then ButtonVariantModule.OverMedia else ButtonVariantModule.Utility
		local Text2 = ("" .. tostring(p1.testId)) .. "--close"
		local CgResultEntry = CgResult[9]
		
		if CgResult[6] ~= p1.onClose or CgResult[7] ~= OverMedia or CgResult[8] ~= Text2 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(IconButtonModule, {
				isCircular = true,
				LayoutOrder = 2,
				onActivated = p1.onClose,
				icon = Icon.X,
				variant = OverMedia,
				size = Small,
				testId = Text2
			})
			CgResult[6] = p1.onClose
			CgResult[7] = OverMedia
			CgResult[8] = Text2
			CgResult[9] = CgResultEntry
		end
		Close = CgResultEntry
	else
		Close = nil
	end
	local CgResultEntry = CgResult[17]
	
	if CgResult[10] ~= p1.variantProps.actions.tag or CgResult[11] ~= _Vector2 or CgResult[12] ~= _UDim2 or CgResult[13] ~= LayoutOrder or CgResult[14] ~= Text or CgResult[15] ~= Overflow or CgResult[16] ~= Close then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 2,
			tag = p1.variantProps.actions.tag,
			AnchorPoint = _Vector2,
			Position = _UDim2,
			LayoutOrder = LayoutOrder,
			testId = Text
		}, { Overflow = Overflow, Close = Close })
		CgResult[10] = p1.variantProps.actions.tag
		CgResult[11] = _Vector2
		CgResult[12] = _UDim2
		CgResult[13] = LayoutOrder
		CgResult[14] = Text
		CgResult[15] = Overflow
		CgResult[16] = Close
		CgResult[17] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(CardActions, {
	"isInline", "isOverMedia", "onClose", "onOverflow", "overflowRef", "testId",
	"variantProps"
})

return CardActions