local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.DialogSize)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local GetResponsiveSizeModule = require(script.Parent.getResponsiveSize)
local UseDialogModule = require(script.Parent.useDialog)

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UseOverlayModule (copy), UseDialogModule (copy), ReactModule (copy), GetResponsiveSizeModule (copy)
	local UseTokensModuleResult = nil
	local Frame = nil
	local UseDialogModuleResult = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(7)
	UseTokensModuleResult = UseTokensModule()
	local UseOverlayModuleResult = UseOverlayModule()
	Frame = UseOverlayModuleResult
	UseDialogModuleResult = UseDialogModule()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Frame (ref), UseDialogModuleResult (ref), GetResponsiveSizeModule (upval), p1 (copy), UseTokensModuleResult (ref)
		if Frame then
			UseDialogModuleResult.setResponsiveSize(GetResponsiveSizeModule(Frame.AbsoluteSize.X, p1, UseTokensModuleResult))
			
			return
		end
	end, {
		Frame,
		p1,
		UseTokensModuleResult,
		UseDialogModuleResult.size
	})
	Callback = UseResult
	local CResultEntry: () -> any = CResult[3]
	
	if CResult[1] ~= UseOverlayModuleResult or CResult[2] ~= UseResult then
		CResultEntry = function()
			-- upvalues: Frame (ref), Callback (ref)
			if not Frame then return end
			Callback()
			local Connection = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(Callback)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		end
		
		CResult[1] = UseOverlayModuleResult
		CResult[2] = UseResult
		CResult[3] = CResultEntry
	end
	local CResultEntry1 = CResult[7]
	
	if CResult[4] ~= p1 or CResult[5] ~= UseOverlayModuleResult or CResult[6] ~= UseResult then
		CResultEntry1 = { Frame, p1, Callback }
		CResult[4] = p1
		CResult[5] = UseOverlayModuleResult
		CResult[6] = UseResult
		CResult[7] = CResultEntry1
	end
	ReactModule.useLayoutEffect(CResultEntry, CResultEntry1)
end