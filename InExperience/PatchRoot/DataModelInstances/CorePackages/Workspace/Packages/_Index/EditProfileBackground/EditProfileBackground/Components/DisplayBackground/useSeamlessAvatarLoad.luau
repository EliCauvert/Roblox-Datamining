local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local PromiseModule = require(Parent.Promise)
local ErrorTypes = require(EditProfileBackground.Analytics).ErrorTypes
local AvatarModelPrefetchModule = require(EditProfileBackground.Common.AvatarModelPrefetch)
local AvatarSceneModule = require(EditProfileBackground.Common.AvatarScene)
local GetCharacterAppearanceInfoAsyncModule = require(EditProfileBackground.Common.getCharacterAppearanceInfoAsync)
local FFlagProfileAvatarLoadTelemetry = require(Parent.SharedFlags).FFlagProfileAvatarLoadTelemetry
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local InsertService = game:GetService("InsertService")

return function(p1)
	-- upvalues: ReactModule (copy), FFlagProfileAvatarLoadTelemetry (copy), FFlagProfileAvatarStandInBodyShape (copy), AvatarModelPrefetchModule (copy), PromiseModule (copy), GetCharacterAppearanceInfoAsyncModule (copy), CryoModule (copy), InsertService (copy), ErrorTypes (copy), AvatarSceneModule (copy), FFlagProfileInspectAvatarSpin (copy), FFlagProfileInspectAvatarShopChip (copy)
	local UserId = p1.userId
	local LocalUserId = p1.localUserId
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UserId (copy), p1 (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), FFlagProfileAvatarLoadTelemetry (upval), FFlagProfileAvatarStandInBodyShape (upval), AvatarModelPrefetchModule (upval), PromiseModule (upval), GetCharacterAppearanceInfoAsyncModule (upval), CryoModule (upval), InsertService (upval), ErrorTypes (upval), LocalUserId (copy), AvatarSceneModule (upval), FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval)
		if UserId then
			local WorldModelRef = p1.worldModelRef
			local CameraRef = p1.cameraRef
			local ViewportFrameRef = p1.viewportFrameRef
			local CharacterRef = p1.characterRef
			local Flag = false
			local Current = nil
			local ClockTime = os.clock()
			UseStateResult2(true)
			UseStateResult2_1(false)
			
			local function _(Succeeded, CompositionTimedOut)
				-- upvalues: p1 (upval), FFlagProfileAvatarLoadTelemetry (upval), ClockTime (copy)
				local OnAvatarLoadFinishedFunction: (any) -> () = p1.onAvatarLoadFinished
				
				if FFlagProfileAvatarLoadTelemetry and OnAvatarLoadFinishedFunction then
					OnAvatarLoadFinishedFunction({
						succeeded = Succeeded,
						loadTimeMs = (os.clock() - ClockTime) * 1000,
						compositionTimedOut = CompositionTimedOut
					})
				end
			end
			
			task.defer(function()
				-- upvalues: Flag (ref), FFlagProfileAvatarStandInBodyShape (upval), AvatarModelPrefetchModule (upval), UserId (upval), PromiseModule (upval), GetCharacterAppearanceInfoAsyncModule (upval), CryoModule (upval), InsertService (upval), p1 (upval), ErrorTypes (upval), UseStateResult2_1 (upval), UseStateResult2 (upval), FFlagProfileAvatarLoadTelemetry (upval), ClockTime (copy), LocalUserId (upval), Current (ref), WorldModelRef (copy), CharacterRef (copy), AvatarSceneModule (upval), CameraRef (copy), FFlagProfileInspectAvatarSpin (upval), FFlagProfileInspectAvatarShopChip (upval), ViewportFrameRef (copy)
				if Flag then return end
				local Promise = (if FFlagProfileAvatarStandInBodyShape then AvatarModelPrefetchModule.getAppearanceInfo(UserId) else PromiseModule.new(function(Callback: (any) -> ())
					-- upvalues: GetCharacterAppearanceInfoAsyncModule (upval), UserId (upval)
					local Success, Result = pcall(GetCharacterAppearanceInfoAsyncModule, UserId)
					Callback(if Success then Result else nil)
				end)):andThen(function(Result)
					-- upvalues: Flag (upval), CryoModule (upval), PromiseModule (upval), InsertService (upval)
					if Flag or not Result or not Result.assets then
						return nil
					end
					local Where = CryoModule.List.findWhere(Result.assets, function(p2): boolean
						return p2.assetType.name == "Gear"
					end)
					
					if Where then
						local Asset = Result.assets[Where]
						
						return PromiseModule.new(function(Callback: (any) -> ())
							-- upvalues: InsertService (upval), Asset (copy), Result (copy)
							local Success, Result1 = pcall(function()
								-- upvalues: InsertService (upval), Asset (upval)
								return InsertService:LoadAsset(Asset.id):FindFirstChildOfClass("Tool")
							end)
							Callback(if Success and Result1 and Result1:IsA("Tool") then { tool = Result1, bodyType = Result.playerAvatarType } else nil)
						end)
					else
						return nil
					end
				end)
				local v1, Object = AvatarModelPrefetchModule.get(UserId):await()
				
				if Flag then return end
				if v1 then
					if LocalUserId and tonumber(LocalUserId) == UserId then
						AvatarModelPrefetchModule.clear(UserId)
					end
					local Character = Object:Clone()
					Current = Character
					Character.Name = "Character"
					local Flag1 = false
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
					local RaceResult = if Humanoid then PromiseModule.race({
						PromiseModule.fromEvent(Humanoid.ClusterCompositionFinished),
						PromiseModule.delay(3):andThen(function()
							-- upvalues: Flag1 (ref)
							Flag1 = true
						end)
					}) else PromiseModule.resolve()
					Character.Parent = WorldModelRef.current
					CharacterRef.current = Character
					AvatarSceneModule.place(Character, CameraRef.current, p1.cameraDistanceScale)
					
					local function _()
						-- upvalues: p1 (upval), ErrorTypes (upval)
						local Analytics = p1.analytics
						
						if Analytics then
							Analytics.fireAnalyticsEvent("EditProfileBackgroundFailure", { errorType = ErrorTypes.CharacterAnimationFailed })
						end
					end
					
					local v2 = nil
					local AssetId = nil
					
					if p1.shouldAnimate then
						local Success, Result, Result3 = pcall(function()
							-- upvalues: AvatarSceneModule (upval), Character (copy)
							return AvatarSceneModule.playIdle(Character), AvatarSceneModule.getEquippedEmoteAssetId(Character)
						end)
						
						if Success and Result then
							v2 = Result
							AssetId = Result3
						else
							local Analytics = p1.analytics
							
							if Analytics then
								Analytics.fireAnalyticsEvent("EditProfileBackgroundFailure", { errorType = ErrorTypes.CharacterAnimationFailed })
							end
						end
					end
					local NewPromise = if AssetId then PromiseModule.new(function(Callback: (any) -> ())
						-- upvalues: InsertService (upval), AssetId (ref)
						local Success, Result = pcall(function()
							-- upvalues: InsertService (upval), AssetId (upval)
							return InsertService:LoadAsset(AssetId):FindFirstChildOfClass("Animation")
						end)
						Callback(if Success then Result else nil)
					end) else PromiseModule.resolve(nil)
					Promise:andThen(function(Result)
						-- upvalues: Flag (upval), p1 (upval), Character (copy)
						if Flag or not Result then return end
						if Result.bodyType == "R15" then
							p1.equipGearR15(Character, Result.tool)
							
							return
						end
						if Result.bodyType == "R6" then
							p1.equipGearR6(Character, Result.tool)
						end
					end)
					RaceResult:await()
					
					if Flag then return end
					AvatarSceneModule.place(Character, CameraRef.current, p1.cameraDistanceScale)
					UseStateResult2(false)
					local CompositionTimedOut: boolean = Flag1
					local OnAvatarLoadFinishedFunction1: (any) -> () = p1.onAvatarLoadFinished
					
					if FFlagProfileAvatarLoadTelemetry and OnAvatarLoadFinishedFunction1 then
						OnAvatarLoadFinishedFunction1({
							succeeded = true,
							loadTimeMs = (os.clock() - ClockTime) * 1000,
							compositionTimedOut = CompositionTimedOut
						})
					end
					if FFlagProfileInspectAvatarSpin or FFlagProfileInspectAvatarShopChip then
						local OnSceneReadyFunction: (any) -> () = p1.onSceneReady
						
						if OnSceneReadyFunction and CameraRef.current and ViewportFrameRef.current and WorldModelRef.current then
							OnSceneReadyFunction({
								character = Character,
								camera = CameraRef.current,
								viewportFrame = ViewportFrameRef.current,
								worldModel = WorldModelRef.current
							})
						end
					end
					NewPromise:andThen(function(Result)
						-- upvalues: Flag (upval), AvatarSceneModule (upval), Character (copy), v2 (ref), p1 (upval), ErrorTypes (upval)
						if Flag or not Result then return end
						if not pcall(AvatarSceneModule.playEmote, Character, Result, v2) then
							local Analytics = p1.analytics
							
							if Analytics then
								Analytics.fireAnalyticsEvent("EditProfileBackgroundFailure", { errorType = ErrorTypes.CharacterAnimationFailed })
							end
						end
					end)
					
					return
				else
					local Analytics = p1.analytics
					
					if Analytics then
						Analytics.fireAnalyticsEvent("EditProfileBackgroundFailure", { errorType = ErrorTypes.CharacterModelCreationFailed })
					end
					UseStateResult2_1(true)
					UseStateResult2(false)
					local OnAvatarLoadFinishedFunction: (any) -> () = p1.onAvatarLoadFinished
					
					if FFlagProfileAvatarLoadTelemetry and OnAvatarLoadFinishedFunction then
						OnAvatarLoadFinishedFunction({
							succeeded = false,
							compositionTimedOut = nil,
							loadTimeMs = (os.clock() - ClockTime) * 1000
						})
					end
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), Current (ref), CharacterRef (copy)
				Flag = true
				
				if Current then
					Current:Destroy()
					
					if CharacterRef.current == Current then
						CharacterRef.current = nil
					end
				end
			end
		else
			return nil
		end
	end, { UserId, p1.cameraDistanceScale, LocalUserId })
	
	return { isLoading = UseStateResult, hasFailed = UseStateResult1 }
end