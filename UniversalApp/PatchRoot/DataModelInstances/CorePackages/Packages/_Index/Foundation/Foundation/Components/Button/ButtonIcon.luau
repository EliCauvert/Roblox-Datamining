local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local Uiblox = BuilderIconsModule.Migration.uiblox
local ReactModule = require(Parent.React)
local _ = require(Foundation.Enums.ButtonVariant)
local _ = require(Foundation.Enums.InputSize)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local GetIconScaleModule = require(Foundation.Utility.getIconScale)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local UseButtonVariantsModule = require(script.Parent.useButtonVariants)
local UseTextSizeOffsetModule = require(Foundation.Providers.Style.useTextSizeOffset)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext

local function ButtonIcon(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ButtonIcon (copy), UseTokensModule (copy), UseTextSizeOffsetModule (copy), GetIconScaleModule (copy), UsePresentationContextFunction (copy), UseButtonVariantsModule (copy), IsBuilderOrMigratedIconFunction (copy), IsMigratedFunction (copy), Uiblox (copy), BuilderIconsModule (copy), ReactModule (copy), TextModule (copy), ImageModule (copy)
	local UseButtonVariantsModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(36, ButtonIcon)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextSizeOffsetModuleResult: number = UseTextSizeOffsetModule()
	local IconScaleModule, IconScaleModule2 = GetIconScaleModule(p1.icon, p1.size)
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseButtonVariantsModuleResult = UseButtonVariantsModule(UseTokensModuleResult, p1.size, p1.variant, if UsePresentationContextResult then UsePresentationContextResult.colorNamespace else nil)
	UseButtonVariantsModuleResult1 = UseButtonVariantsModuleResult
	
	if not p1.icon then
		return nil
	end
	if IsBuilderOrMigratedIconFunction(p1.icon) then
		local Name = if IsMigratedFunction(p1.icon) then Uiblox[p1.icon].name else p1.icon
		local BuilderIconsModuleFontEntry = BuilderIconsModule.Font[if IsMigratedFunction(p1.icon) then Uiblox[p1.icon].variant else BuilderIconsModule.IconVariant.Regular]
		local Offset = UseButtonVariantsModuleResult1.icon.size.Y.Offset
		local Offset1 = UseButtonVariantsModuleResult.icon.size.Y.Offset
		local CgResultEntry = CgResult[18]
		
		if CgResult[16] ~= Offset1 or CgResult[17] ~= BuilderIconsModuleFontEntry then
			CgResultEntry = { Font = BuilderIconsModuleFontEntry, FontSize = Offset }
			CgResult[16] = Offset1
			CgResult[17] = BuilderIconsModuleFontEntry
			CgResult[18] = CgResultEntry
		end
		local Size = UseButtonVariantsModuleResult1.icon.size
		local CgResultEntry1 = CgResult[22]
		
		if CgResult[19] ~= p1.disabledTransparencyBinding or CgResult[20] ~= p1.textTransparencyBinding or CgResult[21] ~= UseButtonVariantsModuleResult then
			local CgResultEntry2 = CgResult[25]
			
			if CgResult[23] ~= p1.disabledTransparencyBinding or CgResult[24] ~= p1.textTransparencyBinding then
				CgResultEntry2 = {
					p1.disabledTransparencyBinding,
					p1.textTransparencyBinding
				}
				local TextTransparencyBinding = p1.textTransparencyBinding
				CgResult[23] = p1.disabledTransparencyBinding
				CgResult[24] = TextTransparencyBinding
				CgResult[25] = CgResultEntry2
			end
			local JoinBindingsResult = ReactModule.joinBindings(CgResultEntry2)
			local MapFunction1 = JoinBindingsResult.map
			local CgResultEntry3: (any) -> any = CgResult[27]
			
			if CgResult[26] ~= UseButtonVariantsModuleResult then
				CgResultEntry3 = function(Entry)
					-- upvalues: UseButtonVariantsModuleResult1 (ref)
					return {
						Color3 = UseButtonVariantsModuleResult1.content.style.Color3,
						Transparency = Entry[2] + Entry[1]
					}
				end
				
				CgResult[26] = UseButtonVariantsModuleResult
				CgResult[27] = CgResultEntry3
			end
			CgResultEntry1 = MapFunction1(JoinBindingsResult, CgResultEntry3)
			local TextTransparencyBinding = p1.textTransparencyBinding
			CgResult[19] = p1.disabledTransparencyBinding
			CgResult[20] = TextTransparencyBinding
			CgResult[21] = UseButtonVariantsModuleResult
			CgResult[22] = CgResultEntry1
		end
		local Text = ("" .. tostring(p1.testId)) .. "--icon"
		local UITextSizeConstraint1 = nil
		
		if UseTextSizeOffsetModuleResult > 0 then
			local Offset2 = UseButtonVariantsModuleResult1.icon.size.Y.Offset
			local Offset21 = UseButtonVariantsModuleResult.icon.size.Y.Offset
			local UITextSizeConstraint = CgResult[29]
			
			if CgResult[28] ~= Offset21 then
				UITextSizeConstraint = ReactCompilerRuntimeModule.el("UITextSizeConstraint", { MaxTextSize = Offset2 }, nil, ReactCompilerRuntimeModule.PK)
				CgResult[28] = Offset21
				CgResult[29] = UITextSizeConstraint
			end
			UITextSizeConstraint1 = UITextSizeConstraint
		else
			UITextSizeConstraint1 = nil
		end
		local Size1 = UseButtonVariantsModuleResult.icon.size
		local JsxResult = CgResult[36]
		
		if CgResult[30] ~= Size1 or CgResult[31] ~= Name or (CgResult[32] ~= CgResultEntry or CgResult[33] ~= CgResultEntry1 or CgResult[34] ~= Text or CgResult[35] ~= UITextSizeConstraint1) then
			JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "position-center-center anchor-center-center",
				Text = Name,
				fontStyle = CgResultEntry,
				Size = Size,
				textStyle = CgResultEntry1,
				testId = Text
			}, { UITextSizeConstraint = UITextSizeConstraint1 })
			CgResult[30] = Size1
			CgResult[31] = Name
			CgResult[32] = CgResultEntry
			CgResult[33] = CgResultEntry1
			CgResult[34] = Text
			CgResult[35] = UITextSizeConstraint1
			CgResult[36] = JsxResult
		end
		return JsxResult
	else
		local _UDim2 = if IconScaleModule then UDim2.fromOffset(IconScaleModule.X, IconScaleModule.Y) else UseButtonVariantsModuleResult1.icon.size
		local MapResult = CgResult[4]
		
		if CgResult[1] ~= p1.disabledTransparencyBinding or CgResult[2] ~= p1.textTransparencyBinding or CgResult[3] ~= UseButtonVariantsModuleResult then
			local CgResultEntry4 = CgResult[7]
			
			if CgResult[5] ~= p1.disabledTransparencyBinding or CgResult[6] ~= p1.textTransparencyBinding then
				CgResultEntry4 = {
					p1.disabledTransparencyBinding,
					p1.textTransparencyBinding
				}
				local TextTransparencyBinding = p1.textTransparencyBinding
				CgResult[5] = p1.disabledTransparencyBinding
				CgResult[6] = TextTransparencyBinding
				CgResult[7] = CgResultEntry4
			end
			local JoinBindingsResult = ReactModule.joinBindings(CgResultEntry4)
			local MapFunction = JoinBindingsResult.map
			local v1: (any) -> any = CgResult[9]
			
			if CgResult[8] ~= UseButtonVariantsModuleResult then
				v1 = function(Entry)
					-- upvalues: UseButtonVariantsModuleResult1 (ref)
					return {
						Color3 = UseButtonVariantsModuleResult1.content.style.Color3,
						Transparency = Entry[2] + Entry[1]
					}
				end
				
				CgResult[8] = UseButtonVariantsModuleResult
				CgResult[9] = v1
			end
			MapResult = MapFunction(JoinBindingsResult, v1)
			local TextTransparencyBinding = p1.textTransparencyBinding
			CgResult[1] = p1.disabledTransparencyBinding
			CgResult[2] = TextTransparencyBinding
			CgResult[3] = UseButtonVariantsModuleResult
			CgResult[4] = MapResult
		end
		local Text = ("" .. tostring(p1.testId)) .. "--icon"
		local JsxResult = CgResult[15]
		
		if CgResult[10] ~= p1.icon or (CgResult[11] ~= IconScaleModule2 or CgResult[12] ~= _UDim2 or CgResult[13] ~= MapResult or CgResult[14] ~= Text) then
			JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
				tag = "position-center-center anchor-center-center",
				Image = p1.icon,
				Size = _UDim2,
				imageStyle = MapResult,
				scale = IconScaleModule2,
				testId = Text
			})
			CgResult[10] = p1.icon
			CgResult[11] = IconScaleModule2
			CgResult[12] = _UDim2
			CgResult[13] = MapResult
			CgResult[14] = Text
			CgResult[15] = JsxResult
		end
		return JsxResult
	end
end

return ButtonIcon