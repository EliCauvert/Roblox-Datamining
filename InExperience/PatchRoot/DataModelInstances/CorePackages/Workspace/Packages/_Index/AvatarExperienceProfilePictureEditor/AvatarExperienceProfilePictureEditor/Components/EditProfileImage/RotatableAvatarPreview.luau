-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AvatarViewportModule = require(Parent.AvatarViewport)
local ApplyCloseupPreviewPoseModule = require(AvatarExperienceProfilePictureEditor.Shared.applyCloseupPreviewPose)
local FrameCloseupPreviewCameraModule = require(AvatarExperienceProfilePictureEditor.Shared.frameCloseupPreviewCamera)
local PreviewCutoutOverlayModule = require(script.Parent.PreviewCutoutOverlay)
local ProfilePictureCameraControlBarModule = require(script.Parent.ProfilePictureCameraControlBar)
local UseRotatableAvatarPreviewViewModelModule = require(script.Parent.useRotatableAvatarPreviewViewModel)
local FFlagEditProfileImageCameraControlBarModule = require(AvatarExperienceProfilePictureEditor.Flags.FFlagEditProfileImageCameraControlBar)
local FFlagEditProfileImageRigTypeOverride = require(Parent.SharedFlags).FFlagEditProfileImageRigTypeOverride
local View = FoundationModule.View
local Loading = FoundationModule.Loading
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local CameraMath = AvatarViewportModule.CameraMath
local UseRotatableOrbitViewportFunction = AvatarViewportModule.useRotatableOrbitViewport
local AvatarViewportScene = AvatarViewportModule.AvatarViewportScene
local ViewportInteractionOverlay = AvatarViewportModule.ViewportInteractionOverlay

