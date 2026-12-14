local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local FlagsModule = require(Foundation.Utility.Flags)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.ControlState)
local RadiusModule = require(Foundation.Enums.Radius)
local _ = require(Foundation.Components.Types)
local InputSizeModule = require(Foundation.Enums.InputSize)
local BaseMenuContextModule = require(script.Parent.BaseMenuContext)
local BaseMenuScrollContainerModule = require(script.Parent.BaseMenuScrollContainer)
local UseSubmenuHoverModule = require(script.Parent.useSubmenuHover)
local DeclarativeBaseMenuContentModule = require(script.Parent.DeclarativeBaseMenuContent)
local config = { size = InputSizeModule.Medium }
local config1 = {
	[RadiusModule.Small] = "radius-small",
	[RadiusModule.Medium] = "radius-medium"
}
local list = {
	function(p1)
		return if p1 then Enum.AutomaticSize.XY else Enum.AutomaticSize.Y
	end,
	function(Entry)
		local Entry1 = Entry[2]
		
		return if Entry[1] then nil else UDim2.new(Entry1, UDim.new())
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), config (copy), WithDefaultsModule (copy), UseBindableModule (copy), UseScaledValueModule (copy), UseSubmenuHoverModule (copy), FlagsModule (copy), DeclarativeBaseMenuContentModule (copy), config1 (copy), BaseMenuContextModule (copy), WithCommonPropsModule (copy), BaseMenuScrollContainerModule (copy), list (copy), ViewModule (copy)
	local Callback = nil
	local WithDefaultsModuleResult1 = nil
	local Width = nil
	local UseScaledValueModuleResult = nil
	local UseScaledValueModuleResult1 = nil
	local UseStateResult = nil
	local UseStateResult2 = nil
	local UseSubmenuHoverModuleResult1 = nil
	local UseResult = nil
	local v1 = nil
	local UseMemoResult = nil
	local AutoSize = nil
	local CResult = ReactCompilerRuntimeModule.c(47)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	Callback = UseBindingResult2
	local Copy = table.clone(config)
	Copy.Visible = UseBindingResult
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Copy)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseBindableModuleResult = UseBindableModule(WithDefaultsModuleResult1.width)
	Width = UseBindableModuleResult
	local UseBindableModuleResult1 = UseBindableModule(WithDefaultsModuleResult1.maxHeight)
	UseScaledValueModuleResult = UseScaledValueModule(260)
	UseScaledValueModuleResult1 = UseScaledValueModule(320)
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseSubmenuHoverModuleResult = UseSubmenuHoverModule()
	UseSubmenuHoverModuleResult1 = UseSubmenuHoverModuleResult
	ReactModule.useEffect(function()
		-- upvalues: Callback (ref)
		task.delay(0, function()
			-- upvalues: Callback (upval)
			Callback(true)
		end)
	end, {})
	UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (ref)
		UseStateResult2(true)
	end, {})
	
	if FlagsModule.FoundationPopoverPluginSettleRenders then
		local v2 = #UseSubmenuHoverModuleResult1.openPath > 0
		v1 = v2
		local IsOpen = WithDefaultsModuleResult.isOpen
		local CResultEntry: () -> () = CResult[11]
		
		if CResult[8] ~= IsOpen or CResult[9] ~= UseSubmenuHoverModuleResult or CResult[10] ~= v2 then
			CResultEntry = function()
				-- upvalues: WithDefaultsModuleResult1 (ref), v1 (ref), UseSubmenuHoverModuleResult1 (ref)
				if WithDefaultsModuleResult1.isOpen == false and v1 then
					UseSubmenuHoverModuleResult1.reset()
				end
			end
			
			CResult[8] = IsOpen
			CResult[9] = UseSubmenuHoverModuleResult
			CResult[10] = v2
			CResult[11] = CResultEntry
		end
		local IsOpen1 = WithDefaultsModuleResult1.isOpen
		local Reset = UseSubmenuHoverModuleResult1.reset
		local IsOpen11 = WithDefaultsModuleResult.isOpen
		local Reset1 = UseSubmenuHoverModuleResult.reset
		local CResultEntry1 = CResult[15]
		
		if CResult[12] ~= IsOpen11 or CResult[13] ~= Reset1 or CResult[14] ~= v2 then
			CResultEntry1 = { IsOpen1, v1, Reset }
			CResult[12] = IsOpen11
			CResult[13] = Reset1
			CResult[14] = v2
			CResult[15] = CResultEntry1
		end
		ReactModule.useEffect(CResultEntry, CResultEntry1)
	end
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Width (ref), FlagsModule (upval), UseScaledValueModuleResult (ref)
		return Width:map(function(p2)
			-- upvalues: FlagsModule (upval), UseScaledValueModuleResult (upval)
			return if p2 then p2.Offset elseif FlagsModule.FoundationBaseMenuContentSizing then 0 else UseScaledValueModuleResult
		end)
	end, { Width, UseScaledValueModuleResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Width (ref), FlagsModule (upval), WithDefaultsModuleResult1 (ref), UseScaledValueModuleResult1 (ref)
		return Width:map(function(p2): boolean
			-- upvalues: FlagsModule (upval), WithDefaultsModuleResult1 (upval), UseScaledValueModuleResult1 (upval)
			return if FlagsModule.FoundationBaseMenuContentSizing then not p2 or WithDefaultsModuleResult1.couldGrow == true else not p2 or WithDefaultsModuleResult1.couldGrow == true and p2.Offset < UseScaledValueModuleResult1
		end)
	end, {
		Width,
		UseScaledValueModuleResult1,
		WithDefaultsModuleResult1.couldGrow
	})
	AutoSize = UseMemoResult1
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), AutoSize (ref), UseMemoResult (ref), FlagsModule (upval), UseScaledValueModuleResult1 (ref)
		return {
			MinSize = ReactModule.joinBindings({ AutoSize, UseMemoResult }):map(function(Entry)
				-- upvalues: FlagsModule (upval)
				local Entry1 = Entry[2]
				
				return if Entry[1] then if FlagsModule.FoundationBaseMenuContentSizing and Entry1 == 0 then nil else Vector2.new(Entry1, 0) else nil
			end),
			MaxSize = if FlagsModule.FoundationBaseMenuContentSizing then nil else AutoSize:map(function(p2)
				-- upvalues: UseScaledValueModuleResult1 (upval)
				return if p2 then Vector2.new(UseScaledValueModuleResult1, 1e999) else nil
			end)
		}
	end, { AutoSize, UseMemoResult, UseScaledValueModuleResult1 })
	local Children = WithDefaultsModuleResult1.children
	local Children1 = nil
	
	if not Children and WithDefaultsModuleResult1.items then
		local Items = WithDefaultsModuleResult1.items
		local Size = WithDefaultsModuleResult1.size
		local Items1 = WithDefaultsModuleResult.items
		local Size1 = WithDefaultsModuleResult.size
		local CResultEntry = CResult[18]
		
		if CResult[16] ~= Items1 or CResult[17] ~= Size1 then
			CResultEntry = ReactCompilerRuntimeModule.jsx(DeclarativeBaseMenuContentModule, { items = Items, size = Size })
			CResult[16] = Items1
			CResult[17] = Size1
			CResult[18] = CResultEntry
		end
		Children1 = CResultEntry
	else
		Children1 = Children
	end
	local Entry = if WithDefaultsModuleResult1.radius == nil then "" else config1[WithDefaultsModuleResult1.radius]
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), UseStateResult (ref), UseResult (ref), UseSubmenuHoverModuleResult1 (ref)
		return {
			depth = 1,
			onActivated = WithDefaultsModuleResult1.onActivated,
			onNestedLeafActivated = WithDefaultsModuleResult1.onNestedLeafActivated,
			size = WithDefaultsModuleResult1.size,
			hasLeading = UseStateResult,
			setHasLeading = UseResult,
			hoverOpenPath = UseSubmenuHoverModuleResult1.openPath,
			hoverOpenAtDepth = UseSubmenuHoverModuleResult1.openAtDepth,
			hoverCloseAtDepth = UseSubmenuHoverModuleResult1.closeAtDepth,
			hoverReset = UseSubmenuHoverModuleResult1.reset,
			maxHeight = WithDefaultsModuleResult1.maxHeight
		}
	end, {
		WithDefaultsModuleResult1.onActivated,
		WithDefaultsModuleResult1.onNestedLeafActivated,
		WithDefaultsModuleResult1.size, UseStateResult,
		UseSubmenuHoverModuleResult1.openPath,
		UseSubmenuHoverModuleResult1.openAtDepth,
		UseSubmenuHoverModuleResult1.closeAtDepth, UseSubmenuHoverModuleResult1.reset,
		WithDefaultsModuleResult1.maxHeight
	})
	local CResultEntry = CResult[21]
	
	if CResult[19] ~= UseMemoResult3 or CResult[20] ~= Children1 then
		CResultEntry = ReactCompilerRuntimeModule.jsx(BaseMenuContextModule.Provider, { value = UseMemoResult3 }, Children1)
		CResult[19] = UseMemoResult3
		CResult[20] = Children1
		CResult[21] = CResultEntry
	end
	if WithDefaultsModuleResult1.maxHeight then
		local CResultEntry2 = CResult[41]
		
		if CResult[37] ~= Ref or CResult[38] ~= WithDefaultsModuleResult or CResult[39] ~= UseMemoResult2 or CResult[40] ~= Entry then
			CResultEntry2 = WithCommonPropsModule(WithDefaultsModuleResult1, {
				ref = Ref,
				sizeConstraint = UseMemoResult2,
				scrollingFrameRef = WithDefaultsModuleResult1.scrollingFrameRef,
				tag = "stroke-standard stroke-default " .. tostring(Entry)
			})
			CResult[37] = Ref
			CResult[38] = WithDefaultsModuleResult
			CResult[39] = UseMemoResult2
			CResult[40] = Entry
			CResult[41] = CResultEntry2
		end
		local CResultEntry4 = CResult[47]
		
		if CResult[42] ~= UseBindableModuleResult or CResult[43] ~= UseBindableModuleResult1 or CResult[44] ~= UseMemoResult1 or CResult[45] ~= CResultEntry or CResult[46] ~= CResultEntry2 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(BaseMenuScrollContainerModule, {
				maxHeight = UseBindableModuleResult1,
				autoSize = AutoSize,
				width = Width,
				scrollViewProps = CResultEntry2
			}, CResultEntry)
			CResult[42] = UseBindableModuleResult
			CResult[43] = UseBindableModuleResult1
			CResult[44] = UseMemoResult1
			CResult[45] = CResultEntry
			CResult[46] = CResultEntry2
			CResult[47] = CResultEntry4
		end
		return CResultEntry4
	else
		local CResultEntry3 = CResult[28]
		
		if CResult[22] ~= Ref or CResult[23] ~= WithDefaultsModuleResult or CResult[24] ~= UseBindableModuleResult or CResult[25] ~= UseMemoResult1 or CResult[26] ~= UseMemoResult2 or CResult[27] ~= Entry then
			local Text = "col stroke-standard stroke-default " .. tostring(Entry)
			local CResultEntry5 = CResult[30]
			
			if CResult[29] ~= UseMemoResult1 then
				CResultEntry5 = AutoSize.map(AutoSize, list[1])
				CResult[29] = UseMemoResult1
				CResult[30] = CResultEntry5
			end
			local CResultEntry7 = CResult[33]
			
			if CResult[31] ~= UseBindableModuleResult or CResult[32] ~= UseMemoResult1 then
				local JoinBindingsResult = ReactModule.joinBindings({ AutoSize, Width })
				CResultEntry7 = JoinBindingsResult.map(JoinBindingsResult, list[2])
				CResult[31] = UseBindableModuleResult
				CResult[32] = UseMemoResult1
				CResult[33] = CResultEntry7
			end
			CResultEntry3 = WithCommonPropsModule(WithDefaultsModuleResult1, {
				tag = Text,
				AutomaticSize = CResultEntry5,
				Size = CResultEntry7,
				ref = Ref,
				sizeConstraint = UseMemoResult2
			})
			CResult[22] = Ref
			CResult[23] = WithDefaultsModuleResult
			CResult[24] = UseBindableModuleResult
			CResult[25] = UseMemoResult1
			CResult[26] = UseMemoResult2
			CResult[27] = Entry
			CResult[28] = CResultEntry3
		end
		local CResultEntry6 = CResult[36]
		
		if CResult[34] ~= CResultEntry or CResult[35] ~= CResultEntry3 then
			CResultEntry6 = ReactModule.createElement(ViewModule, CResultEntry3, CResultEntry)
			CResult[34] = CResultEntry
			CResult[35] = CResultEntry3
			CResult[36] = CResultEntry6
		end
		return CResultEntry6
	end
end))