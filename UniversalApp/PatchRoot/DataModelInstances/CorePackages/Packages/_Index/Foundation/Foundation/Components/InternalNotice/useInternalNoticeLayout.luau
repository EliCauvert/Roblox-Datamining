local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseAbsoluteSizeModule = require(Foundation.Utility.useAbsoluteSize)
local Width = require(Foundation.Utility.Responsive.BreakpointConfig).widths[require(Foundation.Enums.Breakpoint).XSmall]

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseAbsoluteSizeModule (copy), ReactModule (copy), Width (copy)
	local Callback = nil
	local Callback1 = nil
	local CResult = ReactCompilerRuntimeModule.c(11)
	local UseAbsoluteSizeModuleResult, UseAbsoluteSizeModuleResult2 = UseAbsoluteSizeModule(p1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	Callback = UseStateResult2
	local CResultEntry: (any) -> () = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = function(Frame)
			-- upvalues: Callback (ref)
			Callback(Frame.AbsoluteSize.X)
		end
		
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	Callback1 = UseStateResult2_1
	local CResultEntry1: (any) -> () = CResult[4]
	
	if CResult[3] ~= true then
		CResultEntry1 = function(Frame)
			-- upvalues: Callback1 (ref)
			Callback1(Frame.AbsoluteSize.X)
		end
		
		CResult[3] = true
		CResult[4] = CResultEntry1
	end
	local IsXBelow: boolean = UseAbsoluteSizeModuleResult.X > 0 and UseAbsoluteSizeModuleResult.X <= Width
	local ScaledX = UseAbsoluteSizeModuleResult.X * 0.30000000000000004
	local IsXBelow1: boolean = IsXBelow or ScaledX > 0 and ScaledX < UseStateResult
	local CResultEntry2 = if IsXBelow1 then nil else CResultEntry
	local StackedLinkConstraint = nil
	
	if IsXBelow1 and UseStateResult1 > 0 then
		local _Vector2 = Vector2.new(UseStateResult1, 1e999)
		local CResultEntry3 = CResult[6]
		
		if CResult[5] ~= _Vector2 then
			CResultEntry3 = { MaxSize = _Vector2 }
			CResult[5] = _Vector2
			CResult[6] = CResultEntry3
		end
		StackedLinkConstraint = CResultEntry3
	else
		StackedLinkConstraint = nil
	end
	local CResultEntry4 = CResult[11]
	
	if CResult[7] ~= UseAbsoluteSizeModuleResult2 or CResult[8] ~= IsXBelow1 or CResult[9] ~= CResultEntry2 or CResult[10] ~= StackedLinkConstraint then
		CResultEntry4 = {
			isStacked = IsXBelow1,
			onNoticeAbsoluteSizeChanged = UseAbsoluteSizeModuleResult2,
			onStackedColumnAbsoluteSizeChanged = CResultEntry1,
			measureInlineLink = CResultEntry2,
			stackedLinkConstraint = StackedLinkConstraint
		}
		CResult[7] = UseAbsoluteSizeModuleResult2
		CResult[8] = IsXBelow1
		CResult[9] = CResultEntry2
		CResult[10] = StackedLinkConstraint
		CResult[11] = CResultEntry4
	end
	return CResultEntry4
end