local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ScrollViewModule = require(Foundation.Components.ScrollView)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)

local function computeAutomaticSize(p1)
	return if p1.autoSize then if p1.isOverMaxHeight then Enum.AutomaticSize.X else Enum.AutomaticSize.XY elseif p1.isOverMaxHeight then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
end

local function computeSize(p1): UDim2
	local _UDim: UDim = if p1.isOverMaxHeight and p1.maxHeight then UDim.new(0, p1.maxHeight) else UDim.new()
	
	return if p1.autoSize then UDim2.new(UDim.new(), _UDim) else UDim2.new(p1.width or UDim.new(), _UDim)
end

local function BaseMenuScrollContainer(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), computeAutomaticSize (copy), computeSize (copy), WithCommonPropsModule (copy), ViewModule (copy), ScrollViewModule (copy)
	local MaxHeight = nil
	local UseBindingResult2 = nil
	local UseBindingResult2_1 = nil
	local CResult = ReactCompilerRuntimeModule.c(22)
	local UseBindingResult, _ = ReactModule.useBinding(true)
	local UseBindingResult1, _ = ReactModule.useBinding(nil)
	local AutoSize = p1.autoSize or UseBindingResult
	local Width = p1.width or UseBindingResult1
	MaxHeight = p1.maxHeight
	UseBindingResult2, UseBindingResult2_1 = ReactModule.useBinding(UDim2.fromScale(0, 1))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseBindingResult2 (ref), MaxHeight (ref)
		return ReactModule.joinBindings({ canvasSize = UseBindingResult2, maxHeight = MaxHeight }):map(function(p2): boolean
			return p2.maxHeight ~= nil and p2.maxHeight < p2.canvasSize.Y.Offset
		end)
	end, { MaxHeight })
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseBindingResult2_1 (ref)
		return UseBindingResult2_1(UDim2.fromOffset(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y))
	end, { UseBindingResult2_1 })
	local IsNotCResultEntryMatch = CResult[1] ~= AutoSize
	local CResultEntry = CResult[3]
	
	if IsNotCResultEntryMatch or CResult[2] ~= UseMemoResult then
		local JoinBindingsResult = ReactModule.joinBindings({ autoSize = AutoSize, isOverMaxHeight = UseMemoResult })
		CResultEntry = JoinBindingsResult.map(JoinBindingsResult, computeAutomaticSize)
		CResult[2] = UseMemoResult
		CResult[3] = CResultEntry
	end
	local CResultEntry1 = CResult[9]
	
	if CResult[4] ~= p1.maxHeight or CResult[5] ~= p1.scrollViewProps or IsNotCResultEntryMatch or CResult[6] ~= Width or CResult[7] ~= UseMemoResult or CResult[8] ~= CResultEntry then
		local CResultEntry2 = CResult[11]
		
		if CResult[10] ~= CResultEntry then
			CResultEntry2 = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				AutomaticSize = CResultEntry,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				CanvasSize = UseBindingResult2
			}
			CResult[10] = CResultEntry
			CResult[11] = CResultEntry2
		end
		local CResultEntry3 = CResult[16]
		
		if CResult[12] ~= p1.maxHeight or CResult[13] ~= AutoSize or CResult[14] ~= Width or CResult[15] ~= UseMemoResult then
			local JoinBindingsResult = ReactModule.joinBindings({
				autoSize = AutoSize,
				width = Width,
				isOverMaxHeight = UseMemoResult,
				maxHeight = MaxHeight
			})
			CResultEntry3 = JoinBindingsResult.map(JoinBindingsResult, computeSize)
			CResult[12] = p1.maxHeight
			CResult[13] = AutoSize
			CResult[14] = Width
			CResult[15] = UseMemoResult
			CResult[16] = CResultEntry3
		end
		CResultEntry1 = WithCommonPropsModule(p1.scrollViewProps, {
			ref = p1.scrollViewProps.ref,
			sizeConstraint = p1.scrollViewProps.sizeConstraint,
			tag = p1.scrollViewProps.tag,
			InputSink = p1.scrollViewProps.InputSink,
			scrollingFrameRef = p1.scrollViewProps.scrollingFrameRef,
			scroll = CResultEntry2,
			AutomaticSize = CResultEntry,
			Size = CResultEntry3
		})
		local ScrollViewProps = p1.scrollViewProps
		CResult[4] = p1.maxHeight
		CResult[5] = ScrollViewProps
		CResult[6] = Width
		CResult[7] = UseMemoResult
		CResult[8] = CResultEntry
		CResult[9] = CResultEntry1
	end
	if IsNotCResultEntryMatch then
		CResult[1] = AutoSize
	end
	local CResultEntry4 = CResult[19]
	
	if CResult[17] ~= p1.children or CResult[18] ~= UseResult then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "col size-full-0 auto-y",
			onAbsoluteSizeChanged = UseResult
		}, p1.children)
		CResult[17] = p1.children
		CResult[18] = UseResult
		CResult[19] = CResultEntry4
	end
	local CResultEntry41 = CResult[22]
	
	if CResult[20] ~= CResultEntry1 or CResult[21] ~= CResultEntry4 then
		CResultEntry41 = ReactModule.createElement(ScrollViewModule, CResultEntry1, CResultEntry4)
		CResult[20] = CResultEntry1
		CResult[21] = CResultEntry4
		CResult[22] = CResultEntry41
	end
	return CResultEntry41
end

ReactCompilerRuntimeModule.am(BaseMenuScrollContainer, {
	"autoSize",
	"children",
	"maxHeight",
	"scrollViewProps",
	"width"
})

return BaseMenuScrollContainer