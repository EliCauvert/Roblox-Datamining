-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local BuildChatGameCardVideoModule = require(script.Parent.BuildChatGameCardVideo)
local Radius = FoundationModule.Enums.Radius
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: ReactModule (copy), UseTokensFunction (copy), View (copy), BuildChatGameCardVideoModule (copy), Skeleton (copy), Radius (copy)
	local TestId = p1.testId or "BuildChatGameCard"
	local VideoAssetId = p1.videoAssetId
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseTokensResult = UseTokensFunction()
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy)
		if not p1.shouldLoadVideo then
			UseStateResult2(false)
		end
	end, { p1.shouldLoadVideo })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local HasVideoAssetId: boolean = p1.shouldLoadVideo and VideoAssetId ~= nil
	
	return ReactModule.createElement(View, {
		tag = "size-full radius-large clip bg-surface-100",
		testId = TestId
	}, {
		RoundedClip = if HasVideoAssetId then ReactModule.createElement("CanvasGroup", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, {
			Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, UseTokensResult.Radius.Large) }),
			Video = ReactModule.createElement(BuildChatGameCardVideoModule, {
				video = `rbxassetid://{VideoAssetId}`,
				isPlaying = p1.isPlaying,
				onLoaded = UseResult
			})
		}) else nil,
		LoadingSkeleton = if VideoAssetId == nil or UseStateResult then nil else ReactModule.createElement(Skeleton, {
			ZIndex = 2,
			radius = Radius.Large,
			testId = `{TestId}.LoadingSkeleton`
		})
	})
end