-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayerModule = require(Parent.VideoPlayer)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FFlagLuaAppLocalizeStudioPrerollAdModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppLocalizeStudioPrerollAd)

return {
	create = function(Signal, A: number)
		-- upvalues: UseTokensFunction (copy), FFlagLuaAppLocalizeStudioPrerollAdModule (copy), UseLocalizationFunction (copy), ReactModule (copy), VideoPlayerModule (copy), View (copy), Text (copy)
		local Rounded = math.round(A * 1000)
		
		return function(Current)
			-- upvalues: UseTokensFunction (upval), FFlagLuaAppLocalizeStudioPrerollAdModule (upval), UseLocalizationFunction (upval), ReactModule (upval), VideoPlayerModule (upval), Rounded (copy), Signal (copy), A (copy), View (upval), Text (upval)
			local UseTokensResult = UseTokensFunction()
			local UseLocalizationResult = if FFlagLuaAppLocalizeStudioPrerollAdModule then UseLocalizationFunction({
				Top = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholder",
				Middle = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholderHint",
				Bottom = "CoreScripts.Ads.Label.StudioInterstitialAdPlaceholderToggle"
			}) else nil
			local UseRefResult = ReactModule.useRef(Current)
			UseRefResult.current = Current
			local UseRefResult1 = ReactModule.useRef(0)
			local UseRefResult2 = ReactModule.useRef(0)
			ReactModule.useEffect(function()
				-- upvalues: UseRefResult (copy), VideoPlayerModule (upval)
				local Current = UseRefResult.current
				
				if Current.onAspectRatioChanged then
					Current.onAspectRatioChanged(1.7777777777777777)
				end
				if Current.onLoadingStateChanged then
					Current.onLoadingStateChanged(VideoPlayerModule.VideoLoadingState.Loaded)
				end
			end, {})
			ReactModule.useEffect(function()
				-- upvalues: Current (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), Rounded (upval)
				local VideoPlaybackStateRef = Current.videoPlaybackStateRef
				
				if VideoPlaybackStateRef == nil then return end
				local function Current1()
					-- upvalues: UseRefResult (upval), UseRefResult2 (upval), UseRefResult1 (upval), Rounded (upval)
					return {
						loopCount = 0,
						audioLevel = 0,
						isPlaying = UseRefResult.current.shouldStartPlayback and UseRefResult2.current == 0,
						playbackPositionMs = math.round(UseRefResult1.current * 1000),
						videoLengthMs = Rounded,
						endedCount = UseRefResult2.current
					}
				end
				
				VideoPlaybackStateRef.current = Current1
				
				return function()
					-- upvalues: VideoPlaybackStateRef (copy), Current1 (copy)
					if VideoPlaybackStateRef.current == Current1 then
						VideoPlaybackStateRef.current = nil
					end
				end
			end, { Current.videoPlaybackStateRef })
			ReactModule.useEffect(function()
				-- upvalues: Signal (upval), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), A (upval)
				local Connection = Signal:Connect(function(p1)
					-- upvalues: UseRefResult (upval), UseRefResult2 (upval), UseRefResult1 (upval), A (upval)
					local Current = UseRefResult.current
					
					if not Current.shouldStartPlayback or UseRefResult2.current > 0 then return end
					UseRefResult1.current = math.min(A, UseRefResult1.current + p1)
					
					if A <= UseRefResult1.current then
						UseRefResult2.current += 1
						
						if Current.onVideoEnded then
							Current.onVideoEnded()
						end
					end
				end)
				
				return function()
					-- upvalues: Connection (copy)
					Connection:Disconnect()
				end
			end, {})
			
			return ReactModule.createElement(View, {
				testId = "interstitial-ad-player--studio-placeholder-video",
				Size = Current.Size,
				ZIndex = Current.ZIndex,
				backgroundStyle = UseTokensResult.Color.Extended.Black.Black_100
			}, {
				Labels = ReactModule.createElement(View, {
					tag = "col align-x-center gap-small position-center-center anchor-center-center size-full-0 auto-y padding-x-xlarge"
				}, {
					TopLabel = ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis",
						Text = if FFlagLuaAppLocalizeStudioPrerollAdModule then UseLocalizationResult.Top else "A video ad would play here"
					}),
					MiddleLabel = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
						Text = if FFlagLuaAppLocalizeStudioPrerollAdModule then UseLocalizationResult.Middle else "Your game loads behind this ad. Make sure join-time moments start after the ad ends"
					}),
					BottomLabel = ReactModule.createElement(Text, {
						LayoutOrder = 3,
						tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
						Text = if FFlagLuaAppLocalizeStudioPrerollAdModule then UseLocalizationResult.Bottom else "Turn this on or off in Player Emulator."
					})
				})
			})
		end
	end
}