local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local TextModule = require(Components.Text)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputPlacementModule = require(Foundation.Enums.InputPlacement)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputGroupContextModule = require(script.Parent.InputGroupContext)
local UseInputGroupVariantsModule = require(script.Parent.useInputGroupVariants)
local config = {
	testId = "--foundation-internal-input-group",
	size = InputSizeModule.Medium,
	placement = InputPlacementModule.Start
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseInputGroupVariantsModule (copy), UseTokensModule (copy), WithCommonPropsModule (copy), TextModule (copy), ReactModule (copy), ViewModule (copy), InputGroupContextModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(23)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseInputGroupVariantsModuleResult = UseInputGroupVariantsModule(UseTokensModule(), WithDefaultsModuleResult.size)
	local Placement = WithDefaultsModuleResult.placement
	local Size = WithDefaultsModuleResult.size
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Placement or CResult[2] ~= Size then
		CResultEntry = {
			size = WithDefaultsModuleResult.size,
			placement = WithDefaultsModuleResult.placement
		}
		CResult[1] = Placement
		CResult[2] = Size
		CResult[3] = CResultEntry
	end
	local Tag = UseInputGroupVariantsModuleResult.container.tag
	local CResultEntry1 = CResult[7]
	
	if CResult[4] ~= Ref or CResult[5] ~= WithDefaultsModuleResult or CResult[6] ~= Tag then
		CResultEntry1 = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseInputGroupVariantsModuleResult.container.tag,
			ref = Ref
		})
		CResult[4] = Ref
		CResult[5] = WithDefaultsModuleResult
		CResult[6] = Tag
		CResult[7] = CResultEntry1
	end
	local CResultEntry2 = CResult[9]
	
	if CResult[8] ~= CResultEntry then
		CResultEntry2 = { value = CResultEntry }
		CResult[8] = CResultEntry
		CResult[9] = CResultEntry2
	end
	local GroupLabel = nil
	if WithDefaultsModuleResult.legend ~= nil and WithDefaultsModuleResult.legend ~= "" then
		local Legend = WithDefaultsModuleResult.legend
		local Tag1 = UseInputGroupVariantsModuleResult.legend.tag
		local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--label"
		local Legend1 = WithDefaultsModuleResult.legend
		local CResultEntry3 = CResult[13]
		
		if CResult[10] ~= Legend1 or CResult[11] ~= Tag1 or CResult[12] ~= Text then
			CResultEntry3 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 0,
				Text = Legend,
				tag = Tag1,
				testId = Text
			})
			CResult[10] = Legend1
			CResult[11] = Tag1
			CResult[12] = Text
			CResult[13] = CResultEntry3
		end
		GroupLabel = CResultEntry3
	else
		GroupLabel = nil
	end
	local Tag2 = UseInputGroupVariantsModuleResult.children.tag
	local CResultEntry4 = CResult[15]
	
	if CResult[14] ~= Tag2 then
		CResultEntry4 = { LayoutOrder = 1, tag = Tag2 }
		CResult[14] = Tag2
		CResult[15] = CResultEntry4
	end
	local Children = WithDefaultsModuleResult.children
	local Children1 = WithDefaultsModuleResult.children
	local _ = CResult[21]
	local _ = CResult[22]
	local CResultEntry3 = CResult[23]
	
	if CResult[16] ~= Children1 or CResult[17] ~= CResultEntry1 or CResult[18] ~= CResultEntry2 or CResult[19] ~= GroupLabel or CResult[20] ~= CResultEntry4 then
		local Element = ReactModule.createElement(ViewModule, CResultEntry4, Children)
		local Element1 = ReactModule.createElement(InputGroupContextModule.Provider, CResultEntry2, { GroupLabel = GroupLabel, Children = Element })
		CResultEntry3 = ReactModule.createElement(ViewModule, CResultEntry1, { InputGroupContext = Element1 })
		CResult[16] = Children1
		CResult[17] = CResultEntry1
		CResult[18] = CResultEntry2
		CResult[19] = GroupLabel
		CResult[20] = CResultEntry4
		CResult[21] = Element
		CResult[22] = Element1
		CResult[23] = CResultEntry3
	end
	return CResultEntry3
end))