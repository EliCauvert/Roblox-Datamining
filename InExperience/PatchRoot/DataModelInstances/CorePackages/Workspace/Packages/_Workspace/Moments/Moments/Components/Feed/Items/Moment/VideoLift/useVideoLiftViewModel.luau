-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local GetCommentsSheetStoreModule = require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local MomentContextModule = require(script.Parent.Parent.MomentContext)
local ComputeVideoLiftLayoutModule = require(script.Parent.computeVideoLiftLayout)
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local GetSmartFillScaleTypeFunction = MomentsCommonModule.Utils.getSmartFillScaleType
local FFlagMomentsSmartVideoFill = MomentsCommonModule.Flags.FFlagMomentsSmartVideoFill
local _UDim2 = UDim2.fromScale(1, 1)
local _UDim2_1 = UDim2.fromScale(0.5, 0.5)

local function scaleLayout(p1, Scale)
	return {
		scale = 1 + (p1.scale - 1) * Scale,
		offsetY = p1.offsetY * Scale,
		cornerRadius = p1.cornerRadius * Scale
	}
end

local function useSettlingLayout(Callback, Time)
	-- upvalues: ReactModule (copy), RunService (copy), TweenService (copy), SignalsModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Callback(false))
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseBindingResult (copy), Time (copy), UseBindingResult2 (copy), RunService (upval), TweenService (upval), SignalsModule (upval), Callback (copy)
		local HeartbeatConnection = nil
		
		local function stopSettling() --[[ Line: 54 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: HeartbeatConnection (ref)
			if HeartbeatConnection ~= nil then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
		end
		
		local function settle()
			-- upvalues: UseBindingResult (upval), HeartbeatConnection (ref), Time (upval), UseBindingResult2 (upval), RunService (upval), TweenService (upval), stopSettling (copy)
			local Value = UseBindingResult:getValue()
			
			if Value == nil or HeartbeatConnection ~= nil then return end
			if Time <= 0 then
				UseBindingResult2(nil)
			else
				local Total = 0
				HeartbeatConnection = RunService.Heartbeat:Connect(function(DeltaTime)
					-- upvalues: Total (ref), Time (upval), HeartbeatConnection (upval), UseBindingResult2 (upval), TweenService (upval), Value (copy), stopSettling (upval)
					Total += DeltaTime
					local TotalRatio = Total / Time
					
					if TotalRatio >= 1 then
						stopSettling()
						UseBindingResult2(nil)
					else
						local A = 1 - TweenService:GetValue(TotalRatio, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						UseBindingResult2({
							scale = 1 + (Value.scale - 1) * A,
							offsetY = Value.offsetY * A,
							cornerRadius = Value.cornerRadius * A
						})
					end
				end)
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: Callback (upval), settle (copy), HeartbeatConnection (ref), UseBindingResult2 (upval), stopSettling (copy)
			local CallbackResult = Callback(p1)
			
			if CallbackResult == nil then
				settle()
				
				return
			end
			stopSettling()
			UseBindingResult2(CallbackResult)
		end)
		
		return function()
			-- upvalues: HeartbeatConnection (ref), Effect (copy), stopSettling (copy)
			stopSettling()
			Effect()
		end
	end, { Callback, Time, UseBindingResult, UseBindingResult2 })
	
	return UseBindingResult
end

return function(FeedItemId)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy), MomentContextModule (copy), ReactModule (copy), SignalsModule (copy), GetCommentsSheetStoreModule (copy), ComputeVideoLiftLayoutModule (copy), FFlagMomentsSmartVideoFill (copy), GetSmartFillScaleTypeFunction (copy), GetMomentsPreferencesStoreModule (copy), useSettlingLayout (copy), _UDim2 (copy), _UDim2_1 (copy)
	local UseTokensResult = UseTokensFunction()
	local Small = UseTokensResult.Padding.Small
	local Medium = UseTokensResult.Radius.Medium
	local Time200 = if UsePreferencesFunction().reducedMotion then 0 else UseTokensResult.Time.Time_200
	local Controller = MomentContextModule.useMoment().controller
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Signal1, Signal2_1 = SignalsModule.createSignal(Vector2.zero)
		
		return {
			getTop = Signal,
			getSize = Signal1,
			onChanged = function(Frame: Frame)
				-- upvalues: Signal2 (copy), Signal2_1 (copy)
				Signal2(Frame.AbsolutePosition.Y)
				Signal2_1(Frame.AbsoluteSize)
			end
		}
	end, {})
	local UseSettlingLayoutResult = useSettlingLayout(ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetCommentsSheetStoreModule (upval), FeedItemId (copy), ComputeVideoLiftLayoutModule (upval), UseMemoResult (copy), Controller (copy), FFlagMomentsSmartVideoFill (upval), GetSmartFillScaleTypeFunction (upval), GetMomentsPreferencesStoreModule (upval), Small (copy), Medium (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: GetCommentsSheetStoreModule (upval), FeedItemId (upval), ComputeVideoLiftLayoutModule (upval), UseMemoResult (upval), Controller (upval), FFlagMomentsSmartVideoFill (upval), GetSmartFillScaleTypeFunction (upval), GetMomentsPreferencesStoreModule (upval), Small (upval), Medium (upval)
			local CommentsSheetStoreModule = GetCommentsSheetStoreModule(false)
			
			if FeedItemId == nil or CommentsSheetStoreModule.getFeedItemId(p1) ~= FeedItemId then
				return nil
			end
			local VideoLift = CommentsSheetStoreModule.getVideoLift(p1)
			
			if VideoLift == nil then
				return nil
			else
				return ComputeVideoLiftLayoutModule({
					lift = VideoLift,
					itemTop = UseMemoResult.getTop(p1),
					itemSize = UseMemoResult.getSize(p1),
					resolution = if Controller == nil then nil else Controller.getState(p1).resolution,
					scaleType = if FFlagMomentsSmartVideoFill then GetSmartFillScaleTypeFunction(GetMomentsPreferencesStoreModule(false).getMediaScaleType(p1), UseMemoResult.getSize(p1), if Controller == nil then nil else Controller.getState(p1).resolution) else GetMomentsPreferencesStoreModule(false).getMediaScaleType(p1),
					padding = Small,
					cornerRadius = Medium
				})
			end
		end)
	end, {
		FeedItemId or false,
		Controller or false,
		UseMemoResult,
		Small,
		Medium
	}), Time200)
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSettlingLayoutResult (copy), _UDim2 (upval), _UDim2_1 (upval), UseMemoResult (copy)
		return {
			size = UseSettlingLayoutResult:map(function(p1)
				-- upvalues: _UDim2 (upval)
				return if p1 == nil then _UDim2 else UDim2.fromScale(p1.scale, p1.scale)
			end),
			position = UseSettlingLayoutResult:map(function(p1)
				-- upvalues: _UDim2_1 (upval)
				return if p1 == nil then _UDim2_1 else UDim2.new(0.5, 0, 0.5, p1.offsetY)
			end),
			mediaSurface = {
				cornerRadius = UseSettlingLayoutResult:map(function(p1): UDim
					return UDim.new(0, if p1 == nil then 0 else p1.cornerRadius)
				end)
			},
			onItemRectChanged = UseMemoResult.onChanged
		}
	end, { UseSettlingLayoutResult, UseMemoResult })
end