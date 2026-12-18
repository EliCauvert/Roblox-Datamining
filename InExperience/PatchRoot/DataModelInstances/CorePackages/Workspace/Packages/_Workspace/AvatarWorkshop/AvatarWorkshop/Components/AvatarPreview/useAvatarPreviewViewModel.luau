local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ModelViewportModule = require(Parent.ModelViewport)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local FFlagAvatarWorkshopBuildPageModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopBuildPage)
local FFlagAvatarWorkshopPreviewDynamicHeadMoodModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewDynamicHeadMood)
local FFlagAvatarWorkshopPreviewAnimationsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local FFlagAvatarWorkshopPreviewPanZoomModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewPanZoom)
local AvatarPreviewConstantsModule = require(script.Parent.AvatarPreviewConstants)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local AvatarPreviewUtilsModule = require(script.Parent.AvatarPreviewUtils)
local _ = require(script.Parent.AvatarPreviewView)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local ApplyPreBuildFiltersModule = require(script.Parent.applyPreBuildFilters)
local CreateAvatarModelPoolModule = require(script.Parent.createAvatarModelPool)
local CreatePreviewAnimationPlayerModule = require(script.Parent.createPreviewAnimationPlayer)
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local UseAvatarPreviewFocusModule = require(script.Parent.useAvatarPreviewFocus)
local t = {}

local function _(p1, p2): boolean
	return p1 ~= nil and (p1.avatarState.humanoidDescription == p2.avatarState.humanoidDescription and p1.avatarState.rigType == p2.avatarState.rigType and p1.preBuildFilters == p2.preBuildFilters)
end

local function getFilteredState(p1)
	-- upvalues: ApplyPreBuildFiltersModule (copy)
	if not p1.isFiltered then
		local FilterWaiters = p1.filterWaiters
		
		if FilterWaiters then
			table.insert(FilterWaiters, coroutine.running())
			coroutine.yield()
		else
			local FilterWaiters1 = {}
			p1.filterWaiters = FilterWaiters1
			local Success, Result = pcall(ApplyPreBuildFiltersModule, p1.avatarState, p1.preBuildFilters)
			p1.isFiltered = true
			
			if Success then
				p1.filteredState = Result
			else
				p1.filterError = Result
			end
			p1.filterWaiters = nil
			
			for _, filterWaiter in FilterWaiters1 do
				task.spawn(filterWaiter)
			end
		end
	end
	if p1.filterError ~= nil then
		error(p1.filterError, 0)
	end
	return p1.filteredState
end

local config = {
	fieldOfViewDeg = AvatarPreviewConstantsModule.FieldOfViewDeg
}
local Transition = {
	duration = 0.5,
	easingStyle = Enum.EasingStyle.Quad,
	easingDirection = Enum.EasingDirection.InOut
}
local config1 = { rotation = ModelViewportModule.RotationMode.Yaw }
local config2 = {
	rotation = ModelViewportModule.RotationMode.Yaw,
	zoom = AvatarPreviewConstantsModule.PanZoom.zoom,
	pan = AvatarPreviewConstantsModule.PanZoom.pan
}

