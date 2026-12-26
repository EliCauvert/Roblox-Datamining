-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local RoactModule = require(CorePackages.Packages.Roact)
local ReactModule = require(CorePackages.Packages.React)
local ReactIsModule = require(CorePackages.Packages.ReactIs)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local UseSelectionCursorFunction = UIBloxModule.App.SelectionImage.useSelectionCursor
local CursorKind = UIBloxModule.App.SelectionImage.CursorKind
local UseVoiceStateModule = require(RobloxGui.Modules.VoiceChat.Hooks.useVoiceState)
local ConstantsModule = require(RobloxGui.Modules.VoiceChat.Constants)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local MicTalkingUpdateFrequency = game:DefineFastInt("MicTalkingUpdateFrequency", 3)
local _UDim2 = UDim2.fromOffset(28, 28)

local function useJoinBinding(p1, p2)
	-- upvalues: ReactModule (copy), RoactModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: RoactModule (upval), p1 (copy), p2 (copy)
		return RoactModule.joinBindings({ p1, p2 })
	end, { p1, p2 })
end

local function mapLevelToIcon(p1, p2)
	-- upvalues: ConstantsModule (copy), Default (copy)
	return function(Entry)
		-- upvalues: ConstantsModule (upval), Default (upval), p1 (copy), p2 (copy)
		local Entry1 = Entry[1]
		local Entry2: number = Entry[2]
		
		if Entry1 == ConstantsModule.VOICE_STATE.MUTED or Entry1 == ConstantsModule.VOICE_STATE.LOCAL_MUTED then
			return Default:GetIcon("Muted", p1)
		elseif Entry1 == ConstantsModule.VOICE_STATE.CONNECTING or Entry1 == ConstantsModule.VOICE_STATE.HIDDEN then
			if p2 and p1 == "MicLight" then
				return Default:GetIcon("Connecting", "MicDark")
			else
				return Default:GetIcon("Connecting", p1)
			end
		elseif Entry1 == ConstantsModule.VOICE_STATE.INACTIVE then
			return Default:GetIcon("Unmuted0", p1)
		elseif Entry1 == ConstantsModule.VOICE_STATE.TALKING then
			return Default:GetIcon("Unmuted" .. tostring(math.floor(0.5 + 5 * Entry2) * 20), p1)
		else
			return Default:GetIcon("Error", p1)
		end
	end
end

local Set = {
	[ConstantsModule.VOICE_STATE.ERROR] = true,
	[ConstantsModule.VOICE_STATE.HIDDEN] = true
}

local function GenerateGUID()
	-- upvalues: HttpService (copy)
	return HttpService:GenerateGUID()
end

local function createTweenShimmeringEffect(UseRefResult)
	-- upvalues: TweenService (copy)
	return (TweenService:Create(UseRefResult:getValue(), TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, -1), { Offset = Vector2.new(1, 0) }))
end

