local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.InputSize)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ListContextModule = require(script.Parent.ListContext)
local config = {
	testId = "--foundation-list",
	hasDivider = { hasDivider = true, isInset = true },
	isContained = { isContained = false, hasMargin = true }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), WithCommonPropsModule (copy), ListContextModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Largest = nil
	local IsContained1 = nil
	local IsNotTable = nil
	local HasDivider1 = nil
	local CResult = ReactCompilerRuntimeModule.c(13)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local HasDivider = if type(WithDefaultsModuleResult1.hasDivider) == "boolean" then WithDefaultsModuleResult1.hasDivider else WithDefaultsModuleResult1.hasDivider.hasDivider
	Largest = 0
	
	if HasDivider then
		ReactModule.Children.forEach(WithDefaultsModuleResult1.children, function(p2)
			-- upvalues: Largest (ref)
			if p2 and p2.props and p2.props.LayoutOrder then
				Largest = math.max(Largest, p2.props.LayoutOrder)
			end
		end)
	end
	local IsContained = if type(WithDefaultsModuleResult1.isContained) == "boolean" then WithDefaultsModuleResult1.isContained else WithDefaultsModuleResult1.isContained.isContained
	IsContained1 = IsContained
	IsNotTable = if IsContained1 then true else type(WithDefaultsModuleResult1.isContained) ~= "table" or WithDefaultsModuleResult1.isContained.hasMargin
	HasDivider1 = if type(WithDefaultsModuleResult1.hasDivider) == "boolean" then WithDefaultsModuleResult1.hasDivider else WithDefaultsModuleResult1.hasDivider.isInset
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), IsContained1 (ref), HasDivider1 (ref), IsNotTable (ref), Largest (ref)
		return {
			hasDivider = WithDefaultsModuleResult1.hasDivider,
			isContained = IsContained1,
			isInset = HasDivider1,
			hasMargin = IsNotTable,
			lastLayoutOrder = Largest,
			size = WithDefaultsModuleResult1.size,
			testId = WithDefaultsModuleResult1.testId
		}
	end, {
		HasDivider,
		IsContained1,
		HasDivider1,
		IsNotTable,
		Largest,
		[6] = WithDefaultsModuleResult1.size,
		[7] = WithDefaultsModuleResult1.testId
	})
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= IsContained then
		local CResultEntry1 = CResult[6]
		
		if CResult[5] ~= IsContained then
			CResultEntry1 = {
				["col size-full-0 auto-y"] = true,
				["stroke-default radius-large"] = IsContained1
			}
			CResult[5] = IsContained
			CResult[6] = CResultEntry1
		end
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = CResultEntry1, ref = Ref })
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = IsContained
		CResult[4] = CResultEntry
	end
	local CResultEntry2 = CResult[8]
	
	if CResult[7] ~= UseMemoResult then
		CResultEntry2 = { value = UseMemoResult }
		CResult[7] = UseMemoResult
		CResult[8] = CResultEntry2
	end
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local _ = CResult[12]
	local CResultEntry3 = CResult[13]
	
	if CResult[9] ~= Children1 or CResult[10] ~= CResultEntry or CResult[11] ~= CResultEntry2 then
		local Element = ReactModule.createElement(ListContextModule.Provider, CResultEntry2, Children)
		CResultEntry3 = ReactModule.createElement(ViewModule, CResultEntry, { ListContext = Element })
		CResult[9] = Children1
		CResult[10] = CResultEntry
		CResult[11] = CResultEntry2
		CResult[12] = Element
		CResult[13] = CResultEntry3
	end
	return CResultEntry3
end))