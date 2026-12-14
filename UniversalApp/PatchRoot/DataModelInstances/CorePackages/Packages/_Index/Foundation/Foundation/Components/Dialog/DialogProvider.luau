local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.DialogSize)
local GetResponsiveSizeModule = require(script.Parent.getResponsiveSize)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local DialogContextModule = require(script.Parent.DialogContext)

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseOverlayModule (copy), UseTokensModule (copy), GetResponsiveSizeModule (copy), ReactModule (copy), DialogContextModule (copy)
	local Frame = nil
	local UseTokensModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(14)
	local UseOverlayModuleResult = UseOverlayModule()
	Frame = UseOverlayModuleResult
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local CResultEntry: () -> any = CResult[5]
	
	if CResult[1] ~= p1.responsiveSize or CResult[2] ~= p1.size or CResult[3] ~= UseOverlayModuleResult or CResult[4] ~= UseTokensModuleResult then
		CResultEntry = function()
			-- upvalues: Frame (ref), GetResponsiveSizeModule (upval), p1 (copy), UseTokensModuleResult1 (ref)
			return if Frame then GetResponsiveSizeModule(Frame.AbsoluteSize.X, p1.size, UseTokensModuleResult1) else p1.responsiveSize or p1.size
		end
		
		local Size = p1.size
		CResult[1] = p1.responsiveSize
		CResult[2] = Size
		CResult[3] = UseOverlayModuleResult
		CResult[4] = UseTokensModuleResult
		CResult[5] = CResultEntry
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(CResultEntry)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(p1.hasHeroMedia)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local CResultEntry1 = CResult[11]
	
	if CResult[6] ~= p1.size or CResult[7] ~= p1.testId or CResult[8] ~= UseStateResult or CResult[9] ~= UseStateResult1 or CResult[10] ~= UseStateResult3 then
		CResultEntry1 = {
			size = p1.size,
			responsiveSize = UseStateResult,
			setResponsiveSize = UseStateResult2,
			hasHeroMedia = UseStateResult1,
			setHasHeroMedia = UseStateResult2_1,
			testId = p1.testId,
			closeAffordanceRef = UseRefResult,
			contentStartRef = UseStateResult3,
			setContentStartRef = UseStateResult2_2
		}
		local TestId = p1.testId
		CResult[6] = p1.size
		CResult[7] = TestId
		CResult[8] = UseStateResult
		CResult[9] = UseStateResult1
		CResult[10] = UseStateResult3
		CResult[11] = CResultEntry1
	end
	local Children = p1.children
	local CResultEntry11 = CResult[14]
	
	if CResult[12] ~= p1.children or CResult[13] ~= CResultEntry1 then
		CResultEntry11 = ReactCompilerRuntimeModule.jsx(DialogContextModule.Provider, { value = CResultEntry1 }, Children)
		CResult[12] = p1.children
		CResult[13] = CResultEntry1
		CResult[14] = CResultEntry11
	end
	return CResultEntry11
end