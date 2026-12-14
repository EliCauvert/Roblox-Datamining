local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local StatusIndicatorModule = require(Foundation.Components.StatusIndicator)
local _ = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariantModule = require(Foundation.Enums.StatusIndicatorVariant)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function MorphingRowIndicator(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), MorphingRowIndicator (copy), UseTokensModule (copy), StatusIndicatorModule (copy), StatusIndicatorVariantModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(12, MorphingRowIndicator)
	local UseTokensModuleResult = UseTokensModule()
	local Value = p1.indicator and p1.indicator.value
	local Badge = nil
	
	if Value == nil then
		local v1 = nil
		if p1.indicator == nil then
			v1 = nil
		else
			local CgResultEntry = CgResult[3]
			
			if CgResult[1] ~= p1.mask or CgResult[2] ~= p1.testId then
				CgResultEntry = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
					variant = StatusIndicatorVariantModule.Emphasis,
					mask = p1.mask,
					testId = p1.testId
				})
				local TestId = p1.testId
				CgResult[1] = p1.mask
				CgResult[2] = TestId
				CgResult[3] = CgResultEntry
			end
			v1 = CgResultEntry
		end
		Badge = v1
	else
		local CgResultEntry = CgResult[8]
		
		if CgResult[4] ~= p1.mask or CgResult[5] ~= p1.size or CgResult[6] ~= p1.testId or CgResult[7] ~= Value then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(StatusIndicatorModule, {
				max = 99,
				value = Value,
				variant = StatusIndicatorVariantModule.Emphasis,
				size = p1.size,
				mask = p1.mask,
				testId = p1.testId
			})
			local Size = p1.size
			local TestId = p1.testId
			CgResult[4] = p1.mask
			CgResult[5] = Size
			CgResult[6] = TestId
			CgResult[7] = Value
			CgResult[8] = CgResultEntry
		end
		Badge = CgResultEntry
	end
	if Badge == nil then
		return nil
	end
	local Thicker = if p1.mask == nil then nil else UseTokensModuleResult.Stroke.Thicker
	local CgResultEntry = CgResult[12]
	
	if CgResult[9] ~= p1.transparency or CgResult[10] ~= Badge or CgResult[11] ~= Thicker then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "auto-xy",
			GroupTransparency = p1.transparency,
			padding = Thicker
		}, { Badge = Badge })
		CgResult[9] = p1.transparency
		CgResult[10] = Badge
		CgResult[11] = Thicker
		CgResult[12] = CgResultEntry
	end
	return CgResultEntry
end

return MorphingRowIndicator