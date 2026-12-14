local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local BottomSheetModule = require(script.Parent.BottomSheet)
local CenterSheetModule = require(script.Parent.CenterSheet)
local SideSheetModule = require(script.Parent.SideSheet)
local UseScreenModule = require(Foundation.Providers.Overlay.useScreen)
local GuiService = require(Foundation.Utility.Wrappers).Services.GuiService
local _ = require(Foundation.Enums.DialogSize)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(script.Parent.Types)
local config = { testId = "--foundation-sheet" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), UseScreenModule (copy), GuiService (copy), ReactUtilsModule (copy), BottomSheetModule (copy), CenterSheetModule (copy), SideSheetModule (copy)
	local Tbl = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseRefResult = nil
	local UseScreenModuleResult = nil
	local Callback = nil
	local Callback1 = nil
	local CResult = ReactCompilerRuntimeModule.c(12)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Tbl = WithDefaultsModuleResult
	UseStateResult, UseStateResult2 = ReactModule.useState(Tbl.isOpen == nil or Tbl.isOpen)
	UseRefResult = ReactModule.useRef(nil)
	UseScreenModuleResult = UseScreenModule()
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(not UseScreenModuleResult or UseScreenModuleResult.AbsoluteSize.Y < UseScreenModuleResult.AbsoluteSize.X)
	Callback = UseStateResult2_1
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(GuiService.ViewportDisplaySize)
	Callback1 = UseStateResult2_2
	ReactModule.useImperativeHandle(Tbl.sheetRef, function()
		-- upvalues: UseRefResult (ref)
		return UseRefResult.current
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: Tbl (ref), UseRefResult (ref), UseStateResult2 (ref)
		if Tbl.isOpen == false and UseRefResult.current then
			UseRefResult.current.close()
			
			return
		end
		if Tbl.isOpen then
			UseStateResult2(true)
		end
	end, { Tbl.isOpen })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (ref), Tbl (ref), UseStateResult2 (ref)
		if not UseStateResult and Tbl.isOpen then
			UseStateResult2(true)
		end
	end, { UseStateResult })
	ReactUtilsModule.useEventConnection(GuiService.GetPropertyChangedSignal(GuiService, "ViewportDisplaySize"), function()
		-- upvalues: Callback1 (ref), GuiService (upval)
		Callback1(GuiService.ViewportDisplaySize)
	end, {})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseScreenModuleResult (ref), Callback (ref)
		local Connection = nil
		
		if UseScreenModuleResult then
			Callback(UseScreenModuleResult.AbsoluteSize.Y < UseScreenModuleResult.AbsoluteSize.X)
			Connection = UseScreenModuleResult:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Callback (upval), UseScreenModuleResult (upval)
				Callback(UseScreenModuleResult.AbsoluteSize.Y < UseScreenModuleResult.AbsoluteSize.X)
			end)
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { UseScreenModuleResult })
	
	if not UseStateResult then
		return nil
	end
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= UseStateResult3 then
		CResultEntry = table.clone(Tbl)
		CResultEntry.isOpen = nil
		CResultEntry.ref = Ref
		CResultEntry.sheetRef = UseRefResult
		CResultEntry.displaySize = UseStateResult3
		local OnClose = WithDefaultsModuleResult.onClose
		local CResultEntry1: () -> () = CResult[6]
		
		if CResult[5] ~= OnClose then
			CResultEntry1 = function()
				-- upvalues: Tbl (ref), UseStateResult2 (ref)
				if Tbl.onClose then
					Tbl.onClose()
				end
				UseStateResult2(false)
			end
			
			CResult[5] = OnClose
			CResult[6] = CResultEntry1
		end
		CResultEntry.onClose = CResultEntry1
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = UseStateResult3
		CResult[4] = CResultEntry
	end
	if UseStateResult3 == Enum.DisplaySize.Small and not UseStateResult1 then
		local CResultEntry2 = CResult[12]
		
		if CResult[11] ~= CResultEntry then
			CResultEntry2 = ReactModule.createElement(BottomSheetModule, CResultEntry)
			CResult[11] = CResultEntry
			CResult[12] = CResultEntry2
		end
		return CResultEntry2
	elseif Tbl.preferCenterSheet then
		local CResultEntry3 = CResult[10]
		
		if CResult[9] ~= CResultEntry then
			CResultEntry3 = ReactModule.createElement(CenterSheetModule, CResultEntry)
			CResult[9] = CResultEntry
			CResult[10] = CResultEntry3
		end
		return CResultEntry3
	else
		local Element = CResult[8]
		
		if CResult[7] ~= CResultEntry then
			Element = ReactModule.createElement(SideSheetModule, CResultEntry)
			CResult[7] = CResultEntry
			CResult[8] = Element
		end
		return Element
	end
end))