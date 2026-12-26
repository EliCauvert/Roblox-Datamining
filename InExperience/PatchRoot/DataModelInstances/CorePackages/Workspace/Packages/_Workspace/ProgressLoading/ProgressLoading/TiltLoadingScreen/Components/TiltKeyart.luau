-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local View = FoundationModule.View
local Image = FoundationModule.Image
local Skeleton = FoundationModule.Skeleton
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ConstantsModule = require(TiltLoadingScreen.Constants)
local FFlagLoadingScreenMilestones = require(Parent1.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenCompactLandscapeKeyartModule = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local TiltDegrees = ConstantsModule.KEYART.TILT_DEGREES
local _ = require(TiltLoadingScreen.Types)
local Data = {
	rotation = ReactModule.createBinding(TiltDegrees),
	sizeScale = ReactModule.createBinding(1),
	coverTransparency = ReactModule.createBinding(1)
}
local Data1 = {
	rotation = ReactModule.createBinding(-TiltDegrees),
	sizeScale = ReactModule.createBinding(1),
	groupTransparency = ReactModule.createBinding(0)
}

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Data (copy), Data1 (copy), FFlagTiltLoadingScreenCompactLandscapeKeyartModule (copy), TiltDegrees (copy), FFlagLoadingScreenMilestones (copy), View (copy), Skeleton (copy), Image (copy)
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local Keyart = p1.keyart or Data
	local Frame = p1.frame or Data1
	local XOffset = (if FFlagTiltLoadingScreenCompactLandscapeKeyartModule and p1.compact then UseTokensResult.Size.Size_1800 else UseTokensResult.Size.Size_2400) * 2
	local XOffsetRatio = XOffset / (math.cos((math.rad(TiltDegrees))) + math.sin((math.rad(TiltDegrees))))
	local UseResult = ReactModule.useCallback(function(AssetFetchStatus)
		-- upvalues: UseStateResult2 (copy)
		if AssetFetchStatus == Enum.AssetFetchStatus.Success then
			UseStateResult2(true)
		end
	end, {})
	
	if FFlagLoadingScreenMilestones then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseStateResult (copy)
			local OnThumbnailLoadedFunction: (any) -> () = p1.onThumbnailLoaded
			
			if not OnThumbnailLoadedFunction then return end
			if UseStateResult and p1.thumbnailUrl ~= "" then
				OnThumbnailLoadedFunction(p1.thumbnailUrl)
			end
			return function()
				-- upvalues: OnThumbnailLoadedFunction (copy)
				OnThumbnailLoadedFunction(nil)
			end
		end, { UseStateResult, p1.thumbnailUrl, p1.onThumbnailLoaded })
	end
	return ReactModule.createElement(View, {
		testId = "tilt-keyart",
		Size = UDim2.fromOffset(XOffset, XOffset)
	}, {
		Square = ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center stroke-standard stroke-system-neutral",
			testId = "tilt-keyart-frame",
			ZIndex = 1,
			Size = Frame.sizeScale:map(function(Scale): UDim2
				-- upvalues: XOffsetRatio (copy)
				return UDim2.fromOffset(XOffsetRatio * Scale, XOffsetRatio * Scale)
			end),
			Rotation = Frame.rotation,
			GroupTransparency = Frame.groupTransparency,
			Visible = Frame.groupTransparency:map(function(A: number): boolean
				return A < 1
			end)
		}),
		Keyart = ReactModule.createElement(View, {
			tag = "position-center-center anchor-center-center",
			testId = "tilt-keyart-card",
			ZIndex = 2,
			Size = Keyart.sizeScale:map(function(Scale): UDim2
				-- upvalues: XOffsetRatio (copy)
				return UDim2.fromOffset(XOffsetRatio * Scale, XOffsetRatio * Scale)
			end),
			Rotation = Keyart.rotation
		}, {
			ThumbnailSkeleton = if UseStateResult then nil else ReactModule.createElement(Skeleton, {
				tag = "size-full",
				ZIndex = 1,
				testId = "tilt-keyart-skeleton"
			}),
			Thumbnail = if p1.thumbnailUrl == "" then nil else ReactModule.createElement(Image, {
				tag = "size-full radius-small",
				ZIndex = 2,
				testId = "tilt-keyart-thumbnail",
				Image = p1.thumbnailUrl,
				ScaleType = Enum.ScaleType.Crop,
				ImageTransparency = if UseStateResult then 0 else 1,
				onLoaded = UseResult
			}),
			RevealCover = ReactModule.createElement(View, {
				tag = "size-full",
				ZIndex = 3,
				backgroundStyle = Keyart.coverTransparency:map(function(Transparency)
					-- upvalues: UseTokensResult (copy)
					return {
						Color3 = UseTokensResult.Color.Extended.Black.Black_100.Color3,
						Transparency = Transparency
					}
				end)
			})
		})
	})
end)