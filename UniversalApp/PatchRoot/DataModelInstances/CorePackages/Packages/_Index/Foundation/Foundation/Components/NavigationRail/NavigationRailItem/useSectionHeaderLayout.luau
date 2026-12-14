local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1, p2, p3, p4, p5)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(14)
	local UseTokensModuleResult = UseTokensModule()
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p2 then
		CResultEntry = if p2 == nil then nil else p2:map(function(p6: number): number
			return 1 - p6
		end)
		CResult[1] = p2
		CResult[2] = CResultEntry
	end
	local CResultEntry1 = CResult[9]
	
	if CResult[3] ~= p1 or CResult[4] ~= p2 or CResult[5] ~= p3 or CResult[6] ~= p4 or CResult[7] ~= p5 or CResult[8] ~= UseTokensModuleResult then
		if p1 and p2 ~= nil and p3 ~= nil then
			local Size1000 = UseTokensModuleResult.Size.Size_1000
			CResultEntry1 = p2:map(function(p6: number): UDim2
				-- upvalues: Size1000 (copy), p4 (copy), p5 (copy)
				local YOffset = Size1000 * (1 - p6)
				
				return if p4 and p5 ~= nil then UDim2.fromOffset(p5, YOffset) else UDim2.new(1, 0, 0, YOffset)
			end)
		else
			CResultEntry1 = nil
		end
		CResult[3] = p1
		CResult[4] = p2
		CResult[5] = p3
		CResult[6] = p4
		CResult[7] = p5
		CResult[8] = UseTokensModuleResult
		CResult[9] = CResultEntry1
	end
	local CResultEntry2 = CResult[14]
	
	if CResult[10] ~= p1 or CResult[11] ~= p2 or CResult[12] ~= p3 or CResult[13] ~= UseTokensModuleResult then
		if p1 and p2 ~= nil and p3 ~= nil then
			local NewSize = UseTokensModuleResult.Size.Size_200 * 2 + UseTokensModuleResult.Stroke.Standard
			CResultEntry2 = p2:map(function(p6): UDim2
				-- upvalues: NewSize (copy)
				return UDim2.new(1, 0, 0, NewSize * p6)
			end)
		else
			CResultEntry2 = nil
		end
		CResult[10] = p1
		CResult[11] = p2
		CResult[12] = p3
		CResult[13] = UseTokensModuleResult
		CResult[14] = CResultEntry2
	end
	return CResultEntry, CResultEntry1, CResultEntry2, if p1 then UseTokensModuleResult.Size.Size_1000 else nil
end