return function(Frame)
	-- upvalues: ReactModule (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), UseAvatarPreviewFocusModule (copy), AvatarPreviewConstantsModule (copy), Transition (copy), config (copy), FFlagAvatarWorkshopPreviewPanZoomModule (copy), config2 (copy), config1 (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), ModelViewportModule (copy), FFlagAvatarWorkshopPreviewAnimationsModule (copy), SignalsReactModule (copy), GetUiStateStoreModule (copy), CreateAvatarModelPoolModule (copy), CreatePreviewAnimationPlayerModule (copy), AvatarPreviewUtilsModule (copy), FFlagAvatarWorkshopBuildPageModule (copy), getFilteredState (copy), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (copy), t (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local IsFollowsCategory: boolean = FFlagAvatarWorkshopPreviewCategoryFocusModule and Frame.followsCategory == true
	local v1 = nil
	local Callback = nil
	
	if FFlagAvatarWorkshopPreviewCategoryFocusModule then
		v1, Callback = ReactModule.useState(nil)
	end
	local UseAvatarPreviewFocusModuleResult = if FFlagAvatarWorkshopPreviewCategoryFocusModule then UseAvatarPreviewFocusModule(Frame.pageData, v1 or Frame.avatarState, if IsFollowsCategory then UseStateResult else nil) else nil
	local UseMemoResult = if FFlagAvatarWorkshopPreviewCategoryFocusModule then ReactModule.useMemo(function()
		-- upvalues: AvatarPreviewConstantsModule (upval), UseAvatarPreviewFocusModuleResult (copy), Transition (upval)
		return {
			fieldOfViewDeg = AvatarPreviewConstantsModule.FieldOfViewDeg,
			focus = UseAvatarPreviewFocusModuleResult,
			transition = Transition
		}
	end, { UseAvatarPreviewFocusModuleResult }) else nil
	local UseMemoResult1 = if IsFollowsCategory and UseMemoResult then UseMemoResult else config
	local Config = if FFlagAvatarWorkshopPreviewPanZoomModule and IsFollowsCategory and Frame.allowsPanZoom then config2 else config1
	local UseMemoResult2 = Config
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		local GamepadActionName = Frame.gamepadActionName
		UseMemoResult2 = ReactModule.useMemo(function()
			-- upvalues: GamepadActionName (copy), Config (copy)
			return if GamepadActionName == nil then Config else {
				rotation = Config.rotation,
				zoom = Config.zoom,
				pan = Config.pan,
				gamepad = { zoomStepsPerSecond = 0, actionName = GamepadActionName }
			}
		end, { GamepadActionName, Config })
	end
	local UseModelViewportResult = ModelViewportModule.useModelViewport({
		model = UseStateResult,
		framing = UseMemoResult1,
		interaction = UseMemoResult2
	})
	local SceneRefs = UseModelViewportResult.sceneRefs
	local RefitFunction = UseModelViewportResult.refit
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(true)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = if FFlagAvatarWorkshopPreviewCategoryFocusModule then ReactModule.useRef(IsFollowsCategory) else nil
	
	if UseRefResult1 then
		UseRefResult1.current = IsFollowsCategory
	end
	local Callback1 = if FFlagAvatarWorkshopPreviewCategoryFocusModule then Callback else nil
	local UseRefResult2 = ReactModule.useRef(Frame.onBuildFailed)
	UseRefResult2.current = Frame.onBuildFailed
	local IsPlaysPreviewAnimations: boolean = FFlagAvatarWorkshopPreviewAnimationsModule and Frame.playsPreviewAnimations == true
	local UseSignalStateResult = nil
	local v2 = nil
	local UseRefResult3 = nil
	
	if IsPlaysPreviewAnimations then
		UseSignalStateResult = SignalsReactModule.useSignalState(SignalsReactModule.useSignalState(GetUiStateStoreModule).getPreviewAnimationRequest)
		local UseRefResult4 = ReactModule.useRef(UseSignalStateResult)
		UseRefResult4.current = UseSignalStateResult
		v2 = UseRefResult4
		UseRefResult3 = ReactModule.useRef(nil)
	end
	ReactModule.useEffect(function()
		-- upvalues: CreateAvatarModelPoolModule (upval), IsPlaysPreviewAnimations (copy), CreatePreviewAnimationPlayerModule (upval), AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (copy), getFilteredState (upval), SceneRefs (copy), RefitFunction (copy), UseStateResult2 (copy), v2 (ref), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (upval), UseRefResult1 (copy), Callback (ref), FFlagAvatarWorkshopPreviewAnimationsModule (upval), UseRefResult2 (copy), UseRefResult3 (ref), UseRefResult (copy)
		local AvatarModelPoolModule = CreateAvatarModelPoolModule()
		local PreviewAnimationPlayerModule = if IsPlaysPreviewAnimations then CreatePreviewAnimationPlayerModule() else nil
		local v3 = nil
		local Flag = false
		local v4 = nil
		local Flag1 = false
		local v5 = nil
		local Current = nil
		local v6 = nil
		local v7 = nil
		local v8 = nil
		
		local function _(p2, p3)
			-- upvalues: AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (upval)
			if p2 == nil or (p2.rigType ~= p3.rigType or AvatarPreviewUtilsModule.needsClusterComposition(p3, p2.humanoidDescription) and not (FFlagAvatarWorkshopBuildPageModule and AvatarPreviewUtilsModule.recomposesOnlyForScales(p3, p2.humanoidDescription))) then
				UseStateResult2_1(true)
			end
		end
		
		local function showSpinner()
			-- upvalues: UseStateResult2_1 (upval)
			UseStateResult2_1(true)
		end
		
		local function runBuilds()
			-- upvalues: Flag (ref), v3 (ref), Flag1 (ref), v8 (ref), getFilteredState (upval), v4 (ref), AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (upval), SceneRefs (upval), showSpinner (copy), AvatarModelPoolModule (copy), v5 (ref), RefitFunction (upval), UseStateResult2 (upval), PreviewAnimationPlayerModule (copy), v2 (upval), Current (ref), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (upval), UseRefResult1 (upval), Callback (upval), v6 (ref), v7 (ref), FFlagAvatarWorkshopPreviewAnimationsModule (upval), UseRefResult2 (upval)
			Flag = true
			while v3 and not Flag1 do
				local v9 = v3
				v3 = nil
				v8 = nil
				local v10 = nil
				local Success, Result = pcall(function()
					-- upvalues: getFilteredState (upval), v9 (copy), Flag1 (upval), v10 (ref), v8 (upval), v4 (upval), AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (upval), SceneRefs (upval), showSpinner (upval), AvatarModelPoolModule (upval)
					local FilteredState = getFilteredState(v9)
					
					if Flag1 then
						return nil
					end
					v10 = FilteredState
					v8 = FilteredState
					local v11 = v4
					
					if v11 == nil or (v11.rigType ~= FilteredState.rigType or AvatarPreviewUtilsModule.needsClusterComposition(FilteredState, v11.humanoidDescription) and not (FFlagAvatarWorkshopBuildPageModule and AvatarPreviewUtilsModule.recomposesOnlyForScales(FilteredState, v11.humanoidDescription))) then
						UseStateResult2_1(true)
					end
					local Current = SceneRefs.worldModel.current
					local ShowSpinner = if FFlagAvatarWorkshopBuildPageModule and v4 and AvatarPreviewUtilsModule.recomposesOnlyForScales(FilteredState, v4.humanoidDescription) then nil else showSpinner
					
					return if Current then AvatarModelPoolModule.build(FilteredState, Current, ShowSpinner) else nil
				end)
				
				if Flag1 then break end
				local Result1 = if Success then Result else nil
				
				if Result1 then
					local IsResultMatch: boolean = FFlagAvatarWorkshopBuildPageModule and Result1 == v5
					
					if Result1 == v5 then
						RefitFunction()
					else
						v5 = Result1
						UseStateResult2(Result1)
					end
					local HasSameAnimations = FFlagAvatarWorkshopBuildPageModule and (IsResultMatch and (v4 ~= nil and (v10 ~= nil and AvatarPreviewUtilsModule.hasSameAnimations(v4.humanoidDescription, v10.humanoidDescription))))
					
					if PreviewAnimationPlayerModule and v2 then
						if not HasSameAnimations or v2.current ~= Current then
							Current = v2.current
							PreviewAnimationPlayerModule.play(Result1, Current)
						end
					else
						local Success1, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Result1, if FFlagAvatarWorkshopBuildPageModule then true else nil)
						
						if not Success1 then
							warn("AvatarPreview failed to play the idle animation:", Result2)
						end
					end
					if FFlagAvatarWorkshopPreviewDynamicHeadMoodModule then
						local Success2, Result3 = pcall(AvatarPreviewUtilsModule.playMoodAnimation, Result1, if FFlagAvatarWorkshopBuildPageModule then true else nil)
						
						if not Success2 then
							warn("AvatarPreview failed to play the mood animation:", Result3)
						end
					end
					v4 = v10
					
					if UseRefResult1 and Callback and UseRefResult1.current and v10 then
						Callback(v10)
					end
					v6 = v9
				else
					if not v3 then
						v7 = v6
						
						if FFlagAvatarWorkshopPreviewAnimationsModule and PreviewAnimationPlayerModule and v2 and v5 and v2.current ~= Current then
							Current = v2.current
							PreviewAnimationPlayerModule.play(v5, Current)
						end
					end
					if not Success then
						warn("AvatarPreview failed to build the avatar:", Result)
						local CurrentFunction = UseRefResult2.current
						
						if CurrentFunction then
							local Success3, Result4 = pcall(function()
								-- upvalues: CurrentFunction (copy), v9 (copy)
								CurrentFunction(v9.avatarState)
							end)
							
							if not Success3 then
								warn("AvatarPreview onBuildFailed threw:", Result4)
							end
						end
					end
				end
				if not v3 then
					UseStateResult2_1(false)
				end
			end
			v8 = nil
			Flag = false
		end
		
		if FFlagAvatarWorkshopPreviewAnimationsModule and PreviewAnimationPlayerModule and UseRefResult3 and v2 then
			function UseRefResult3.current()
				-- upvalues: v3 (ref), Flag (ref), v2 (upval), v5 (ref), Current (ref), PreviewAnimationPlayerModule (copy)
				if v3 or Flag then
					if v2.current == nil and v5 then
						Current = nil
						PreviewAnimationPlayerModule.play(v5, nil)
						
						return
					end
				elseif v5 then
					Current = v2.current
					PreviewAnimationPlayerModule.play(v5, Current)
				end
			end
		end
		UseRefResult.current = {
			schedule = function(p2)
				-- upvalues: v7 (ref), v3 (ref), Flag (ref), getFilteredState (upval), Flag1 (ref), v8 (ref), v4 (ref), AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (upval), runBuilds (copy)
				local v11 = v7
				
				if v11 ~= nil and (v11.avatarState.humanoidDescription == p2.avatarState.humanoidDescription and (v11.avatarState.rigType == p2.avatarState.rigType and v11.preBuildFilters == p2.preBuildFilters)) then return end
				v7 = p2
				v3 = p2
				
				if Flag then
					task.spawn(function()
						-- upvalues: getFilteredState (upval), p2 (copy), Flag1 (upval), v3 (upval), v8 (upval), v4 (upval), AvatarPreviewUtilsModule (upval), FFlagAvatarWorkshopBuildPageModule (upval), UseStateResult2_1 (upval)
						local Success, Result = pcall(getFilteredState, p2)
						
						if not Success or Flag1 or v3 ~= p2 then return end
						local V68 = v8 or v4
						
						if V68 == nil or (V68.rigType ~= Result.rigType or AvatarPreviewUtilsModule.needsClusterComposition(Result, V68.humanoidDescription) and not (FFlagAvatarWorkshopBuildPageModule and AvatarPreviewUtilsModule.recomposesOnlyForScales(Result, V68.humanoidDescription))) then
							UseStateResult2_1(true)
						end
					end)
					
					return
				else
					task.spawn(runBuilds)
				end
			end
		}
		
		return function()
			-- upvalues: Flag1 (ref), UseRefResult (upval), UseRefResult3 (upval), PreviewAnimationPlayerModule (copy), AvatarModelPoolModule (copy)
			Flag1 = true
			UseRefResult.current = nil
			
			if UseRefResult3 then
				UseRefResult3.current = nil
			end
			if PreviewAnimationPlayerModule then
				PreviewAnimationPlayerModule.destroy()
			end
			AvatarModelPoolModule.destroy()
		end
	end, { RefitFunction, SceneRefs.worldModel, Callback1 })
	ReactModule.useEffect(function()
		-- upvalues: SceneRefs (copy), AvatarPreviewUtilsModule (upval)
		local Current = SceneRefs.viewportFrame.current
		
		if Current then
			local DisableChromeWindowDragResult = nil
			local MouseEnterConnection = Current.MouseEnter:Connect(function()
				-- upvalues: DisableChromeWindowDragResult (ref), AvatarPreviewUtilsModule (upval), Current (copy)
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
				DisableChromeWindowDragResult = AvatarPreviewUtilsModule.disableChromeWindowDrag(Current)
			end)
			local MouseLeaveConnection = Current.MouseLeave:Connect(function()
				-- upvalues: DisableChromeWindowDragResult (ref)
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
			end)
			
			return function()
				-- upvalues: MouseEnterConnection (copy), MouseLeaveConnection (copy), DisableChromeWindowDragResult (ref)
				MouseEnterConnection:Disconnect()
				MouseLeaveConnection:Disconnect()
				
				if DisableChromeWindowDragResult then
					DisableChromeWindowDragResult.Interactable = true
					DisableChromeWindowDragResult = nil
				end
			end
		else
			return nil
		end
	end, { SceneRefs.viewportFrame })
	local PreBuildFilters = Frame.preBuildFilters or t
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Frame (copy), PreBuildFilters (copy)
		local Current = UseRefResult.current
		
		if Current then
			Current.schedule({
				avatarState = Frame.avatarState,
				preBuildFilters = PreBuildFilters
			})
		end
	end, { Frame.avatarState, PreBuildFilters })
	
	if FFlagAvatarWorkshopPreviewAnimationsModule and IsPlaysPreviewAnimations then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult3 (ref)
			local Current: () -> () = if UseRefResult3 then UseRefResult3.current else nil
			
			if Current then
				Current()
			end
		end, { UseSignalStateResult })
	end
	return {
		sceneRefs = SceneRefs,
		inputHandlers = UseModelViewportResult.inputHandlers,
		isLoading = UseStateResult1,
		LayoutOrder = Frame.LayoutOrder
	}
end