return function(p1)
	-- upvalues: UseVoiceStateModule (copy), ReactModule (copy), RoactModule (copy), GenerateGUID (copy), ConstantsModule (copy), createTweenShimmeringEffect (copy), RunService (copy), MicTalkingUpdateFrequency (copy), Set (copy), ReactIsModule (copy), Default (copy), UseSelectionCursorFunction (copy), CursorKind (copy), _UDim2 (copy)
	local UseVoiceStateModuleResult = UseVoiceStateModule(p1.userId, p1.disable or false)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local NoSelectable = p1.selectable == nil or p1.selectable
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(UseVoiceStateModuleResult)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: RoactModule (upval), UseBindingResult1 (copy), UseBindingResult (copy)
		return RoactModule.joinBindings({ UseBindingResult1, UseBindingResult })
	end, { UseBindingResult1, UseBindingResult })
	local Current = ReactModule.useRef(GenerateGUID()).current or ""
	UseBindingResult2_1(UseVoiceStateModuleResult)
	local IsUseVoiceStateModuleResultMatch = UseVoiceStateModuleResult == ConstantsModule.VOICE_STATE.CONNECTING
	local IsShowConnectingShimmer = p1.showConnectingShimmer == true
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsShowConnectingShimmer (copy), IsUseVoiceStateModuleResultMatch (copy), UseRefResult (copy), createTweenShimmeringEffect (upval)
		if IsShowConnectingShimmer and IsUseVoiceStateModuleResultMatch and UseRefResult.current then
			local TweenShimmeringEffect = createTweenShimmeringEffect(UseRefResult)
			TweenShimmeringEffect:Play()
			
			return function()
				-- upvalues: TweenShimmeringEffect (copy)
				TweenShimmeringEffect:Cancel()
			end
		else
			return function() end
		end
	end, {
		IsUseVoiceStateModuleResultMatch,
		IsShowConnectingShimmer
	})
	local UseRefResult1 = ReactModule.useRef(false)
	UseRefResult1.current = UseVoiceStateModuleResult == ConstantsModule.VOICE_STATE.TALKING
	ReactModule.useEffect(function()
		-- upvalues: RunService (upval), Current (copy), UseRefResult1 (copy), MicTalkingUpdateFrequency (upval), UseBindingResult2 (copy)
		local Count = 0
		RunService:BindToRenderStep(Current, 1, function()
			-- upvalues: UseRefResult1 (upval), Count (ref), MicTalkingUpdateFrequency (upval), UseBindingResult2 (upval)
			if not UseRefResult1.current then return end
			Count += 1
			
			if MicTalkingUpdateFrequency <= Count then
				Count = 0
				UseBindingResult2(math.random())
			end
		end)
		
		return function()
			-- upvalues: RunService (upval), Current (upval)
			RunService:UnbindFromRenderStep(Current)
		end
	end, { Current })
	local Inverted = not (p1.hideOnError and (not UseVoiceStateModuleResult or Set[UseVoiceStateModuleResult]))
	local MapResult = if UseVoiceStateModuleResult == ConstantsModule.VOICE_STATE.LOCAL_MUTED then 0.5 else 0
	
	if p1.iconTransparency then
		MapResult = if ReactIsModule.isBinding(p1.iconTransparency) then p1.iconTransparency:map(function(A: number): number
			-- upvalues: MapResult (copy)
			return 1 - (1 - A) * (1 - MapResult)
		end) else 1 - (1 - p1.iconTransparency) * (1 - MapResult)
	end
	return RoactModule.createElement("ImageButton", {
		Size = p1.size or _UDim2,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (copy), p1 (copy), IsShowConnectingShimmer (copy), ConstantsModule (upval), Default (upval)
			local IconStyle = p1.iconStyle
			
			return UseMemoResult:map(function(Entry)
				-- upvalues: ConstantsModule (upval), Default (upval), IconStyle (copy), IsShowConnectingShimmer (copy)
				local Entry1 = Entry[1]
				local Entry2: number = Entry[2]
				
				if Entry1 == ConstantsModule.VOICE_STATE.MUTED or Entry1 == ConstantsModule.VOICE_STATE.LOCAL_MUTED then
					return Default:GetIcon("Muted", IconStyle)
				elseif Entry1 == ConstantsModule.VOICE_STATE.CONNECTING or Entry1 == ConstantsModule.VOICE_STATE.HIDDEN then
					if IsShowConnectingShimmer and IconStyle == "MicLight" then
						return Default:GetIcon("Connecting", "MicDark")
					else
						return Default:GetIcon("Connecting", IconStyle)
					end
				elseif Entry1 == ConstantsModule.VOICE_STATE.INACTIVE then
					return Default:GetIcon("Unmuted0", IconStyle)
				elseif Entry1 == ConstantsModule.VOICE_STATE.TALKING then
					return Default:GetIcon("Unmuted" .. tostring(math.floor(0.5 + 5 * Entry2) * 20), IconStyle)
				else
					return Default:GetIcon("Error", IconStyle)
				end
			end)
		end, { p1.iconStyle, IsShowConnectingShimmer }),
		ImageTransparency = MapResult,
		Selectable = NoSelectable,
		SelectionImageObject = UseSelectionCursorFunction(CursorKind.RoundedRectNoInset),
		Visible = Inverted,
		[RoactModule.Event.Activated] = p1.onClicked
	}, {
		ShimmerGradient = if IsShowConnectingShimmer then RoactModule.createElement("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(0.6, 0.6, 0.6)),
				ColorSequenceKeypoint.new(0.5, Color3.new(0.8, 0.8, 0.8)),
				ColorSequenceKeypoint.new(1, Color3.new(0.6, 0.6, 0.6))
			}),
			Enabled = IsUseVoiceStateModuleResultMatch,
			Rotation = -45,
			Offset = Vector2.new(-1, 0),
			[RoactModule.Ref] = UseRefResult
		}) else nil
	})
end