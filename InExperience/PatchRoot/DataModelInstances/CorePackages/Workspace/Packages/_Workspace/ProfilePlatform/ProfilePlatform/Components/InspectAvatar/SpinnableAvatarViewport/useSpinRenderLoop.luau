local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local _ = require(Parent.EditProfileBackground)
local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysicsModule = require(AvatarSpin.AvatarSpinPhysics)
local CalloutLayoutModule = require(AvatarSpin.CalloutLayout)
local CalloutScoringModule = require(AvatarSpin.CalloutScoring)
local EasingModule = require(AvatarSpin.Easing)
local _ = require(AvatarSpin.ItemAnchors)
local PinSeparationModule = require(AvatarSpin.PinSeparation)
local ItemVisibilityModule = require(AvatarSpin.ItemVisibility)
local ViewportProjectionModule = require(AvatarSpin.ViewportProjection)
local GetInspectAvatarSpinIntroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)
local _ = require(script.Parent.SpinnableAvatarViewportView)
local _ = require(script.Parent.useSpinDragInput)
local _Vector2 = Vector2.new(140, 60)
local Frozen = table.freeze({})

return function(p1)
	-- upvalues: ReactModule (copy), CalloutScoringModule (copy), _Vector2 (copy), ViewportProjectionModule (copy), CalloutLayoutModule (copy), ItemVisibilityModule (copy), HttpService (copy), Frozen (copy), PinSeparationModule (copy), EasingModule (copy), AvatarSpinPhysicsModule (copy), GetInspectAvatarSpinIntroStoreModule (copy)
	local Scene = p1.scene
	local PhysicsRef = p1.physicsRef
	local BaseCFrameRef = p1.baseCFrameRef
	local DragRef = p1.dragRef
	local WasThrownRef = p1.wasThrownRef
	local IsClosingRef = p1.isClosingRef
	local FocusedIdRef = p1.focusedIdRef
	local ItemAnchors = p1.itemAnchors
	local RankingById = p1.rankingById
	local CoverageById = p1.coverageById
	local RunService = p1.runService
	local SnapHapticOverride = p1.snapHapticOverride
	local SetShowHintFunction = p1.setShowHint
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding({})
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(false)
	local UseRefResult4 = ReactModule.useRef({})
	local UseRefResult5 = ReactModule.useRef({})
	local UseRefResult6 = ReactModule.useRef(false)
	local UseRefResult7 = ReactModule.useRef(p1.onCalloutsRevealed)
	UseRefResult7.current = p1.onCalloutsRevealed
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult6 (copy)
		UseRefResult6.current = true
	end, { p1.focusedId })
	local UseResult = ReactModule.useCallback(function(List, p2, p3)
		-- upvalues: UseRefResult4 (copy), CalloutScoringModule (upval), RankingById (copy), FocusedIdRef (copy), UseRefResult (copy), CoverageById (copy), _Vector2 (upval), ViewportProjectionModule (upval), UseRefResult1 (copy), CalloutLayoutModule (upval)
		local t = {}
		local t1 = {}
		local Pins = {}
		local Current = UseRefResult4.current
		
		for _, value in List do
			if not Current[value.itemId] then
				if CalloutScoringModule.PIN_WEIGHT < value.weight then
					table.insert(Pins, {
						id = value.itemId,
						x = value.position.X,
						y = value.position.Y
					})
				end
				local RankingByIdEntry = RankingById[value.itemId]
				local IsItemIdMatch = value.itemId == FocusedIdRef.current
				
				if RankingByIdEntry and CalloutScoringModule.isEligible(value.weight, UseRefResult.current[value.itemId] == true, IsItemIdMatch) then
					local NoIsItemIdMatch: boolean = CalloutScoringModule.isLastResort(RankingByIdEntry.statusKind) and not IsItemIdMatch
					table.insert(if NoIsItemIdMatch then t1 else t, {
						id = value.itemId,
						x = value.position.X,
						y = value.position.Y,
						score = CalloutScoringModule.score(value.weight, RankingByIdEntry.statusKind, CoverageById[value.itemId] or 1, RankingByIdEntry.priceRank)
					})
				end
			end
		end
		local config = {
			margin = 8,
			top = 56,
			bottom = 8,
			gap = 6,
			maxCount = 4,
			viewportSize = p2.viewportSize,
			cardSize = _Vector2,
			avatarRect = ViewportProjectionModule.projectBounds(p3, p2),
			pins = Pins,
			focusId = FocusedIdRef.current,
			previousKeys = UseRefResult1.current
		}
		local LayoutResult = CalloutLayoutModule.layout(t, config)
		
		if #LayoutResult == 0 and #t1 > 0 then
			LayoutResult = CalloutLayoutModule.layout(t1, config)
		end
		local Current1 = {}
		
		for _, value1 in LayoutResult do
			Current1[value1.id] = true
			UseRefResult1.current[value1.id] = value1.key
		end
		UseRefResult.current = Current1
		
		return LayoutResult
	end, { RankingById, CoverageById })
	ReactModule.useEffect(function()
		-- upvalues: Scene (copy), PhysicsRef (copy), BaseCFrameRef (copy), ItemVisibilityModule (upval), SnapHapticOverride (copy), UseBindingResult (copy), HttpService (upval), RunService (copy), IsClosingRef (copy), Frozen (upval), UseBindingResult2 (copy), ItemAnchors (copy), CalloutScoringModule (upval), RankingById (copy), CoverageById (copy), FocusedIdRef (copy), UseRefResult (copy), PinSeparationModule (upval), UseRefResult4 (copy), EasingModule (upval), UseRefResult6 (copy), UseRefResult3 (copy), UseRefResult2 (copy), UseStateResult2_1 (copy), UseRefResult5 (copy), CalloutLayoutModule (upval), WasThrownRef (copy), AvatarSpinPhysicsModule (upval), DragRef (copy), GetInspectAvatarSpinIntroStoreModule (upval), SetShowHintFunction (copy), UseResult (copy), UseStateResult2 (copy), UseRefResult7 (copy)
		if Scene and PhysicsRef.current then
			local Character = Scene.character
			local Current = BaseCFrameRef.current
			local RaycastCheck = ItemVisibilityModule.createRaycastCheck(Scene.worldModel, Character)
			local Angle = nil
			local Total = 0
			local Total1 = 0
			local Total2 = 0.2
			local Flag = false
			local Object = nil
			local SnapHapticOverride1 = SnapHapticOverride or function()
				-- upvalues: Object (ref), Scene (upval)
				pcall(function()
					-- upvalues: Object (upval), Scene (upval)
					if not Object then
						local HapticEffect = Instance.new("HapticEffect")
						HapticEffect.Type = Enum.HapticEffectType.UIClick
						HapticEffect.Parent = Scene.worldModel
						Object = HapticEffect
					end
					Object:Play()
				end)
			end
			local Flag1 = true
			local ViewportSize = nil
			local Value = UseBindingResult:getValue()
			local Text = "InspectAvatarSpin_" .. HttpService:GenerateGUID(false)
			RunService:BindToRenderStep(Text, Enum.RenderPriority.Camera.Value + 1, function(DeltaTime: number)
				-- upvalues: PhysicsRef (upval), Angle (ref), Character (copy), Current (copy), Scene (upval), ViewportSize (ref), Flag1 (ref), IsClosingRef (upval), Value (ref), Frozen (upval), UseBindingResult2 (upval), ItemVisibilityModule (upval), ItemAnchors (upval), RaycastCheck (copy), CalloutScoringModule (upval), RankingById (upval), CoverageById (upval), FocusedIdRef (upval), UseRefResult (upval), PinSeparationModule (upval), UseRefResult4 (upval), EasingModule (upval), UseRefResult6 (upval), Total (ref), Total1 (ref), UseRefResult3 (upval), UseRefResult2 (upval), UseStateResult2_1 (upval), Total2 (ref), UseRefResult5 (upval), CalloutLayoutModule (upval), WasThrownRef (upval), AvatarSpinPhysicsModule (upval), SnapHapticOverride1 (copy), Flag (ref), DragRef (upval), GetInspectAvatarSpinIntroStoreModule (upval), SetShowHintFunction (upval), UseResult (upval), UseStateResult2 (upval), UseRefResult7 (upval)
				local Current1 = PhysicsRef.current
				Current1:update(DeltaTime)
				
				if Current1.angle ~= Angle then
					Angle = Current1.angle
					Character:PivotTo(Current * CFrame.Angles(0, math.rad(Current1.angle), 0))
				end
				local config = {
					rootCFrame = Character:GetPivot(),
					cameraCFrame = Scene.camera.CFrame,
					fieldOfView = Scene.camera.FieldOfView,
					viewportSize = Scene.viewportFrame.AbsoluteSize
				}
				
				if config.viewportSize ~= ViewportSize then
					ViewportSize = config.viewportSize
					Flag1 = true
				end
				if not IsClosingRef.current then
					local EvaluateResult = ItemVisibilityModule.evaluate(ItemAnchors, config, RaycastCheck)
					local List = {}
					
					for _, value in EvaluateResult do
						if value.weight > CalloutScoringModule.PIN_WEIGHT then
							local RankingByIdEntry = RankingById[value.itemId]
							table.insert(List, {
								id = value.itemId,
								position = value.position,
								priority = (if RankingByIdEntry then CalloutScoringModule.score(value.weight, RankingByIdEntry.statusKind, CoverageById[value.itemId] or 1, RankingByIdEntry.priceRank) else 0) + (if value.itemId == FocusedIdRef.current then 2000000 elseif UseRefResult.current[value.itemId] then 1000000 else 0)
							})
						end
					end
					local ResolveResult = PinSeparationModule.resolve(List, {
						minDistance = 20,
						hysteresis = 4,
						previouslyHidden = UseRefResult4.current
					})
					UseRefResult4.current = ResolveResult
					local Current2 = FocusedIdRef.current
					local t = {}
					
					for _, value1 in EvaluateResult do
						t[value1.itemId] = {
							position = value1.position,
							opacity = if ResolveResult[value1.itemId] then 0 else EasingModule.smoothstep(CalloutScoringModule.PIN_WEIGHT, 0.55, value1.weight),
							isFocused = value1.itemId == Current2
						}
					end
					if not PinSeparationModule.pinStatesEqual(t, Value) then
						Value = t
						UseBindingResult2(t)
					end
					if UseRefResult6.current then
						UseRefResult6.current = false
						Flag1 = true
					end
					if Current1:isSettled() then
						Total += DeltaTime
						Total2 -= DeltaTime
						
						if UseRefResult2.current and not Flag1 and Total2 <= 0 then
							Total2 = 0.2
							local List1 = {}
							
							for Id, value2 in t do
								if value2.opacity > 0 then
									table.insert(List1, { id = Id, x = value2.position.X, y = value2.position.Y })
								end
							end
							local List11 = {}
							
							for _, value3 in UseRefResult5.current do
								if value3.id ~= FocusedIdRef.current then
									local Entry = t[value3.id]
									local Copy = table.clone(value3)
									
									if Entry then
										Copy.anchorX = Entry.position.X
										Copy.anchorY = Entry.position.Y
									end
									table.insert(List11, Copy)
								end
							end
							if #CalloutLayoutModule.findProblems(List11, List1) > 0 then
								Flag1 = true
								Total = 0.14
								Total2 = 0.5
							end
						end
						if WasThrownRef.current then
							WasThrownRef.current = false
							local NormalizeAngleResult: number = AvatarSpinPhysicsModule.normalizeAngle(Current1.angle)
							
							if math.abs(NormalizeAngleResult - math.round(NormalizeAngleResult / 90) * 90) < AvatarSpinPhysicsModule.SNAP_TOLERANCE_DEGREES then
								SnapHapticOverride1()
							end
						end
						if not Flag and not DragRef.current and not GetInspectAvatarSpinIntroStoreModule(false).getHasDragged(false) then
							Total1 += DeltaTime
							
							if Total1 >= 1.5 then
								Flag = true
								SetShowHintFunction(true)
							end
						end
						if Flag1 and Total >= 0.14 then
							Flag1 = false
							UseRefResult2.current = true
							local UseResultResult = UseResult(EvaluateResult, config, Character)
							UseRefResult5.current = UseResultResult
							UseStateResult2(UseResultResult)
							UseStateResult2_1(true)
							local CurrentFunction: (any) -> () = UseRefResult7.current
							
							if not UseRefResult3.current and #UseResultResult > 0 then
								UseRefResult3.current = true
								
								if CurrentFunction then
									CurrentFunction(UseResultResult)
								end
							end
						end
						return
					else
						Total = 0
						Total1 = 0
						Flag1 = true
						UseRefResult3.current = false
						
						if UseRefResult2.current then
							UseRefResult2.current = false
							UseStateResult2_1(false)
						end
						return
					end
				elseif Value ~= Frozen then
					Value = Frozen
					UseBindingResult2(Frozen)
				end
			end)
			
			return function()
				-- upvalues: RunService (upval), Text (copy), Object (ref)
				RunService:UnbindFromRenderStep(Text)
				
				if Object then
					Object:Destroy()
				end
			end
		else
			return nil
		end
	end, {
		Scene, ItemAnchors, RankingById, CoverageById, UseResult, RunService,
		UseBindingResult, UseBindingResult2, SnapHapticOverride, SetShowHintFunction
	})
	
	return {
		placements = UseStateResult,
		areCalloutsShown = UseStateResult1,
		pinStates = UseBindingResult,
		revealedRef = UseRefResult2,
		placementsRef = UseRefResult5
	}
end