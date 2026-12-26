-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local RunService = game:GetService("RunService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Image = FoundationModule.Image
local _ = require(MomentsCommon.Enums.ReactionSize)
local _ = require(MomentsCommon.Enums.ReactionType)
local AnimationDataModule = require(script.Parent.AnimationData)
local ReactionAnimationModule = require(script.Parent.ReactionAnimation)
local ReactionAssetsModule = require(script.Parent.ReactionAssets)
local T = {}

local function warnMissingAnimation(Key)
	-- upvalues: T (copy)
	if not T[Key] then
		warn(`Reaction animation missing for {Key}`)
		T[Key] = true
	end
end

local function getStaticImageData(ReactionType, Size)
	-- upvalues: ReactionAssetsModule (copy)
	local StaticImageUri = ReactionAssetsModule.getStaticImageUri(ReactionType, Size)
	
	return if StaticImageUri == nil then nil else {
		Image = StaticImageUri,
		ImageRectSize = Vector2.new(0, 0),
		ImageRectOffset = Vector2.new(0, 0)
	}
end

local function setFrame(p1, FrameCount, UseRefResult, Callback: (any) -> (), Callback1: (any) -> ()) --[[ Line: 68 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ReactionAnimationModule (copy)
	local FrameRect = ReactionAnimationModule.getFrameRect(p1, FrameCount)
	UseRefResult.current = FrameRect.frameIndex
	Callback(FrameRect.offset)
	Callback1(FrameRect.size)
end

return ReactModule.memo(ReactModule.forwardRef(function(Frame: Frame, p1)
	-- upvalues: ReactionAssetsModule (copy), AnimationDataModule (copy), ReactModule (copy), getStaticImageData (copy), ReactionAnimationModule (copy), T (copy), RunService (copy), Image (copy), setFrame (copy)
	local AssetKey = ReactionAssetsModule.getAssetKey(Frame.reactionType)
	local AnimationDataModuleResult = if AssetKey == nil then nil else AnimationDataModule(AssetKey)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: getStaticImageData (upval), Frame (copy)
		return (getStaticImageData(Frame.reactionType, Frame.size))
	end, { Frame.reactionType, Frame.size })
	local SizePixels = ReactionAssetsModule.getSizePixels(Frame.size)
	local HasAnimationDataModuleResult: boolean = AssetKey ~= nil and AnimationDataModuleResult ~= nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1 = if Frame.isPlaying == nil then UseStateResult else Frame.isPlaying
	local HasAnimationDataModuleResult1: boolean = UseStateResult1 and HasAnimationDataModuleResult
	local ZeroVector = if UseMemoResult == nil then Vector2.zero else UseMemoResult.ImageRectSize
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(if UseMemoResult == nil then Vector2.zero else UseMemoResult.ImageRectOffset)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(ZeroVector)
	local UseRefResult = ReactModule.useRef(1)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: HasAnimationDataModuleResult1 (copy), AnimationDataModuleResult (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult (copy), UseBindingResult2 (copy), UseBindingResult2_1 (copy), ReactionAnimationModule (upval), UseMemoResult (copy), UseStateResult1 (copy), HasAnimationDataModuleResult (copy), AssetKey (copy), Frame (copy), T (upval), setFrame (upval)
		if HasAnimationDataModuleResult1 and AnimationDataModuleResult ~= nil then
			UseRefResult1.current = 0
			UseRefResult2.current = false
			setFrame(AnimationDataModuleResult, 1, UseRefResult, UseBindingResult2, UseBindingResult2_1)
		elseif UseMemoResult ~= nil then
			UseRefResult1.current = 0
			UseRefResult2.current = false
			UseRefResult.current = 1
			UseBindingResult2(UseMemoResult.ImageRectOffset)
			UseBindingResult2_1(UseMemoResult.ImageRectSize)
		end
		if UseStateResult1 and not HasAnimationDataModuleResult then
			local AssetKey1 = AssetKey or tostring(Frame.reactionType)
			
			if T[AssetKey1] then return end
			warn(`Reaction animation missing for {AssetKey1}`)
			T[AssetKey1] = true
		end
	end, {
		HasAnimationDataModuleResult1, AnimationDataModuleResult, UseMemoResult,
		Frame.reactionType, UseStateResult1, Frame.loop, HasAnimationDataModuleResult,
		AssetKey
	})
	ReactModule.useEffect(function()
		-- upvalues: HasAnimationDataModuleResult1 (copy), AnimationDataModuleResult (copy), RunService (upval), UseRefResult2 (copy), UseRefResult1 (copy), Frame (copy), ReactionAnimationModule (upval), UseRefResult (copy), UseBindingResult2 (copy), UseBindingResult2_1 (copy), UseStateResult2 (copy), setFrame (upval)
		if HasAnimationDataModuleResult1 and AnimationDataModuleResult ~= nil then
			local HeartbeatConnection = RunService.Heartbeat:Connect(function(DeltaTime)
				-- upvalues: UseRefResult2 (upval), UseRefResult1 (upval), Frame (upval), ReactionAnimationModule (upval), AnimationDataModuleResult (upval), UseRefResult (upval), UseBindingResult2 (upval), UseBindingResult2_1 (upval), UseStateResult2 (upval), setFrame (upval)
				if UseRefResult2.current then return end
				UseRefResult1.current += DeltaTime
				
				if not Frame.loop and ReactionAnimationModule.getDurationSeconds(AnimationDataModuleResult) <= UseRefResult1.current then
					setFrame(AnimationDataModuleResult, AnimationDataModuleResult.frameCount, UseRefResult, UseBindingResult2, UseBindingResult2_1)
					UseRefResult2.current = true
					UseStateResult2(false)
					
					return
				end
				local FrameIndex = ReactionAnimationModule.getFrameIndex(AnimationDataModuleResult, UseRefResult1.current, Frame.loop == true)
				
				if FrameIndex ~= UseRefResult.current then
					setFrame(AnimationDataModuleResult, FrameIndex, UseRefResult, UseBindingResult2, UseBindingResult2_1)
				end
			end)
			
			return function()
				-- upvalues: HeartbeatConnection (copy)
				HeartbeatConnection:Disconnect()
			end
		else
			return nil
		end
	end, {
		HasAnimationDataModuleResult1,
		AnimationDataModuleResult,
		Frame.loop
	})
	ReactModule.useImperativeHandle(p1, function()
		-- upvalues: Frame (copy), UseStateResult2 (copy)
		return {
			start = function()
				-- upvalues: Frame (upval), UseStateResult2 (upval)
				if Frame.isPlaying == nil then
					UseStateResult2(true)
				end
			end,
			stop = function()
				-- upvalues: Frame (upval), UseStateResult2 (upval)
				if Frame.isPlaying == nil then
					UseStateResult2(false)
				end
			end
		}
	end, { Frame.isPlaying })
	local AnimatedImageUri = if HasAnimationDataModuleResult1 and AssetKey ~= nil then ReactionAssetsModule.getAnimatedImageUri(AssetKey) elseif UseMemoResult == nil then nil else UseMemoResult.Image
	
	if AnimatedImageUri == nil or SizePixels == nil then
		return nil
	else
		return ReactModule.createElement(Image, {
			BackgroundTransparency = 1,
			AnchorPoint = Frame.AnchorPoint,
			Image = AnimatedImageUri,
			LayoutOrder = Frame.LayoutOrder,
			Position = Frame.Position,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(SizePixels, SizePixels),
			Visible = Frame.Visible,
			ZIndex = Frame.ZIndex,
			scale = Frame.scale,
			imageRect = { offset = UseBindingResult, size = UseBindingResult1 },
			imageStyle = Frame.imageStyle,
			testId = Frame.testId
		})
	end
end))