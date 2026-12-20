local Parent = script:FindFirstAncestor("AdaptivityDev").Parent.Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local BuildDisplayStoreModule = require(Parent.Adaptivity.Display.buildDisplayStore)
local CreateDisplaySizeModule = require(Parent.Adaptivity.Display.createDisplaySize)
local CreateTextSizeOffsetModule = require(Parent.Adaptivity.Display.createTextSizeOffset)
local CreateUIScaleModule = require(Parent.Adaptivity.Display.createUIScale)
local CreateScreenOrientationModule = require(Parent.Adaptivity.Display.createScreenOrientation)
local CreatePreferredTextSizeModule = require(Parent.Adaptivity.Display.createPreferredTextSize)
local CreateStatusBarHeightModule = require(Parent.Adaptivity.Display.createStatusBarHeight)

return function(p1)
	-- upvalues: SignalsModule (copy), BuildDisplayStoreModule (copy), CreateScreenOrientationModule (copy), CreateUIScaleModule (copy), CreateTextSizeOffsetModule (copy), CreateDisplaySizeModule (copy), CreateStatusBarHeightModule (copy), CreatePreferredTextSizeModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(if p1 and p1.viewport then p1.viewport else Vector2.new(1280, 720))
	local Signal1, Signal2_1 = SignalsModule.createSignal(if p1 then p1.orientation else nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	local Signal5, Signal2_4 = SignalsModule.createSignal(0)
	local Players = if p1 then p1.players else nil
	local UserInputService = if p1 then p1.userInputService else nil
	local GuiService = if p1 then p1.guiService else nil
	local DisplayStoreModule = BuildDisplayStoreModule({
		getViewportSize = Signal,
		orientation = if Players then function(p2)
			-- upvalues: CreateScreenOrientationModule (upval), Players (copy)
			return CreateScreenOrientationModule(p2, Players)
		end else nil,
		getOrientation = if Players then nil else Signal1,
		uiScale = CreateUIScaleModule(GuiService ~= nil),
		tokenScale = function(Callback)
			-- upvalues: SignalsModule (upval), Signal3 (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Signal3 (upval), Callback (copy)
				local SignalResult = Signal3(p2)
				
				return if SignalResult == nil then Callback(p2) else SignalResult
			end)
		end,
		textSizeOffset = function(p2)
			-- upvalues: CreateTextSizeOffsetModule (upval), SignalsModule (upval), Signal4 (copy)
			local TextSizeOffsetModule = CreateTextSizeOffsetModule(p2)
			
			return SignalsModule.createComputed(function(p3)
				-- upvalues: Signal4 (upval), TextSizeOffsetModule (copy)
				local SignalResult = Signal4(p3)
				
				return if SignalResult == nil then TextSizeOffsetModule(p3) else SignalResult
			end)
		end,
		device = if p1 then p1.device else nil,
		displaySize = function()
			-- upvalues: GuiService (copy), CreateDisplaySizeModule (upval), SignalsModule (upval)
			if GuiService then
				return CreateDisplaySizeModule(GuiService)
			else
				return SignalsModule.createSignal(Enum.DisplaySize.Large), function() end
			end
		end,
		statusBarHeight = function()
			-- upvalues: CreateStatusBarHeightModule (upval), UserInputService (copy)
			return CreateStatusBarHeightModule(UserInputService or game:GetService("UserInputService"))
		end,
		keyboardHeight = function()
			-- upvalues: Signal5 (copy)
			return Signal5, function() end
		end,
		preferredTextSize = function()
			-- upvalues: CreatePreferredTextSizeModule (upval)
			return CreatePreferredTextSizeModule((UserSettings():GetService("UserGameSettings")))
		end
	})
	
	function DisplayStoreModule.setViewportSize(p2, p3)
		-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2 (upval), p2 (copy), Signal2_1 (upval), p3 (copy)
			Signal2(p2)
			Signal2_1(p3)
		end)
	end
	
	DisplayStoreModule.setTokenScale = Signal2_2
	DisplayStoreModule.setTextSizeOffset = Signal2_3
	DisplayStoreModule.setKeyboardHeight = Signal2_4
	
	return DisplayStoreModule
end