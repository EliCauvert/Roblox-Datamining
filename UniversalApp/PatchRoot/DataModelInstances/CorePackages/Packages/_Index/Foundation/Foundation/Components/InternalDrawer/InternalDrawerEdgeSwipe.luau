local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local InternalDrawerOpenPhaseModule = require(Foundation.Enums.InternalDrawerOpenPhase)
local InternalDrawerSideModule = require(Foundation.Enums.InternalDrawerSide)
local _ = require(script.Parent.Types)
local EdgeSwipeHandlersModule = require(script.Parent.edgeSwipeHandlers)
local GetTestIdTagModule = require(Foundation.Utility.getTestIdTag)
local SwipeMathModule = require(script.Parent.swipeMath)
local UseHardwareInsetsModule = require(Foundation.Components.Sheet.useHardwareInsets)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local UseSwipeSessionModule = require(script.Parent.useSwipeSession)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseOverlayModule (copy), UseHardwareInsetsModule (copy), UseTokensModule (copy), ReactModule (copy), SwipeMathModule (copy), InternalDrawerOpenPhaseModule (copy), UseSwipeSessionModule (copy), EdgeSwipeHandlersModule (copy), InternalDrawerSideModule (copy), GetTestIdTagModule (copy), ReactRobloxModule (copy)
	local UseRefResult = nil
	local SetPhaseFunction = nil
	local CResult = ReactCompilerRuntimeModule.c(12)
	local UseOverlayModuleResult = UseOverlayModule()
	local UseHardwareInsetsModuleResult = UseHardwareInsetsModule(UseOverlayModuleResult)
	local UseTokensModuleResult = UseTokensModule()
	UseRefResult = ReactModule.useRef(nil)
	local EdgeWidth = p1.config.edgeWidth
	local ResolveThresholdsResult, ResolveThresholdsResult2 = SwipeMathModule.resolveThresholds(p1.config)
	SetPhaseFunction = p1.setPhase
	UseSwipeSessionModule({
		side = p1.side,
		travel = p1.travel,
		isOpen = p1.isOpen,
		distanceFraction = ResolveThresholdsResult,
		velocityThreshold = ResolveThresholdsResult2,
		onPress = function()
			-- upvalues: SetPhaseFunction (ref), InternalDrawerOpenPhaseModule (upval)
			SetPhaseFunction(InternalDrawerOpenPhaseModule.Pressed)
		end,
		onPressEnd = function()
			-- upvalues: SetPhaseFunction (ref), InternalDrawerOpenPhaseModule (upval)
			SetPhaseFunction(InternalDrawerOpenPhaseModule.Idle)
		end,
		onClaim = function()
			-- upvalues: SetPhaseFunction (ref), InternalDrawerOpenPhaseModule (upval)
			SetPhaseFunction(InternalDrawerOpenPhaseModule.Dragging)
		end,
		onDragCancel = function()
			-- upvalues: SetPhaseFunction (ref), InternalDrawerOpenPhaseModule (upval)
			SetPhaseFunction(InternalDrawerOpenPhaseModule.Settling)
		end,
		onCommit = function()
			-- upvalues: SetPhaseFunction (ref), InternalDrawerOpenPhaseModule (upval)
			SetPhaseFunction(InternalDrawerOpenPhaseModule.Requested)
		end,
		setDrag = p1.setDrag
	}, function(Latest)
		-- upvalues: UseRefResult (ref)
		return { gesture = nil, latest = Latest, edgeRef = UseRefResult }
	end, EdgeSwipeHandlersModule, not p1.isOpen)
	local IsSideMatch = p1.side == InternalDrawerSideModule.End
	local ScreenGui = if UseOverlayModuleResult then UseOverlayModuleResult.FindFirstAncestorWhichIsA(UseOverlayModuleResult, "ScreenGui") else nil
	local IsScreenInsetsMatch: boolean = ScreenGui ~= nil and ScreenGui.ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets
	local Largest = math.max(p1.outerBleed, if IsScreenInsetsMatch then if IsSideMatch then UseHardwareInsetsModuleResult.right else UseHardwareInsetsModuleResult.left else 0)
	local XOffset = (if EdgeWidth == nil then UseTokensModuleResult.Size.Size_600 else EdgeWidth) + Largest
	local _UDim2: UDim2 = if IsSideMatch then UDim2.new(1, Largest, 0, 0) else UDim2.fromOffset(-Largest, 0)
	local CResultEntry = CResult[7]
	
	if CResult[1] ~= p1.isOpen or CResult[2] ~= p1.testId or CResult[3] ~= p1.zIndex or CResult[4] ~= IsSideMatch or CResult[5] ~= XOffset or CResult[6] ~= _UDim2 then
		CResultEntry = {
			Active = false,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			AnchorPoint = Vector2.new(if IsSideMatch then 1 else 0, 0),
			Size = UDim2.new(0, XOffset, 1, 0),
			Position = _UDim2,
			ZIndex = p1.zIndex,
			Visible = not p1.isOpen,
			ref = UseRefResult,
			[ReactModule.Tag] = GetTestIdTagModule(p1.testId, "edge")
		}
		local TestId = p1.testId
		local ZIndex = p1.zIndex
		CResult[1] = p1.isOpen
		CResult[2] = TestId
		CResult[3] = ZIndex
		CResult[4] = IsSideMatch
		CResult[5] = XOffset
		CResult[6] = _UDim2
		CResult[7] = CResultEntry
	end
	local Portal = nil
	if UseOverlayModuleResult then
		local CResultEntry2 = CResult[10]
		
		if CResult[8] ~= UseOverlayModuleResult or CResult[9] ~= CResultEntry then
			local CResultEntry1 = CResult[12]
			
			if CResult[11] ~= CResultEntry then
				CResultEntry1 = ReactModule.createElement("Frame", CResultEntry)
				CResult[11] = CResultEntry
				CResult[12] = CResultEntry1
			end
			CResultEntry2 = ReactRobloxModule.createPortal(CResultEntry1, UseOverlayModuleResult)
			CResult[8] = UseOverlayModuleResult
			CResult[9] = CResultEntry
			CResult[10] = CResultEntry2
		end
		Portal = CResultEntry2
	else
		Portal = UseOverlayModuleResult
	end
	return Portal
end