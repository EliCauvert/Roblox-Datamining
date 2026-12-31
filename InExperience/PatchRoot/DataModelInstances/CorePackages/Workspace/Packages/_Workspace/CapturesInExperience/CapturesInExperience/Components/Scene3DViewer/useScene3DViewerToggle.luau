local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local FoundationModule = require(Parent1.Foundation)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local ResponsiveModule = require(Parent1.Responsive)
local CapturesContextModule = require(Parent.Context.CapturesContext)
local CarouselClosedModule = require(Parent.Actions.CarouselClosed)
local ConstantsModule = require(Parent.Constants)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local _ = require(Parent.Types)
local UseScene3DShownCaptureModule = require(Parent.Hooks.useScene3DShownCapture)
local ControlState = FoundationModule.Enums.ControlState
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

local function _(Pressed): boolean
	-- upvalues: ControlState (copy)
	return Pressed == ControlState.Pressed or Pressed == ControlState.SelectedPressed
end

local _ = function(SelectedPressed): boolean
	-- upvalues: ControlState (copy)
	return SelectedPressed == ControlState.Selected or SelectedPressed == ControlState.SelectedPressed
end

return function(ShownCapture, p1, p2)
	-- upvalues: UseSelectorFunction (copy), ConstantsModule (copy), UseScene3DShownCaptureModule (copy), ReactModule (copy), UseDispatchFunction (copy), CapturesContextModule (copy), ResponsiveModule (copy), GetScene3DViewerStoreModule (copy), ControlState (copy), CarouselClosedModule (copy)
	local UseSelectorResult = UseSelectorFunction(function(p3)
		-- upvalues: ConstantsModule (upval)
		local v1 = p3[ConstantsModule.RoduxKey]
		
		return v1.IsVideoCaptureActive.status or v1.IsOverlayActive
	end)
	local NoUseSelectorResult: boolean = p1 and not UseSelectorResult
	local UseScene3DShownCaptureModuleResult = UseScene3DShownCaptureModule()
	local IsUseScene3DShownCaptureModuleResultMatch: boolean = NoUseSelectorResult and UseScene3DShownCaptureModuleResult == ShownCapture
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseDispatchResult = UseDispatchFunction()
	local CloseSettingsMenuFunction = ReactModule.useContext(CapturesContextModule).closeSettingsMenu
	local UseSelectorResult1 = UseSelectorFunction(function(p3)
		-- upvalues: ConstantsModule (upval)
		return p3[ConstantsModule.RoduxKey].IsMenuOpen
	end)
	local UseLastInputResult = ResponsiveModule.useLastInput()
	local IsUseLastInputResultMatch = UseLastInputResult == ResponsiveModule.Input.Touch
	ReactModule.useEffect(function()
		-- upvalues: NoUseSelectorResult (copy), GetScene3DViewerStoreModule (upval), ShownCapture (copy)
		if not NoUseSelectorResult then
			GetScene3DViewerStoreModule(false).hide(ShownCapture)
		end
	end, { NoUseSelectorResult, ShownCapture })
	ReactModule.useEffect(function()
		-- upvalues: GetScene3DViewerStoreModule (upval), ShownCapture (copy)
		return function()
			-- upvalues: GetScene3DViewerStoreModule (upval), ShownCapture (upval)
			GetScene3DViewerStoreModule(false).hide(ShownCapture)
		end
	end, { ShownCapture })
	local UseResult = ReactModule.useCallback(function(SelectedPressed)
		-- upvalues: UseRefResult1 (copy), ControlState (upval), UseRefResult (copy), p2 (copy), IsUseLastInputResultMatch (copy), GetScene3DViewerStoreModule (upval), NoUseSelectorResult (copy), ShownCapture (copy)
		UseRefResult1.current = SelectedPressed == ControlState.Selected or SelectedPressed == ControlState.SelectedPressed
		
		if SelectedPressed == ControlState.Pressed or SelectedPressed == ControlState.SelectedPressed then
			UseRefResult.current = p2:getValue()
		end
		if IsUseLastInputResultMatch then return end
		local Scene3DViewerStoreModule = GetScene3DViewerStoreModule(false)
		
		if SelectedPressed == ControlState.Hover or SelectedPressed == ControlState.Pressed then
			if NoUseSelectorResult then
				Scene3DViewerStoreModule.show(ShownCapture)
				
				return
			end
		elseif SelectedPressed ~= ControlState.Selected and SelectedPressed ~= ControlState.SelectedPressed then
			Scene3DViewerStoreModule.hide(ShownCapture)
		end
	end, {
		IsUseLastInputResultMatch,
		NoUseSelectorResult,
		ShownCapture,
		p2
	})
	
	return {
		isShown = IsUseScene3DShownCaptureModuleResultMatch,
		isViewable = NoUseSelectorResult,
		onStateChanged = UseResult,
		onActivated = ReactModule.useCallback(function(_, p3)
			-- upvalues: UseRefResult (copy), NoUseSelectorResult (copy), p2 (copy), GetScene3DViewerStoreModule (upval), ShownCapture (copy), UseLastInputResult (copy), ResponsiveModule (upval), UseRefResult1 (copy), UseDispatchResult (copy), CarouselClosedModule (upval), UseSelectorResult1 (copy), CloseSettingsMenuFunction (copy)
			local Current = UseRefResult.current
			UseRefResult.current = nil
			
			if not NoUseSelectorResult then return end
			if Current ~= nil and math.abs(p2:getValue() - Current) > 10 then return end
			local Scene3DViewerStoreModule = GetScene3DViewerStoreModule(false)
			local IsShownCaptureMatch = Scene3DViewerStoreModule.getShownCapture(false) == ShownCapture
			
			if UseLastInputResult ~= ResponsiveModule.Input.Directional and not UseRefResult1.current then
				local ActiveViewer = Scene3DViewerStoreModule.getActiveViewer(false)
				
				if IsShownCaptureMatch and p3 ~= nil and ActiveViewer ~= nil and ActiveViewer.viewer.inspectAt((Vector2.new(p3.Position.X, p3.Position.Y))) then
					UseDispatchResult(CarouselClosedModule())
					
					if UseSelectorResult1 and CloseSettingsMenuFunction ~= nil then
						CloseSettingsMenuFunction()
					end
					return
				elseif UseLastInputResult == ResponsiveModule.Input.Pointer then return end
			end
			if IsShownCaptureMatch then
				Scene3DViewerStoreModule.hide(ShownCapture)
				
				return
			else
				Scene3DViewerStoreModule.show(ShownCapture)
			end
		end, {
			NoUseSelectorResult, ShownCapture, p2, UseLastInputResult, UseDispatchResult,
			UseSelectorResult1, CloseSettingsMenuFunction
		}),
		onSelectionLost = ReactModule.useCallback(function(p3)
			-- upvalues: UseResult (copy), UseLastInputResult (copy), ResponsiveModule (upval), ControlState (upval)
			UseResult(if UseLastInputResult == ResponsiveModule.Input.Pointer then p3 else ControlState.Default)
		end, { UseResult, UseLastInputResult })
	}
end