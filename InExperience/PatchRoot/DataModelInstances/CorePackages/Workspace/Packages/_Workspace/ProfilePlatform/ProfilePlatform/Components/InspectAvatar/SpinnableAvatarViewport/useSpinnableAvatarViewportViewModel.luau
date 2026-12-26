-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.EditProfileBackground)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(ProfilePlatform.Common.Types)
local InspectAvatarUtilsModule = require(script.Parent.Parent.InspectAvatarUtils)
local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysicsModule = require(AvatarSpin.AvatarSpinPhysics)
local CalloutItemInfoModule = require(AvatarSpin.CalloutItemInfo)
local _ = require(AvatarSpin.CalloutLayout)
local CalloutScoringModule = require(AvatarSpin.CalloutScoring)
local ItemAnchorsModule = require(AvatarSpin.ItemAnchors)
local AnchorSurfaceSnapModule = require(AvatarSpin.AnchorSurfaceSnap)
local GetInspectAvatarSpinIntroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)
local TapTargetsModule = require(AvatarSpin.TapTargets)
local _ = require(script.Parent.SpinnableAvatarViewportView)
local UseSpinDragInputModule = require(script.Parent.useSpinDragInput)
local UseSpinRenderLoopModule = require(script.Parent.useSpinRenderLoop)
local _ = require(script.Parent.Types)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local IsItemPurchasableFunction = InspectAvatarUtilsModule.isItemPurchasable
local GetEffectivePriceFunction = InspectAvatarUtilsModule.getEffectivePrice
local GetStatusKindFunction = CalloutItemInfoModule.getStatusKind
local GetCurrentPriceLineFunction = CalloutItemInfoModule.getCurrentPriceLine

local function yawFacingCamera(Normal): number --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	return (math.deg((math.atan2(Normal.X, -Normal.Z))))
end

local T = {}

for i, PriceStatusLocalizationKey in require(script.Parent.Parent.ItemDisplayHelpers).PRICE_STATUS_LOCALIZATION_KEYS do
	T[i] = PriceStatusLocalizationKey
