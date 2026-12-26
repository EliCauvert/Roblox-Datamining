-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.4ms ]]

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
		local T = {}
		local T1 = {}
		local Pins = {}
		local Current = UseRefResult4.current
		
		for _, Value in List do
			if not Current[Value.itemId] then
				if CalloutScoringModule.PIN_WEIGHT < Value.weight then
					table.insert(Pins, {
						id = Value.itemId,
						x = Value.position.X,
						y = Value.position.Y
					})
				end
				local RankingByIdEntry = RankingById[Value.itemId]
				local IsItemIdMatch = Value.itemId == FocusedIdRef.current
				
				if RankingByIdEntry and CalloutScoringModule.isEligible(Value.weight, UseRefResult.current[Value.itemId] == true, IsItemIdMatch) then
					local Data = {
						id = Value.itemId,
						x = Value.position.X,
						y = Value.position.Y,
						score = CalloutScoringModule.score(Value.weight, RankingByIdEntry.statusKind, CoverageById[Value.itemId] or 1, RankingByIdEntry.priceRank)
					}
					local NoIsItemIdMatch: boolean = CalloutScoringModule.isLastResort(RankingByIdEntry.statusKind) and not IsItemIdMatch
					table.insert(if NoIsItemIdMatch then T1 else T, Data)
				end
			end
		end
		local Data = {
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
		local LayoutResult = CalloutLayoutModule.layout(T, Data)
		
		if #LayoutResult == 0 and #T1 > 0 then
			LayoutResult = CalloutLayoutModule.layout(T1, Data)
		end
		local Current1 = {}
		
		for _, Value in LayoutResult do
			Current1[Value.id] = true
			UseRefResult1.current[Value.id] = Value.key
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
			local A = 0.2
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
				-- upvalues: PhysicsRef (upval), Angle (ref), Character (copy), Current (copy), Scene (upval), ViewportSize (ref), Flag1 (ref), IsClosingRef (upval), Value (ref), Frozen (upval), UseBindingResult2 (upval), ItemVisibilityModule (upval), ItemAnchors (upval), RaycastCheck (copy), CalloutScoringModule (upval), RankingById (upval), CoverageById (upval), FocusedIdRef (upval), UseRefResult (upval), PinSeparationModule (upval), UseRefResult4 (upval), EasingModule (upval), UseRefResult6 (upval), Total (ref), Total1 (ref), UseRefResult3 (upval), UseRefResult2 (upval), UseStateResult2_1 (upval), A (ref), UseRefResult5 (upval), CalloutLayoutModule (upval), WasThrownRef (upval), AvatarSpinPhysicsModule (upval), SnapHapticOverride1 (copy), Flag (ref), DragRef (upval), GetInspectAvatarSpinIntroStoreModule (upval), SetShowHintFunction (upval), UseResult (upval), UseStateResult2 (upval), UseRefResult7 (upval)
				local Current1 = PhysicsRef.current
				Current1:update(DeltaTime)
				
				if Current1.angle ~= Angle then
					Angle = Current1.angle
					Character:PivotTo(Current * CFrame.Angles(0, math.rad(Current1.angle), 0))
				end
				local Data = {
					rootCFrame = Character:GetPivot(),
					cameraCFrame = Scene.camera.CFrame,
					fieldOfView = Scene.camera.FieldOfView,
					viewportSize = Scene.viewportFrame.AbsoluteSize
				}
				
				if Data.viewportSize ~= ViewportSize then
					ViewportSize = Data.viewportSize
					Flag1 = true
				end
				if not IsClosingRef.current then
					local EvaluateResult = ItemVisibilityModule.evaluate(ItemAnchors, Data, RaycastCheck)
					local List = {}
					
					for _, Value1 in EvaluateResult do
						if Value1.weight <= CalloutScoringModule.PIN_WEIGHT then continue end
						local RankingByIdEntry = RankingById[Value1.itemId]
						table.insert(List, {
							id = Value1.itemId,
							position = Value1.position,
							priority = (if RankingByIdEntry then CalloutScoringModule.score(Value1.weight, RankingByIdEntry.statusKind, CoverageById[Value1.itemId] or 1, RankingByIdEntry.priceRank) else 0) + (if Value1.itemId == FocusedIdRef.current then 2000000 elseif UseRefResult.current[Value1.itemId] then 1000000 else 0)
						})
					end
					local ResolveResult = PinSeparationModule.resolve(List, {
						minDistance = 20,
						hysteresis = 4,
						previouslyHidden = UseRefResult4.current
					})
					UseRefResult4.current = ResolveResult
					local Current2 = FocusedIdRef.current
					local T = {}
					
					for _, Value2 in EvaluateResult do
						T[Value2.itemId] = {
							position = Value2.position,
							opacity = if ResolveResult[Value2.itemId] then 0 else EasingModule.smoothstep(CalloutScoringModule.PIN_WEIGHT, 0.55, Value2.weight),
							isFocused = Value2.itemId == Current2
						}
					end
					if not PinSeparationModule.pinStatesEqual(T, Value) then
						Value = T
						UseBindingResult2(T)
					end
					if UseRefResult6.current then
						UseRefResult6.current = false
						Flag1 = true
					end
					if Current1:isSettled() then
						Total += DeltaTime
						A -= DeltaTime
						
						if UseRefResult2.current and not Flag1 and A <= 0 then
							A = 0.2
							local List1 = {}
							
							for Id, Value3 in T do
								if Value3.opacity > 0 then
									table.insert(List1, { id = Id, x = Value3.position.X, y = Value3.position.Y })
								end
							end
							local List11 = {}
							
							for _, Value4 in UseRefResult5.current do
								if Value4.id ~= FocusedIdRef.current then
									local Entry = T[Value4.id]
									local Copy = table.clone(Value4)
									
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
								A = 0.5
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
							local UseResultResult = UseResult(EvaluateResult, Data, Character)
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
					else
						Total = 0
						Total1 = 0
						Flag1 = true
						UseRefResult3.current = false
						
						if UseRefResult2.current then
							UseRefResult2.current = false
							UseStateResult2_1(false)
						end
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