local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InternalInputGroupModule = require(Foundation.Components.InternalInputGroup)
local RadioGroupContextModule = require(script.Parent.RadioGroupContext)
local config = {
	Selectable = true,
	testId = "--foundation-radio-group",
	size = require(Foundation.Enums.InputSize).Medium,
	placement = require(Foundation.Enums.InputPlacement).Start
}

local function RadioGroup(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), WithCommonPropsModule (copy), RadioGroupContextModule (copy), InternalInputGroupModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseResult = nil
	local CResult = ReactCompilerRuntimeModule.c(10)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseStateResult, UseStateResult2 = ReactModule.useState(WithDefaultsModuleResult1.value)
	ReactModule.useEffect(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), UseStateResult2 (ref)
		if WithDefaultsModuleResult1.value ~= nil then
			UseStateResult2(WithDefaultsModuleResult1.value)
		end
	end, { WithDefaultsModuleResult1.value })
	UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (ref), WithDefaultsModuleResult1 (ref)
		UseStateResult2(p2)
		WithDefaultsModuleResult1.onValueChanged(p2)
	end, {
		UseStateResult2,
		WithDefaultsModuleResult1.onValueChanged
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (ref), UseResult (ref), WithDefaultsModuleResult1 (ref)
		return {
			value = UseStateResult,
			onValueChanged = UseResult,
			Selectable = WithDefaultsModuleResult1.Selectable,
			testId = WithDefaultsModuleResult1.testId
		}
	end, {
		UseStateResult,
		UseResult,
		WithDefaultsModuleResult1.Selectable,
		WithDefaultsModuleResult1.testId
	})
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, {
			size = WithDefaultsModuleResult1.size,
			placement = WithDefaultsModuleResult1.placement,
			legend = WithDefaultsModuleResult1.legend,
			ref = Ref
		})
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = CResultEntry
	end
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= UseMemoResult then
		CResultEntry1 = { value = UseMemoResult }
		CResult[4] = UseMemoResult
		CResult[5] = CResultEntry1
	end
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local _ = CResult[9]
	local CResultEntry2 = CResult[10]
	
	if CResult[6] ~= Children1 or CResult[7] ~= CResultEntry or CResult[8] ~= CResultEntry1 then
		local Element = ReactModule.createElement(RadioGroupContextModule.Provider, CResultEntry1, Children)
		CResultEntry2 = ReactModule.createElement(InternalInputGroupModule, CResultEntry, { RadioGroupContext = Element })
		CResult[6] = Children1
		CResult[7] = CResultEntry
		CResult[8] = CResultEntry1
		CResult[9] = Element
		CResult[10] = CResultEntry2
	end
	return CResultEntry2
end

ReactCompilerRuntimeModule.am(RadioGroup, true)

return ReactModule.memo(ReactModule.forwardRef(RadioGroup))