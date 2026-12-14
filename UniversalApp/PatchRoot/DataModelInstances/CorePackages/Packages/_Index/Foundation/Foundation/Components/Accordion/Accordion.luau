local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local AccordionContextModule = require(script.Parent.AccordionContext)
local _ = require(script.Parent.useAccordion)
local config = {
	isContained = false,
	testId = "--foundation-accordion",
	chevronPosition = require(Foundation.Enums.InputPlacement).End,
	size = require(Foundation.Enums.InputSize).Medium,
	width = UDim.new(1, 0)
}

local function Accordion(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), WithCommonPropsModule (copy), ViewModule (copy), ReactModule (copy), AccordionContextModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(24)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local ChevronPosition = WithDefaultsModuleResult.chevronPosition
	local IsContained = WithDefaultsModuleResult.isContained
	local OnActivated = WithDefaultsModuleResult.onActivated
	local Size = WithDefaultsModuleResult.size
	local TestId = WithDefaultsModuleResult.testId
	local CResultEntry = CResult[13]
	
	if CResult[8] ~= ChevronPosition or CResult[9] ~= IsContained or CResult[10] ~= OnActivated or CResult[11] ~= Size or CResult[12] ~= TestId then
		CResultEntry = {
			onAccordionItemActivated = WithDefaultsModuleResult.onActivated,
			itemSize = WithDefaultsModuleResult.size,
			isContained = WithDefaultsModuleResult.isContained,
			chevronPosition = WithDefaultsModuleResult.chevronPosition,
			testId = WithDefaultsModuleResult.testId
		}
		CResult[8] = ChevronPosition
		CResult[9] = IsContained
		CResult[10] = OnActivated
		CResult[11] = Size
		CResult[12] = TestId
		CResult[13] = CResultEntry
	end
	local CResultEntry1 = CResult[16]
	
	if CResult[14] ~= Ref or CResult[15] ~= WithDefaultsModuleResult then
		CResultEntry1 = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = "col flex-y-evenly auto-y",
			Size = UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)),
			ref = Ref
		})
		CResult[14] = Ref
		CResult[15] = WithDefaultsModuleResult
		CResult[16] = CResultEntry1
	end
	local CResultEntry2 = CResult[18]
	
	if CResult[17] ~= CResultEntry then
		CResultEntry2 = { value = CResultEntry }
		CResult[17] = CResultEntry
		CResult[18] = CResultEntry2
	end
	local Children = WithDefaultsModuleResult.children
	local Children1 = WithDefaultsModuleResult.children
	local _ = CResult[23]
	local CResultEntry3 = CResult[24]
	
	if CResult[19] ~= Children1 or CResult[20] ~= ViewModule or CResult[21] ~= CResultEntry1 or CResult[22] ~= CResultEntry2 then
		local Element = ReactModule.createElement(AccordionContextModule.Provider, CResultEntry2, Children)
		CResultEntry3 = ReactModule.createElement(ViewModule, CResultEntry1, { AccordionContext = Element })
		CResult[19] = Children1
		CResult[20] = ViewModule
		CResult[21] = CResultEntry1
		CResult[22] = CResultEntry2
		CResult[23] = Element
		CResult[24] = CResultEntry3
	end
	return CResultEntry3
end

ReactCompilerRuntimeModule.am(Accordion, true)

return ReactModule.memo(ReactModule.forwardRef(Accordion))