end
return function(p1)
	-- upvalues: RunService (copy), UserInputService (copy), UsePreferencesFunction (copy), ReactModule (copy), UseTokensFunction (copy), UseLocalizationFunction (copy), T (copy), ItemAnchorsModule (copy), AnchorSurfaceSnapModule (copy), GetEffectivePriceFunction (copy), CalloutScoringModule (copy), GetStatusKindFunction (copy), AvatarSpinPhysicsModule (copy), GetInspectAvatarSpinIntroStoreModule (copy), UseSpinRenderLoopModule (copy), TapTargetsModule (copy), UseSpinDragInputModule (copy), GetCurrentPriceLineFunction (copy), IsItemPurchasableFunction (copy), yawFacingCamera (copy)
	local ServiceOverrides = p1.serviceOverrides
	local RunService1 = if ServiceOverrides and ServiceOverrides.runService then ServiceOverrides.runService else RunService
	local UserInputService1 = if ServiceOverrides and ServiceOverrides.userInputService then ServiceOverrides.userInputService else UserInputService
	local Clock = if ServiceOverrides and ServiceOverrides.clock then ServiceOverrides.clock else os.clock
	local PlaySnapHaptic = if ServiceOverrides then ServiceOverrides.playSnapHaptic else nil
	local IsReducedMotion = UsePreferencesFunction().reducedMotion == true
	local UseRefResult = ReactModule.useRef(IsReducedMotion)
	UseRefResult.current = IsReducedMotion
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		buy = "Feature.Catalog.Action.Buy",
		rotate = "Feature.Avatar.Action.Rotate"
	})
	local UseLocalizationResult1 = UseLocalizationFunction(T)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(CFrame.new())
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseRefResult5 = ReactModule.useRef(nil)
	UseRefResult5.current = UseStateResult3
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		for _, DisplayItem in p1.displayItems do
			if DisplayItem.id then
				T[DisplayItem.id] = DisplayItem
			end
		end
		return T
	end, { p1.displayItems })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		for i, DisplayItem in p1.displayItems do
			if DisplayItem.id then
				T[DisplayItem.id] = i
			end
		end
		return T
	end, { p1.displayItems })
	local FindAccessory = if ServiceOverrides then ServiceOverrides.findAccessory else nil
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), ItemAnchorsModule (upval), p1 (copy), FindAccessory (copy), AnchorSurfaceSnapModule (upval)
		if UseStateResult then
			return AnchorSurfaceSnapModule.snap(UseStateResult.worldModel, ItemAnchorsModule.resolve(UseStateResult.character, p1.displayItems, FindAccessory), UseStateResult.character:GetPivot(), UseStateResult.camera.CFrame.Position)
		else
			return {}
		end
	end, { UseStateResult, p1.displayItems, FindAccessory })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), GetEffectivePriceFunction (upval), CalloutScoringModule (upval), GetStatusKindFunction (upval)
		local T = {}
		
		for i, Value in UseMemoResult do
			T[i] = GetEffectivePriceFunction(Value)
		end
		local PriceRanksResult = CalloutScoringModule.priceRanks(T)
		local T1 = {}
		
		for i1, Value1 in UseMemoResult do
			T1[i1] = {
				statusKind = GetStatusKindFunction(Value1),
				priceRank = PriceRanksResult[i1]
			}
		end
		return T1
	end, { UseMemoResult })
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (copy), CalloutScoringModule (upval)
		local ViewCoverageResults = {}
		
		for _, Value in UseMemoResult2 do
			ViewCoverageResults[Value.itemId] = CalloutScoringModule.viewCoverage(Value.anchors)
		end
		return ViewCoverageResults
	end, { UseMemoResult2 })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (copy)
		local ItemIds = {}
		
		for _, Value in UseMemoResult2 do
			table.insert(ItemIds, Value.itemId)
		end
		return ItemIds
	end, { UseMemoResult2 })
	local IsIsClosing = p1.isClosing == true
	local UseRefResult6 = ReactModule.useRef(IsIsClosing)
	UseRefResult6.current = IsIsClosing
	local UserId = p1.userId
	local UseRefResult7 = ReactModule.useRef(UserId)
	UseRefResult7.current = UserId
	local UseRefResult8 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult7 (copy), UserId (copy), UseRefResult8 (copy), UseRefResult3 (copy), AvatarSpinPhysicsModule (upval), UseRefResult (copy), UseRefResult6 (copy), GetInspectAvatarSpinIntroStoreModule (upval), UseRefResult2 (copy), UseStateResult2 (copy)
		if UseRefResult7.current ~= UserId or UseRefResult8.current == Current then return end
		UseRefResult8.current = Current
		UseRefResult3.current = Current.character:GetPivot()
		local NewAvatarSpinPhysics = AvatarSpinPhysicsModule.new()
		
		if not UseRefResult.current and not UseRefResult6.current and not GetInspectAvatarSpinIntroStoreModule(false).getHasPlayedIntro(false) then
			GetInspectAvatarSpinIntroStoreModule(false).markIntroPlayed()
			NewAvatarSpinPhysics:tweenBy(360, 2.4)
		end
		UseRefResult2.current = NewAvatarSpinPhysics
		UseStateResult2(Current)
	end, { UserId })
	local Scene = p1.scene
	ReactModule.useEffect(function()
		-- upvalues: Scene (copy), UseResult (copy)
		if Scene then
			UseResult(Scene)
		end
	end, { Scene, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: Scene (copy), UseStateResult (copy), UseRefResult3 (copy)
		if Scene and UseStateResult == Scene then
			local Character = Scene.character
			local Current = UseRefResult3.current
			
			return function()
				-- upvalues: Character (copy), Current (copy)
				if Character.Parent then
					Character:PivotTo(Current)
				end
			end
		else
			return nil
		end
	end, { Scene, UseStateResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), IsIsClosing (copy), UseRefResult4 (copy), AvatarSpinPhysicsModule (upval)
		local Current = UseRefResult2.current
		
		if IsIsClosing and Current then
			UseRefResult4.current = nil
			Current:tweenBy(AvatarSpinPhysicsModule.shortestDelta(Current.angle, 0), 0.28)
		end
	end, { IsIsClosing })
	local OnCalloutsShownFunction = p1.onCalloutsShown
	local UseSpinRenderLoopModuleResult = UseSpinRenderLoopModule({
		scene = UseStateResult,
		physicsRef = UseRefResult2,
		baseCFrameRef = UseRefResult3,
		dragRef = UseRefResult4,
		wasThrownRef = UseRefResult1,
		isClosingRef = UseRefResult6,
		focusedId = UseStateResult3,
		focusedIdRef = UseRefResult5,
		itemAnchors = UseMemoResult2,
		rankingById = UseMemoResult3,
		coverageById = UseMemoResult4,
		runService = RunService1,
		snapHapticOverride = PlaySnapHaptic,
		setShowHint = UseStateResult2_1,
		onCalloutsRevealed = ReactModule.useCallback(function(List)
			-- upvalues: OnCalloutsShownFunction (copy), UseMemoResult (copy)
			if not OnCalloutsShownFunction then return end
			local List1 = {}
			
			for _, Value in List do
				local UseMemoResultEntry = UseMemoResult[Value.id]
				
				if UseMemoResultEntry then
					table.insert(List1, UseMemoResultEntry)
				end
			end
			OnCalloutsShownFunction(List1)
		end, { OnCalloutsShownFunction, UseMemoResult })
	})
	local Placements = UseSpinRenderLoopModuleResult.placements
	local PinStates = UseSpinRenderLoopModuleResult.pinStates
	local RevealedRef = UseSpinRenderLoopModuleResult.revealedRef
	local PlacementsRef = UseSpinRenderLoopModuleResult.placementsRef
	local OpenItemDetailsFunction = p1.openItemDetails
	local OnBuyItemFunction = p1.onBuyItem
	local UseResult1 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseMemoResult (copy), UseStateResult2_2 (copy), OpenItemDetailsFunction (copy), UseMemoResult1 (copy)
		local UseMemoResultEntry = UseMemoResult[p2]
		
		if not UseMemoResultEntry then return end
		UseStateResult2_2(p2)
		local ItemType = UseMemoResultEntry.itemType or "Asset"
		
		if p3 then
			OpenItemDetailsFunction(p2, ItemType, UseMemoResult1[p2], p3)
		else
			OpenItemDetailsFunction(p2, ItemType, UseMemoResult1[p2])
		end
	end, { UseMemoResult, UseMemoResult1, OpenItemDetailsFunction })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseResult1 (copy)
		UseResult1(p2, "pin")
	end, { UseResult1 })
	local UseSpinDragInputModuleResult = UseSpinDragInputModule({
		physicsRef = UseRefResult2,
		dragRef = UseRefResult4,
		wasThrownRef = UseRefResult1,
		isClosing = IsIsClosing,
		userInputService = UserInputService1,
		clock = Clock,
		setFocusedId = UseStateResult2_2,
		setShowHint = UseStateResult2_1,
		onTap = ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult (copy), UseStateResult2_2 (copy), RevealedRef (copy), PlacementsRef (copy), TapTargetsModule (upval), PinStates (copy), UseMemoResult2 (copy), UseMemoResult (copy), UseResult1 (copy)
			local Layer = p2.layer
			
			if not UseStateResult or not Layer then
				UseStateResult2_2(nil)
				
				return
			end
			local StartPositionDelta = p2.startPosition - Layer.AbsolutePosition
			
			if TapTargetsModule.isOverPinOrCard(StartPositionDelta, if RevealedRef.current then PlacementsRef.current else {}, PinStates:getValue()) then return end
			local TappedItem = TapTargetsModule.findTappedItem(UseStateResult, UseMemoResult2, StartPositionDelta, PinStates:getValue())
			
			if TappedItem and UseMemoResult[TappedItem] then
				UseResult1(TappedItem)
			else
				UseStateResult2_2(nil)
			end
		end, {
			UseStateResult,
			UseMemoResult2,
			UseMemoResult,
			UseResult1,
			PinStates
		}),
		onSpinStarted = p1.onSpinStarted
	})
	local UseResult3 = ReactModule.useCallback(function(Current): boolean
		-- upvalues: UseRefResult2 (copy), UseMemoResult2 (copy), UseRefResult5 (copy), UseStateResult2_2 (copy), AvatarSpinPhysicsModule (upval), UseRefResult (copy), yawFacingCamera (upval)
		local Current1 = UseRefResult2.current
		local v1 = nil
		
		for _, Value1 in UseMemoResult2 do
			if Value1.itemId == Current then
				v1 = Value1
				break
			end
		end
		if not v1 or not Current1 or UseRefResult5.current == Current then
			return false
		end
		UseStateResult2_2(Current)
		local Angle = Current1.angle
		local Value: number? = nil
		
		for _, Anchor in v1.anchors do
			if Anchor.normal and Anchor.weight >= 0.85 then
				local Normal = Anchor.normal
				local ShortestDeltaResult: number = AvatarSpinPhysicsModule.shortestDelta(Angle, yawFacingCamera(Normal))
				
				if Value == nil or math.abs(ShortestDeltaResult) < math.abs(Value) then
					Value = ShortestDeltaResult
				end
			end
		end
		if Value and AvatarSpinPhysicsModule.SNAP_TOLERANCE_DEGREES < math.abs(Value) then
			Current1:tweenBy(Value, if UseRefResult.current then 0.001 else math.abs(Value) / 360 * 0.7 + 0.3)
		end
		return true
	end, { UseMemoResult2 })
	local ControllerRef = p1.controllerRef
	ReactModule.useEffect(function()
		-- upvalues: ControllerRef (copy), UseResult3 (copy)
		if ControllerRef then
			ControllerRef.current = { focusItem = UseResult3 }
			
			return function()
				-- upvalues: ControllerRef (upval)
				ControllerRef.current = nil
			end
		else
			return nil
		end
	end, { ControllerRef, UseResult3 })
	
	return {
		showScene = Scene == nil,
		height = p1.height,
		userId = p1.userId,
		userThumbnail = p1.userThumbnail,
		onSceneReady = UseResult,
		onInputBegan = UseSpinDragInputModuleResult.onInputBegan,
		pinItemIds = UseMemoResult5,
		pinStates = PinStates,
		pinColor = UseTokensResult.Color.Extended.White.White_100.Color3,
		pinRingColor = UseTokensResult.Color.OverMedia.OverMedia_0.Color3,
		focusColor = UseTokensResult.Color.ActionEmphasis.Background.Color3,
		onPinActivated = UseResult2,
		callouts = ReactModule.useMemo(function()
			-- upvalues: IsIsClosing (copy), Placements (copy), UseMemoResult (copy), GetCurrentPriceLineFunction (upval), UseTokensResult (copy), UseLocalizationResult1 (copy), IsItemPurchasableFunction (upval), UseLocalizationResult (copy), OnBuyItemFunction (copy), UseResult1 (copy), UseStateResult3 (copy)
			local List = {}
			
			if IsIsClosing then
				return List
			end
			for _, Placement in Placements do
				local UseMemoResultEntry = UseMemoResult[Placement.id]
				
				if UseMemoResultEntry then
					local Id = Placement.id
					table.insert(List, {
						id = Id,
						name = UseMemoResultEntry.name or "",
						priceLineContent = GetCurrentPriceLineFunction(UseMemoResultEntry, UseTokensResult, UseLocalizationResult1),
						buyText = if IsItemPurchasableFunction(UseMemoResultEntry) then UseLocalizationResult.buy else nil,
						onBuy = function()
							-- upvalues: OnBuyItemFunction (upval), Id (copy)
							OnBuyItemFunction(Id)
						end,
						onActivated = function()
							-- upvalues: UseResult1 (upval), Id (copy)
							UseResult1(Id, "callout")
						end,
						isFocused = Id == UseStateResult3,
						position = Vector2.new(Placement.x, Placement.y),
						size = Vector2.new(Placement.width, Placement.height),
						attachPoint = Vector2.new(Placement.attachX, Placement.attachY)
					})
				end
			end
			return List
		end, {
			Placements, IsIsClosing, UseStateResult3, UseMemoResult, UseTokensResult,
			UseLocalizationResult1, UseLocalizationResult, OnBuyItemFunction, UseResult1
		}),
		areCalloutsShown = UseSpinRenderLoopModuleResult.areCalloutsShown and not IsIsClosing,
		reduceMotion = IsReducedMotion,
		showHint = UseStateResult1 and not IsIsClosing,
		hintText = UseLocalizationResult.rotate
	}
end