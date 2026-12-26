-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local TranslationSettingContextModule = require(script.Parent.Parent.Parent.MessageList.TranslationSettingContext)
local _ = require(script.Parent.PlainTextTypes)
local PlainTextTranslationModule = require(script.Parent.plainTextTranslation)
local Signal = SignalsModule.createSignal(nil)

return function(Callback, p1)
	-- upvalues: TranslationSettingContextModule (copy), ReactModule (copy), SignalsReactModule (copy), Signal (copy), SignalsModule (copy), PlainTextTranslationModule (copy)
	local UseIsTranslationSettingEnabledResult = TranslationSettingContextModule.useIsTranslationSettingEnabled()
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, { (SignalsReactModule.useSignalState(p1 or Signal)) })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), PlainTextTranslationModule (upval), Callback (copy), UseIsTranslationSettingEnabledResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: PlainTextTranslationModule (upval), Callback (upval), UseIsTranslationSettingEnabledResult (upval)
			return PlainTextTranslationModule.shouldOfferTranslation(Callback(p2), UseIsTranslationSettingEnabledResult)
		end)
	end, { Callback, UseIsTranslationSettingEnabledResult })))
	local UseStateResult1 = UseSignalStateResult and UseStateResult
	
	return {
		isOffered = UseSignalStateResult,
		shouldShowTranslation = UseStateResult1,
		getText = ReactModule.useMemo(function()
			-- upvalues: PlainTextTranslationModule (upval), Callback (copy), UseStateResult1 (copy)
			return function(p2)
				-- upvalues: PlainTextTranslationModule (upval), Callback (upval), UseStateResult1 (upval)
				return PlainTextTranslationModule.resolveDisplayText(Callback(p2), UseStateResult1)
			end
		end, { Callback, UseStateResult1 }),
		onToggle = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(function(p2): boolean
				return not p2
			end)
		end, {})
	}
end