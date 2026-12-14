local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local UserInputService = require(Foundation.Utility.Wrappers).Services.UserInputService
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local ReactUtilsModule = require(Parent.ReactUtils)
local GetVisualForKeyModule = require(script.Parent.getVisualForKey)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local CircularProgressBarModule = require(Foundation.Components.CircularProgressBar)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EventConnection = ReactUtilsModule.EventConnection
local config = { holdTime = 1, resetTime = 0.5 }
local config1 = { testId = "--foundation-key-label" }
local _Rect = Rect.new(Vector2.new(10, 9), Vector2.new(25, 25))
local UIPaddings = { false, {} }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), config (copy), UseTokensModule (copy), ReactModule (copy), ReactOtterModule (copy), GetVisualForKeyModule (copy), WithCommonPropsModule (copy), _Rect (copy), UIPaddings (copy), TextModule (copy), ImageModule (copy), CircularProgressBarModule (copy), EventConnection (copy), UserInputService (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local WithDefaultsModuleResult3 = nil
	local UseStateResult1 = nil
	local Callback1 = nil
	local UseAnimatedBindingResult1 = nil
	local Callback2 = nil
	local CResult = ReactCompilerRuntimeModule.c(36)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local WithDefaultsModuleResult2 = if WithDefaultsModuleResult1.holdBehavior then WithDefaultsModule(WithDefaultsModuleResult1.holdBehavior, config) else nil
	WithDefaultsModuleResult3 = WithDefaultsModuleResult2
	local UseTokensModuleResult = UseTokensModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	UseStateResult1 = UseStateResult
	Callback1 = UseStateResult2
	UseAnimatedBindingResult1 = nil
	Callback2 = nil
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, function(p2)
		-- upvalues: WithDefaultsModuleResult3 (ref), UseStateResult1 (ref), Callback2 (ref), ReactOtterModule (upval), Callback1 (ref)
		if WithDefaultsModuleResult3 and p2 == 1 and UseStateResult1 then
			Callback2(ReactOtterModule.ease(0, {
				duration = WithDefaultsModuleResult3.resetTime,
				easingStyle = Enum.EasingStyle.Linear
			}))
			Callback1(nil)
			WithDefaultsModuleResult3.onEndHold(true)
		end
	end)
	UseAnimatedBindingResult1 = UseAnimatedBindingResult
	Callback2 = UseAnimatedBindingResult2
	local VisualForKeyModule = GetVisualForKeyModule(WithDefaultsModuleResult1.keyCode)
	local IsImage = VisualForKeyModule.keyVisualType == "Image"
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, { Size = WithDefaultsModuleResult1.Size, ref = Ref })
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = CResultEntry
	end
	local Key = if IsImage then VisualForKeyModule.key else "icons/controls/keys/key_single"
	local Size = VisualForKeyModule.size
	local Slice = if IsImage then nil else Enum.ScaleType.Slice
	local Emphasis = if UseStateResult1 then UseTokensModuleResult.Color.Content.Emphasis else UseTokensModuleResult.Color.Content.Muted
	local Slice1 = nil
	
	if IsImage then
		Slice1 = nil
	else
		local CResultEntry1 = CResult[5]
		
		if CResult[4] ~= true then
			CResultEntry1 = { center = _Rect }
			CResult[4] = true
			CResult[5] = CResultEntry1
		end
		Slice1 = CResultEntry1
	end
	local CustomPadding = nil
	if IsImage then
		CustomPadding = nil
	else
		local UIPadding = UIPaddings[1]
		
		if UIPadding == false then
			UIPadding = ReactCompilerRuntimeModule.el("UIPadding", { PaddingBottom = UDim.new(0, 3) })
			UIPaddings[1] = UIPadding
		end
		CustomPadding = UIPadding
	end
	local Text = nil
	if IsImage then
		Text = nil
	else
		local Key1 = VisualForKeyModule.key
		local Emphasis1 = if UseStateResult1 then UseTokensModuleResult.Color.Content.Emphasis else UseTokensModuleResult.Color.Content.Muted
		local CResultEntry2 = CResult[8]
		
		if CResult[6] ~= Key1 or CResult[7] ~= Emphasis1 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "size-full-full auto-xy text-body-medium text-align-x-center",
				Text = Key1,
				textStyle = Emphasis1
			})
			CResult[6] = Key1
			CResult[7] = Emphasis1
			CResult[8] = CResultEntry2
		end
		Text = CResultEntry2
	end
	local CResultEntry3 = CResult[16]
	
	if CResult[9] ~= Size or CResult[10] ~= Key or CResult[11] ~= Slice or CResult[12] ~= Emphasis or CResult[13] ~= Slice1 or CResult[14] ~= CustomPadding or CResult[15] ~= Text then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(ImageModule, {
			tag = "position-center-center anchor-center-center",
			Image = Key,
			Size = Size,
			ScaleType = Slice,
			imageStyle = Emphasis,
			slice = Slice1
		}, { CustomPadding = CustomPadding, Text = Text })
		CResult[9] = Size
		CResult[10] = Key
		CResult[11] = Slice
		CResult[12] = Emphasis
		CResult[13] = Slice1
		CResult[14] = CustomPadding
		CResult[15] = Text
		CResult[16] = CResultEntry3
	end
	local Indicator = nil
	if WithDefaultsModuleResult3 and WithDefaultsModuleResult3.holdTime > 0 then
		local Progress = UseAnimatedBindingResult1
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--indicator"
		local JsxResult = CResult[19]
		
		if CResult[17] ~= UseAnimatedBindingResult or CResult[18] ~= Text1 then
			JsxResult = ReactCompilerRuntimeModule.jsx(CircularProgressBarModule, {
				tag = "size-full-full",
				progress = Progress,
				testId = Text1
			}, UIPaddings[2])
			CResult[17] = UseAnimatedBindingResult
			CResult[18] = Text1
			CResult[19] = JsxResult
		end
		Indicator = JsxResult
	else
		Indicator = nil
	end
	local InputBeganConnection = nil
	if WithDefaultsModuleResult3 then
		local KeyCode = WithDefaultsModuleResult.keyCode
		local CResultEntry31 = CResult[25]
		
		if CResult[20] ~= KeyCode or CResult[21] ~= WithDefaultsModuleResult2 or CResult[22] ~= UseStateResult or CResult[23] ~= UseAnimatedBindingResult or CResult[24] ~= UseAnimatedBindingResult2 then
			CResultEntry31 = ReactCompilerRuntimeModule.jsx(EventConnection, {
				event = UserInputService.InputBegan,
				callback = function(Input)
					-- upvalues: UseStateResult1 (ref), WithDefaultsModuleResult1 (ref), WithDefaultsModuleResult3 (ref), Callback1 (ref), Callback2 (ref), ReactOtterModule (upval), UseAnimatedBindingResult1 (ref)
					if UseStateResult1 then return end
					if Input.KeyCode == WithDefaultsModuleResult1.keyCode then
						if WithDefaultsModuleResult3.onBeginHold then
							WithDefaultsModuleResult3.onBeginHold()
						end
						if WithDefaultsModuleResult3.holdTime == 0 then
							WithDefaultsModuleResult3.onEndHold(true)
							
							return
						end
						Callback1(Input)
						Callback2(ReactOtterModule.ease(1, {
							duration = (1 - UseAnimatedBindingResult1:getValue()) * WithDefaultsModuleResult3.holdTime,
							easingStyle = Enum.EasingStyle.Linear
						}))
					end
				end
			})
			CResult[20] = KeyCode
			CResult[21] = WithDefaultsModuleResult2
			CResult[22] = UseStateResult
			CResult[23] = UseAnimatedBindingResult
			CResult[24] = UseAnimatedBindingResult2
			CResult[25] = CResultEntry31
		end
		InputBeganConnection = CResultEntry31
	else
		InputBeganConnection = nil
	end
	local InputEndedConnection = nil
	if WithDefaultsModuleResult3 then
		local CResultEntry1 = CResult[30]
		
		if CResult[26] ~= WithDefaultsModuleResult2 or CResult[27] ~= UseStateResult or CResult[28] ~= UseAnimatedBindingResult or CResult[29] ~= UseAnimatedBindingResult2 then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(EventConnection, {
				event = UserInputService.InputEnded,
				callback = function(p2)
					-- upvalues: UseStateResult1 (ref), WithDefaultsModuleResult3 (ref), Callback1 (ref), Callback2 (ref), ReactOtterModule (upval), UseAnimatedBindingResult1 (ref)
					if p2 == UseStateResult1 then
						if WithDefaultsModuleResult3.onEndHold then
							WithDefaultsModuleResult3.onEndHold(false)
						end
						Callback1(nil)
						Callback2(ReactOtterModule.ease(0, {
							duration = UseAnimatedBindingResult1:getValue() * WithDefaultsModuleResult3.resetTime,
							easingStyle = Enum.EasingStyle.Linear
						}))
					end
				end
			})
			CResult[26] = WithDefaultsModuleResult2
			CResult[27] = UseStateResult
			CResult[28] = UseAnimatedBindingResult
			CResult[29] = UseAnimatedBindingResult2
			CResult[30] = CResultEntry1
		end
		InputEndedConnection = CResultEntry1
	else
		InputEndedConnection = nil
	end
	local CResultEntry2 = CResult[36]
	
	if CResult[31] ~= CResultEntry or CResult[32] ~= CResultEntry3 or CResult[33] ~= Indicator or CResult[34] ~= InputBeganConnection or CResult[35] ~= InputEndedConnection then
		CResultEntry2 = ReactModule.createElement(ViewModule, CResultEntry, {
			Image = CResultEntry3,
			Indicator = Indicator,
			InputBeganConnection = InputBeganConnection,
			InputEndedConnection = InputEndedConnection
		})
		CResult[31] = CResultEntry
		CResult[32] = CResultEntry3
		CResult[33] = Indicator
		CResult[34] = InputBeganConnection
		CResult[35] = InputEndedConnection
		CResult[36] = CResultEntry2
	end
	return CResultEntry2
end))