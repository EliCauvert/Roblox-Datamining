local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ModelViewportModule = require(Parent.ModelViewport)
local ReactModule = require(Parent.React)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local AvatarPreviewConstantsModule = require(script.Parent.AvatarPreviewConstants)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local AvatarPreviewUtilsModule = require(script.Parent.AvatarPreviewUtils)
local _ = require(script.Parent.AvatarPreviewView)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local ApplyPreBuildFiltersModule = require(script.Parent.applyPreBuildFilters)
local CreateAvatarModelPoolModule = require(script.Parent.createAvatarModelPool)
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
local Interaction = { rotation = ModelViewportModule.RotationMode.Yaw }

return function(Frame)
	-- upvalues: ReactModule (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), UseAvatarPreviewFocusModule (copy), AvatarPreviewConstantsModule (copy), Transition (copy), config (copy), ModelViewportModule (copy), Interaction (copy), CreateAvatarModelPoolModule (copy), AvatarPreviewUtilsModule (copy), getFilteredState (copy), t (copy)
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
	local UseModelViewportResult = ModelViewportModule.useModelViewport({
		model = UseStateResult,
		framing = if IsFollowsCategory and UseMemoResult then UseMemoResult else config,
		interaction = Interaction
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
	ReactModule.useEffect(function()
		-- upvalues: CreateAvatarModelPoolModule (upval), AvatarPreviewUtilsModule (upval), UseStateResult2_1 (copy), getFilteredState (upval), SceneRefs (copy), RefitFunction (copy), UseStateResult2 (copy), UseRefResult1 (copy), Callback (ref), UseRefResult2 (copy), UseRefResult (copy)
		local AvatarModelPoolModule = CreateAvatarModelPoolModule()
		local v2 = nil
		local Flag = false
		local v3 = nil
		local Flag1 = false
		local v4 = nil
		local v5 = nil
		local v6 = nil
		local v7 = nil
		
		local function _(p2, p3)
			-- upvalues: AvatarPreviewUtilsModule (upval), UseStateResult2_1 (upval)
			if p2 == nil or (p2.rigType ~= p3.rigType or AvatarPreviewUtilsModule.needsClusterComposition(p3, p2.humanoidDescription)) then
				UseStateResult2_1(true)
			end
		end
		
		local function showSpinner()
			-- upvalues: UseStateResult2_1 (upval)
			UseStateResult2_1(true)
		end
		
		local function runBuilds()
			-- upvalues: Flag (ref), v2 (ref), Flag1 (ref), v7 (ref), getFilteredState (upval), v3 (ref), AvatarPreviewUtilsModule (upval), UseStateResult2_1 (upval), SceneRefs (upval), AvatarModelPoolModule (copy), showSpinner (copy), v4 (ref), RefitFunction (upval), UseStateResult2 (upval), UseRefResult1 (upval), Callback (upval), v5 (ref), v6 (ref), UseRefResult2 (upval)
			Flag = true
			while v2 and not Flag1 do
				local v8 = v2
				v2 = nil
				v7 = nil
				local v9 = nil
				local Success, Result = pcall(function()
					-- upvalues: getFilteredState (upval), v8 (copy), Flag1 (upval), v9 (ref), v7 (upval), v3 (upval), AvatarPreviewUtilsModule (upval), UseStateResult2_1 (upval), SceneRefs (upval), AvatarModelPoolModule (upval), showSpinner (upval)
					local FilteredState = getFilteredState(v8)
					
					if Flag1 then
						return nil
					end
					v9 = FilteredState
					v7 = FilteredState
					local v10 = v3
					
					if v10 == nil or (v10.rigType ~= FilteredState.rigType or AvatarPreviewUtilsModule.needsClusterComposition(FilteredState, v10.humanoidDescription)) then
						UseStateResult2_1(true)
					end
					local Current = SceneRefs.worldModel.current
					
					return if Current then AvatarModelPoolModule.build(FilteredState, Current, showSpinner) else nil
				end)
				
				if Flag1 then break end
				local Result1 = if Success then Result else nil
				
				if Result1 then
					if Result1 == v4 then
						RefitFunction()
					else
						v4 = Result1
						UseStateResult2(Result1)
					end
					local Success1, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Result1)
					
					if not Success1 then
						warn("AvatarPreview failed to play the idle animation:", Result2)
					end
					v3 = v9
					
					if UseRefResult1 and Callback and UseRefResult1.current and v9 then
						Callback(v9)
					end
					v5 = v8
				else
					if not v2 then
						v6 = v5
					end
					if not Success then
						warn("AvatarPreview failed to build the avatar:", Result)
						local CurrentFunction = UseRefResult2.current
						
						if CurrentFunction then
							local Success2, Result3 = pcall(function()
								-- upvalues: CurrentFunction (copy), v8 (copy)
								CurrentFunction(v8.avatarState)
							end)
							
							if not Success2 then
								warn("AvatarPreview onBuildFailed threw:", Result3)
							end
						end
					end
				end
				if not v2 then
					UseStateResult2_1(false)
				end
			end
			v7 = nil
			Flag = false
		end
		
		UseRefResult.current = {
			schedule = function(p2)
				-- upvalues: v6 (ref), v2 (ref), Flag (ref), getFilteredState (upval), Flag1 (ref), v7 (ref), v3 (ref), AvatarPreviewUtilsModule (upval), UseStateResult2_1 (upval), runBuilds (copy)
				local v10 = v6
				
				if v10 ~= nil and (v10.avatarState.humanoidDescription == p2.avatarState.humanoidDescription and (v10.avatarState.rigType == p2.avatarState.rigType and v10.preBuildFilters == p2.preBuildFilters)) then return end
				v6 = p2
				v2 = p2
				
				if Flag then
					task.spawn(function()
						-- upvalues: getFilteredState (upval), p2 (copy), Flag1 (upval), v2 (upval), v7 (upval), v3 (upval), AvatarPreviewUtilsModule (upval), UseStateResult2_1 (upval)
						local Success, Result = pcall(getFilteredState, p2)
						
						if not Success or Flag1 or v2 ~= p2 then return end
						local V47 = v7 or v3
						
						if V47 == nil or (V47.rigType ~= Result.rigType or AvatarPreviewUtilsModule.needsClusterComposition(Result, V47.humanoidDescription)) then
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
			-- upvalues: Flag1 (ref), UseRefResult (upval), AvatarModelPoolModule (copy)
			Flag1 = true
			UseRefResult.current = nil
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
	
	return {
		sceneRefs = SceneRefs,
		inputHandlers = UseModelViewportResult.inputHandlers,
		isLoading = UseStateResult1,
		LayoutOrder = Frame.LayoutOrder
	}
end