local function stopAnimatorTracks(Animator) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	if not Animator then return end
	for _, PlayingAnimationTrack in Animator:GetPlayingAnimationTracks() do
		PlayingAnimationTrack:Stop(0)
	end
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), CameraMath (copy), FFlagEditProfileImageCameraControlBarModule (copy), UseRotatableAvatarPreviewViewModelModule (copy), ReactModule (copy), FrameCloseupPreviewCameraModule (copy), FFlagEditProfileImageRigTypeOverride (copy), AvatarViewportModule (copy), UseRotatableOrbitViewportFunction (copy), ApplyCloseupPreviewPoseModule (copy), View (copy), AvatarViewportScene (copy), PreviewCutoutOverlayModule (copy), Loading (copy), IconSize (copy), ProfilePictureCameraControlBarModule (copy), ViewportInteractionOverlay (copy), stopAnimatorTracks (copy)
	local UseTokensResult = UseTokensFunction()
	local CutoutSize = p1.cutoutSize
	local Width = p1.width
	local Height = p1.height
	local CutoutTopOffset = p1.cutoutTopOffset
	local ClampDistanceScaleResult = CameraMath.clampDistanceScale(p1.distanceScale)
	local UseRotatableAvatarPreviewViewModelModuleResult = if FFlagEditProfileImageCameraControlBarModule then UseRotatableAvatarPreviewViewModelModule({
		isDisabled = p1.isCameraControlBarDisabled,
		distanceScale = ClampDistanceScaleResult,
		committedYRotDeg = p1.committedYRotDeg,
		onDistanceScaleChanged = p1.onDistanceScaleChanged,
		onYRotDegChanged = p1.onYRotDegChanged
	}) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Height (copy), CutoutTopOffset (copy), CutoutSize (copy)
		return {
			viewportHeight = Height,
			cutoutTopOffset = CutoutTopOffset,
			cutoutDiameter = CutoutSize
		}
	end, { Height, CutoutTopOffset, CutoutSize })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FrameCloseupPreviewCameraModule (upval), UseMemoResult (copy)
		return function(p2)
			-- upvalues: FrameCloseupPreviewCameraModule (upval), UseMemoResult (upval)
			return FrameCloseupPreviewCameraModule({
				character = p2.character,
				yRotDeg = p2.yRotDeg,
				distanceScale = p2.distanceScale,
				layout = UseMemoResult,
				fieldOfViewDeg = p2.config.fieldOfViewDeg,
				fieldOfViewForDistanceScaleDeg = p2.config.fieldOfViewForDistanceScaleDeg
			})
		end
	end, { UseMemoResult })
	local UseRefResult = ReactModule.useRef(0)
	local UseRotatableOrbitViewportResult = UseRotatableOrbitViewportFunction({
		gamepadActionName = "EditProfileRotatableAvatarPreviewOrbit",
		modelSource = ReactModule.useMemo(function()
			-- upvalues: FFlagEditProfileImageRigTypeOverride (upval), p1 (copy), AvatarViewportModule (upval)
			if FFlagEditProfileImageRigTypeOverride and p1.rigTypeOverride then
				return AvatarViewportModule.ModelSources.fromUserIdWithRigType(p1.userId, p1.rigTypeOverride)
			else
				return AvatarViewportModule.ModelSources.fromUserId(p1.userId)
			end
		end, {
			p1.userId,
			if FFlagEditProfileImageRigTypeOverride then p1.rigTypeOverride or false else nil
		}),
		distanceScale = ClampDistanceScaleResult,
		fieldOfViewDeg = p1.fieldOfViewDeg,
		fieldOfViewForDistanceScaleDeg = p1.fieldOfViewForDistanceScaleDeg,
		committedYRotDeg = p1.committedYRotDeg,
		onYRotDegChanged = p1.onYRotDegChanged,
		onDistanceScaleChanged = p1.onDistanceScaleChanged,
		layout = UseMemoResult,
		frameCloseupPreviewCamera = UseMemoResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRotatableOrbitViewportResult (copy), UseRefResult (copy), p1 (copy), ApplyCloseupPreviewPoseModule (upval), stopAnimatorTracks (upval)
		if not UseRotatableOrbitViewportResult.modelLoader.isReady or not UseRotatableOrbitViewportResult.modelLoader.model then return end
		UseRefResult.current += 1
		local Current = UseRefResult.current
		local Model = UseRotatableOrbitViewportResult.modelLoader.model
		local EmoteAssetId = p1.emoteAssetId
		task.spawn(function()
			-- upvalues: Model (copy), ApplyCloseupPreviewPoseModule (upval), EmoteAssetId (copy), UseRefResult (upval), Current (copy), UseRotatableOrbitViewportResult (upval), stopAnimatorTracks (upval)
			local Humanoid = Model:FindFirstChildOfClass("Humanoid")
			local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
			stopAnimatorTracks(Animator)
			ApplyCloseupPreviewPoseModule(Model, EmoteAssetId)
			
			if UseRefResult.current == Current then
				UseRotatableOrbitViewportResult.frameCamera({ tween = true })
			end
		end)
		
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current += 1
		end
	end, {
		p1.emoteAssetId,
		UseRotatableOrbitViewportResult.modelLoader.isReady,
		UseRotatableOrbitViewportResult.modelLoader.model,
		UseRotatableOrbitViewportResult.frameCamera
	})
	local Surface300 = UseTokensResult.Color.Surface.Surface_300
	
	return ReactModule.createElement(View, {
		Size = if p1.fillContainer then UDim2.fromScale(1, 1) else UDim2.fromOffset(Width, Height),
		backgroundStyle = Surface300
	}, {
		Viewport = ReactModule.createElement(AvatarViewportScene, {
			size = UDim2.fromScale(1, 1),
			backgroundColor3 = Surface300.Color3,
			backgroundTransparency = Surface300.Transparency or 0,
			refs = UseRotatableOrbitViewportResult.refs
		}),
		CutoutOverlay = ReactModule.createElement(PreviewCutoutOverlayModule, {
			width = Width,
			height = Height,
			cutoutSize = CutoutSize,
			cutoutTopOffset = CutoutTopOffset,
			frameImage = p1.frameImage
		}),
		LoadingSpinner = if UseRotatableOrbitViewportResult.modelLoader.isLoading then ReactModule.createElement(View, {
			tag = "align-x-center align-y-center size-full",
			ZIndex = 5
		}, {
			Spinner = ReactModule.createElement(Loading, { size = IconSize.Large })
		}) else nil,
		CameraControlBar = if UseRotatableAvatarPreviewViewModelModuleResult and UseRotatableAvatarPreviewViewModelModuleResult.showCameraControlBar then ReactModule.createElement(ProfilePictureCameraControlBarModule, {
			zIndex = 6,
			topOffset = CutoutTopOffset,
			onZoomIn = UseRotatableAvatarPreviewViewModelModuleResult.onZoomIn,
			onZoomOut = UseRotatableAvatarPreviewViewModelModuleResult.onZoomOut,
			onRotateLeft = UseRotatableAvatarPreviewViewModelModuleResult.onRotateLeft,
			onRotateRight = UseRotatableAvatarPreviewViewModelModuleResult.onRotateRight
		}) else nil,
		InteractionOverlay = ReactModule.createElement(ViewportInteractionOverlay, {
			name = "InteractionOverlay",
			zIndex = 5,
			size = UDim2.fromOffset(CutoutSize, CutoutSize),
			position = UDim2.fromOffset(math.max(0, (math.floor((Width - CutoutSize) / 2 + 0.5))), CutoutTopOffset),
			inputHandlers = UseRotatableOrbitViewportResult.inputHandlers
		})
	})
end