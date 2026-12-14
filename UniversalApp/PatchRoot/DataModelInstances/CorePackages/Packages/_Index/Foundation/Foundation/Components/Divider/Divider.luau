local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DividerVariantModule = require(Foundation.Enums.DividerVariant)
local OrientationModule = require(Foundation.Enums.Orientation)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseDividerVariantsModule = require(script.Parent.useDividerVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-divider",
	variant = DividerVariantModule.Default,
	orientation = OrientationModule.Horizontal
}

local function Divider(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Divider (copy), WithDefaultsModule (copy), config (copy), UseDividerVariantsModule (copy), UseTokensModule (copy), DividerVariantModule (copy), OrientationModule (copy), WithCommonPropsModule (copy), ViewModule (copy), ReactModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(15, Divider)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseDividerVariantsModuleResult = UseDividerVariantsModule(UseTokensModule(), WithDefaultsModuleResult.variant, WithDefaultsModuleResult.orientation)
	local IsNotOrientationMatch: boolean = WithDefaultsModuleResult.variant == DividerVariantModule.Heavy and WithDefaultsModuleResult.orientation ~= OrientationModule.Vertical
	local Tag = UseDividerVariantsModuleResult.container.tag
	local CgResultEntry = CgResult[4]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= WithDefaultsModuleResult or CgResult[3] ~= Tag then
		CgResultEntry = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseDividerVariantsModuleResult.container.tag,
			ref = Ref
		})
		CgResult[1] = Ref
		CgResult[2] = WithDefaultsModuleResult
		CgResult[3] = Tag
		CgResult[4] = CgResultEntry
	end
	local Size = UseDividerVariantsModuleResult.stroke.Size
	local BackgroundStyle = UseDividerVariantsModuleResult.stroke.backgroundStyle
	local CgResultEntry1 = CgResult[7]
	
	if CgResult[5] ~= Size or CgResult[6] ~= BackgroundStyle then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, { Size = Size, backgroundStyle = BackgroundStyle })
		CgResult[5] = Size
		CgResult[6] = BackgroundStyle
		CgResult[7] = CgResultEntry1
	end
	local DividerLine = nil
	if IsNotOrientationMatch then
		local Tag1 = UseDividerVariantsModuleResult.line.tag
		local Position = UseDividerVariantsModuleResult.line.position
		local BackgroundStyle1 = UseDividerVariantsModuleResult.line.backgroundStyle
		local CgResultEntry2 = CgResult[11]
		
		if CgResult[8] ~= BackgroundStyle1 or CgResult[9] ~= Position or CgResult[10] ~= Tag1 then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Tag1,
				Position = Position,
				backgroundStyle = BackgroundStyle1
			})
			CgResult[8] = BackgroundStyle1
			CgResult[9] = Position
			CgResult[10] = Tag1
			CgResult[11] = CgResultEntry2
		end
		DividerLine = CgResultEntry2
	else
		DividerLine = nil
	end
	local CgResultEntry3 = CgResult[15]
	
	if CgResult[12] ~= CgResultEntry or CgResult[13] ~= CgResultEntry1 or CgResult[14] ~= DividerLine then
		CgResultEntry3 = ReactModule.createElement(ViewModule, CgResultEntry, {
			DividerStroke = CgResultEntry1,
			DividerLine = DividerLine
		})
		CgResult[12] = CgResultEntry
		CgResult[13] = CgResultEntry1
		CgResult[14] = DividerLine
		CgResult[15] = CgResultEntry3
	end
	return CgResultEntry3
end

return ReactModule.memo(ReactModule.forwardRef(Divider))