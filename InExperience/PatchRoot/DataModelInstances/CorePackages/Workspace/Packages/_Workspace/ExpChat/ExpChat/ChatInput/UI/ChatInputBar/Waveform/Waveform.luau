-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChat").Parent.React)
local ExpChatWaveformStaleWidthFix = game:DefineFastFlag("ExpChatWaveformStaleWidthFix", false)
local WaveformAudioModule = require(script.Parent.WaveformAudio)
local UseTickClockFunction = require(script.Parent.useTickClock).useTickClock
local BarWidth = WaveformAudioModule.BAR_WIDTH
local ItemWidth = WaveformAudioModule.ITEM_WIDTH
local RenderInterval = WaveformAudioModule.RENDER_INTERVAL
local Config = { itemIdx = 0, height = 0.2, age = nil }

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), ItemWidth (copy), WaveformAudioModule (copy), UseTickClockFunction (copy), RenderInterval (copy), Config (copy), BarWidth (copy), ExpChatWaveformStaleWidthFix (copy)
	local NoNormalize = p1.normalize == nil or p1.normalize
	local BindBarStyleFunction = p1.bindBarStyle
	local OnSampleFunction = p1.onSample
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local NewCeiledUseStateResult: number = if p1.isActive and UseStateResult > 0 then math.ceil(UseStateResult / ItemWidth) + 1 else 0
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(0)
	local UseAudioAnalyzerResult = WaveformAudioModule.useAudioAnalyzer(p1.audioDeviceInput)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), UseBindingResult2 (copy), UseBindingResult2_1 (copy)
		table.clear(UseRefResult1.current)
		UseRefResult.current = 0
		UseBindingResult2(0)
		UseBindingResult2_1(0)
	end, {
		p1.isActive,
		NewCeiledUseStateResult,
		UseBindingResult2,
		UseBindingResult2_1
	})
	UseTickClockFunction({
		intervalSec = RenderInterval,
		enabled = p1.isActive and NewCeiledUseStateResult > 0,
		onTick = function()
			-- upvalues: UseBindingResult (copy), WaveformAudioModule (upval), UseAudioAnalyzerResult (copy), UseRefResult (copy), NoNormalize (copy), UseRefResult1 (copy), NewCeiledUseStateResult (copy), UseBindingResult2 (copy), OnSampleFunction (copy)
			local NewValue = UseBindingResult:getValue() + 1
			local NewSampleVolumeResult = 0.2 + WaveformAudioModule.sampleVolume(UseAudioAnalyzerResult.current, UseRefResult, NoNormalize) * 0.8
			local Current = UseRefResult1.current
			Current[NewValue] = { height = NewSampleVolumeResult }
			Current[NewValue - NewCeiledUseStateResult] = nil
			UseBindingResult2(NewValue)
			
			if OnSampleFunction then
				OnSampleFunction(NewValue, NewSampleVolumeResult)
			end
		end,
		onFrame = function(p2)
			-- upvalues: UseBindingResult2_1 (copy)
			UseBindingResult2_1(p2)
		end
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (copy), NewCeiledUseStateResult (copy), ItemWidth (upval), UseBindingResult (copy), Config (upval), BindBarStyleFunction (copy), ReactModule (upval), UseBindingResult1 (copy), BarWidth (upval)
		local Frames = {}
		local Current = UseRefResult1.current
		
		for i = 1, NewCeiledUseStateResult do
			local NewCeiledUseStateResultDelta = NewCeiledUseStateResult - i
			local ScaledI = (i - 1) * ItemWidth
			local MapResult = UseBindingResult:map(function(p2)
				-- upvalues: NewCeiledUseStateResultDelta (copy), Config (upval), Current (copy)
				local ItemIdx = p2 - NewCeiledUseStateResultDelta
				
				if ItemIdx <= 0 then
					return Config
				else
					local CurrentEntry = Current[ItemIdx]
					
					return if CurrentEntry == nil then Config else {
						itemIdx = ItemIdx,
						height = CurrentEntry.height,
						age = NewCeiledUseStateResultDelta
					}
				end
			end)
			local BindBarStyleResult = BindBarStyleFunction(MapResult)
			Frames["Bar" .. i] = ReactModule.createElement("Frame", {
				BorderSizePixel = 0,
				Position = UseBindingResult1:map(function(Scale): UDim2
					-- upvalues: ScaledI (copy), ItemWidth (upval)
					return UDim2.new(0, ScaledI - Scale * ItemWidth, 0.5, 0)
				end),
				AnchorPoint = Vector2.new(0, 0.5),
				Size = MapResult:map(function(p2): UDim2
					-- upvalues: BarWidth (upval)
					return UDim2.new(0, BarWidth, p2.height, 0)
				end),
				BackgroundColor3 = BindBarStyleResult:map(function(p2)
					return p2.color
				end),
				BackgroundTransparency = BindBarStyleResult:map(function(p2)
					return p2.transparency
				end)
			}, {
				Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
			})
		end
		return Frames
	end, {
		NewCeiledUseStateResult,
		UseBindingResult,
		UseBindingResult1,
		BindBarStyleFunction
	})
	
	return ReactModule.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		[ReactModule.Change.AbsoluteSize] = function(Frame)
			-- upvalues: ExpChatWaveformStaleWidthFix (upval), UseStateResult2 (copy), UseStateResult (copy)
			local X = Frame.AbsoluteSize.X
			
			if ExpChatWaveformStaleWidthFix then
				UseStateResult2(X)
				
				return
			end
			if X ~= UseStateResult then
				UseStateResult2(X)
			end
		end
	}, UseMemoResult)
end)