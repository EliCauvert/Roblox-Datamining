local AppSplitView = script:FindFirstAncestor("AppSplitView")
local Parent = AppSplitView.Parent
local ReactModule = require(Parent.React)
local FFlagSplitPaneKeepRootStackMounted = require(Parent.SharedFlags).FFlagSplitPaneKeepRootStackMounted
local FFlagSplitPaneFixCollapseJank = require(Parent.SharedFlags).FFlagSplitPaneFixCollapseJank
local EnumsModule = require(AppSplitView.Common.Enums)

local function toSupportSize(XOffset): UDim2
	return UDim2.new(0, XOffset, 1, 0)
end

return function(Current)
	-- upvalues: EnumsModule (copy), ReactModule (copy), FFlagSplitPaneFixCollapseJank (copy), FFlagSplitPaneKeepRootStackMounted (copy), toSupportSize (copy)
	local NavWidth = Current.navWidth
	local SupportWidth = Current.supportWidth
	local IsSplitRightMatch = (Current.variant or EnumsModule.SplitVariant.SplitRight) == EnumsModule.SplitVariant.SplitRight
	local UseStateResult, UseStateResult2 = ReactModule.useState(Current.hasWidthOverride == true)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(SupportWidth)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(SupportWidth)
	local UseRefResult = ReactModule.useRef(SupportWidth)
	local UseRefResult1 = if FFlagSplitPaneFixCollapseJank then ReactModule.useRef(nil) else nil
	local UseRefResult2 = ReactModule.useRef(Current)
	UseRefResult2.current = Current
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UseStateResult2 (copy)
		if Current.hasWidthOverride then
			UseStateResult2(true)
		end
	end, { Current.hasWidthOverride })
	local Width = nil
	
	if FFlagSplitPaneFixCollapseJank then
		local Current1 = UseRefResult1.current
		local ReopenSupportWidth = Current.reopenSupportWidth or SupportWidth
		Width = if Current1 == nil or Current1.targetWidth ~= ReopenSupportWidth then ReopenSupportWidth else Current1.width
	end
	if FFlagSplitPaneKeepRootStackMounted then
		ReactModule.useLayoutEffect(function()
			-- upvalues: SupportWidth (copy), UseRefResult (copy), Width (ref), UseBindingResult2_1 (copy), UseBindingResult2 (copy)
			if SupportWidth > 0 and UseRefResult.current == 0 then
				local Width1 = Width or SupportWidth
				UseRefResult.current = Width1
				UseBindingResult2_1(Width1)
				UseBindingResult2(SupportWidth)
			end
		end, { SupportWidth })
	end
	if FFlagSplitPaneFixCollapseJank then
		local Width1 = Width or SupportWidth
		local SupportPaneMode = Current.supportPaneMode or EnumsModule.SupportPaneMode.Normal
		ReactModule.useLayoutEffect(function()
			-- upvalues: SupportPaneMode (copy), EnumsModule (upval), UseRefResult (copy), UseBindingResult2_1 (copy), Width1 (copy)
			if SupportPaneMode == EnumsModule.SupportPaneMode.Collapsed then
				UseRefResult.current = 0
				UseBindingResult2_1(0)
				
				return
			end
			if SupportPaneMode == EnumsModule.SupportPaneMode.Normal and Width1 > 0 and UseRefResult.current == 0 then
				UseRefResult.current = Width1
				UseBindingResult2_1(Width1)
			end
		end, { SupportPaneMode, SupportWidth, Width1 })
	end
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2 (copy), SupportWidth (copy), UseRefResult (copy), UseBindingResult2_1 (copy)
		UseBindingResult2(SupportWidth)
		
		if SupportWidth == 0 then
			UseRefResult.current = 0
			UseBindingResult2_1(0)
		end
	end, { SupportWidth })
	local UseResult = ReactModule.useCallback(function(p1): UDim2
		-- upvalues: NavWidth (copy)
		return UDim2.new(0, NavWidth + p1, 0, 0)
	end, { NavWidth })
	local UseResult1 = ReactModule.useCallback(function(p1): UDim2
		-- upvalues: NavWidth (copy)
		return UDim2.new(1, -(NavWidth + p1), 1, 0)
	end, { NavWidth })
	local UseResult2 = ReactModule.useCallback(function(p1): UDim2
		-- upvalues: IsSplitRightMatch (copy), NavWidth (copy)
		local NavWidthDelta: number = if IsSplitRightMatch then -p1 - 12 else NavWidth + p1 - 12
		
		return if IsSplitRightMatch then UDim2.new(1, NavWidthDelta, 0, 0) else UDim2.new(0, NavWidthDelta, 0, 0)
	end, { NavWidth, IsSplitRightMatch })
	local UseResult3 = ReactModule.useCallback(function(p1): UDim2
		return UDim2.new(1, -p1, 0, 0)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), toSupportSize (upval)
		return UseBindingResult:map(toSupportSize)
	end, {})
	
	return {
		resizerHitWidth = 24,
		contentPosition = ReactModule.useMemo(function()
			-- upvalues: IsSplitRightMatch (copy), NavWidth (copy), UseBindingResult1 (copy), UseResult (copy)
			return if IsSplitRightMatch then UDim2.new(0, NavWidth, 0, 0) else UseBindingResult1:map(UseResult)
		end, { IsSplitRightMatch, NavWidth, UseResult }),
		contentSize = ReactModule.useMemo(function()
			-- upvalues: UseBindingResult1 (copy), UseResult1 (copy)
			return UseBindingResult1:map(UseResult1)
		end, { UseResult1 }),
		supportPosition = ReactModule.useMemo(function()
			-- upvalues: IsSplitRightMatch (copy), UseBindingResult1 (copy), UseResult3 (copy), NavWidth (copy)
			return if IsSplitRightMatch then UseBindingResult1:map(UseResult3) else UDim2.new(0, NavWidth, 0, 0)
		end, { IsSplitRightMatch, NavWidth, UseResult3 }),
		supportSize = if UseStateResult then UseMemoResult else nil,
		openSupportWidth = Width,
		resizerPosition = ReactModule.useMemo(function()
			-- upvalues: UseBindingResult1 (copy), UseResult2 (copy)
			return UseBindingResult1:map(UseResult2)
		end, { UseResult2 }),
		onSupportAbsoluteSizeChanged = ReactModule.useCallback(function(Frame)
			-- upvalues: FFlagSplitPaneKeepRootStackMounted (upval), UseRefResult2 (copy), UseRefResult (copy), UseBindingResult2_1 (copy), FFlagSplitPaneFixCollapseJank (upval), UseRefResult1 (copy)
			if FFlagSplitPaneKeepRootStackMounted and UseRefResult2.current.supportWidth == 0 then return end
			local X: number = Frame.AbsoluteSize.X
			UseRefResult.current = X
			UseBindingResult2_1(X)
			
			if FFlagSplitPaneFixCollapseJank and X > 0 then
				local Current = UseRefResult2.current
				UseRefResult1.current = {
					width = X,
					targetWidth = Current.reopenSupportWidth or Current.supportWidth
				}
			end
		end, {}),
		onResizerDrag = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2 (copy), UseRefResult2 (copy), EnumsModule (upval), UseBindingResult2 (copy), UseRefResult (copy)
			UseStateResult2(true)
			local IsSplitRightMatch = (UseRefResult2.current.variant or EnumsModule.SplitVariant.SplitRight) == EnumsModule.SplitVariant.SplitRight
			UseBindingResult2(UseRefResult.current + (if IsSplitRightMatch then -1 else 1) * p1.X)
		end, {}),
		onResizerDragEnd = ReactModule.useCallback(function()
			-- upvalues: UseRefResult2 (copy), UseRefResult (copy)
			local Current = UseRefResult2.current
			
			if Current.onSupportPaneWidthChanged then
				Current.onSupportPaneWidthChanged(UseRefResult.current)
			end
		end, {})
	}
end