local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local config = { name = "Default", colorMode = "Dark" }

local function _(ScreenOrientation): boolean
	return ScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or ScreenOrientation == Enum.ScreenOrientation.LandscapeRight
end

return function(p1)
	-- upvalues: SignalsModule (copy), SignalsExperimentalModule (copy), HostFlagsModule (copy), TokensAtModule (copy), config (copy)
	local function v7() end
	
	local function changed()
		-- upvalues: v7 (ref)
		v7()
	end
	
	local ViewportResult = if p1.viewport then p1.viewport(changed) else nil
	local PbarInset = if p1.topbarInset then p1.topbarInset(changed) else nil
	local OrientationResult = if p1.orientation then p1.orientation(changed) else nil
	local Signal, Signal2 = SignalsModule.createSignal(if ViewportResult then ViewportResult.read() else Vector2.new(1, 1))
	local Signal1, Signal2_1 = SignalsModule.createSignal(if OrientationResult then OrientationResult.read() else nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(if PbarInset then PbarInset.read() else 0)
	
	v7 = function()
		-- upvalues: SignalsExperimentalModule (upval), PbarInset (copy), Signal2_2 (copy), ViewportResult (copy), Signal2 (copy), OrientationResult (copy), Signal2_1 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: PbarInset (upval), Signal2_2 (upval), ViewportResult (upval), Signal2 (upval), OrientationResult (upval), Signal2_1 (upval)
			if PbarInset then
				Signal2_2(PbarInset.read())
			end
			if ViewportResult then
				Signal2(ViewportResult.read())
			end
			if OrientationResult then
				Signal2_1(OrientationResult.read())
			end
		end)
	end
	
	local GetViewportSize = p1.getViewportSize or Signal
	local GetOrientation = p1.getOrientation or Signal1
	local DisplaySizeResult, DisplaySizeResult2 = p1.displaySize()
	local UiScaleResult = p1.uiScale(GetViewportSize, DisplaySizeResult)
	local KenScale = p1.tokenScale(UiScaleResult)
	local Computed = SignalsModule.createComputed(function()
		-- upvalues: p1 (copy)
		return p1.device or "Desktop"
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: HostFlagsModule (upval), UiScaleResult (copy), TokensAtModule (upval), config (upval), Computed (copy), KenScale (copy)
		return if HostFlagsModule().FFlagDisableLuaAppConsoleScale then UiScaleResult(p2) else TokensAtModule(config, Computed(p2), KenScale(p2)).Config.UI.Scale
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), GetViewportSize (copy)
		local ComputedResult = Computed1(p2)
		
		if ComputedResult == 0 then
			ComputedResult = 1
		end
		return GetViewportSize(p2).X / ComputedResult
	end)
	local Computed3 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: GetOrientation (copy), GetViewportSize (copy)
		local Orientation = GetOrientation(p2)
		
		if Orientation == nil then
			local ViewportSize = GetViewportSize(p2)
			
			return ViewportSize.Y < ViewportSize.X
		else
			return Orientation == Enum.ScreenOrientation.LandscapeLeft or Orientation == Enum.ScreenOrientation.LandscapeRight
		end
	end)
	local StatusBarHeightResult, StatusBarHeightResult2 = p1.statusBarHeight(Signal3)
	local KeyboardHeightResult, KeyboardHeightResult2 = p1.keyboardHeight()
	local PreferredTextSizeResult, PreferredTextSizeResult2 = p1.preferredTextSize()
	
	return {
		getViewportSize = GetViewportSize,
		getOrientation = GetOrientation,
		getIsLandscape = Computed3,
		getStatusBarHeight = StatusBarHeightResult,
		getKeyboardHeight = KeyboardHeightResult,
		getPreferredTextSize = PreferredTextSizeResult,
		destroy = function()
			-- upvalues: OrientationResult (copy), StatusBarHeightResult2 (copy), KeyboardHeightResult2 (copy), PreferredTextSizeResult2 (copy), DisplaySizeResult2 (copy), ViewportResult (copy), PbarInset (copy)
			if OrientationResult then
				OrientationResult.destroy()
			end
			StatusBarHeightResult2()
			KeyboardHeightResult2()
			PreferredTextSizeResult2()
			DisplaySizeResult2()
			
			if ViewportResult then
				ViewportResult.destroy()
			end
			if PbarInset then
				PbarInset.destroy()
			end
		end,
		getUIScale = UiScaleResult,
		getTokenScale = KenScale,
		getDevice = Computed,
		getTextSizeOffset = p1.textSizeOffset(PreferredTextSizeResult),
		getPlatformScale = Computed1,
		getDesignSpaceViewportWidth = Computed2,
		getDisplaySize = DisplaySizeResult
	}
end