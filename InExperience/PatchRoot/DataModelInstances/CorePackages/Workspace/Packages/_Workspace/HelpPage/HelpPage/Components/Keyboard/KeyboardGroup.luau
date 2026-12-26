-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local _ = require(Parent.Configs.ConfigTypes)
local LocalizationModule = require(Parent1.Localization)
local KeyboardActionModule = require(script.Parent.KeyboardAction)
local FFlagHelpPageCCLModule = require(Parent.Flags.FFlagHelpPageCCL)
local View = FoundationModule.View
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local MemoResult = ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), Text (copy), FFlagHelpPageCCLModule (copy)
	return ReactModule.createElement(View, {
		tag = "col align-y-center align-x-left size-full-0 auto-y padding-x-small padding-y-small",
		LayoutOrder = Frame.LayoutOrder
	}, {
		ReactModule.createElement(Text, {
			key = "title-text",
			tag = {
				["auto-xy text-title-small text-wrap text-align-x-left"] = FFlagHelpPageCCLModule,
				["auto-xy text-title-medium text-wrap text-align-x-left"] = not FFlagHelpPageCCLModule
			},
			textStyle = UseTokensFunction().Color.Extended.White.White_100,
			Text = UseLocalizationFunction({ title = Frame.title }).title
		})
	})
end)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), MemoResult (copy), KeyboardActionModule (copy), View (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), MemoResult (upval), p1 (copy), KeyboardActionModule (upval)
		local Elements = {}
		table.insert(Elements, ReactModule.createElement(MemoResult, {
			LayoutOrder = 0,
			title = p1.group.label,
			key = "groupTitle-" .. p1.group.id
		}))
		
		for _, Control in p1.controls do
			if Control.keyboardInput ~= nil then
				table.insert(Elements, (ReactModule.createElement(KeyboardActionModule, {
					control = Control,
					LayoutOrder = Control.keyboardInput.layoutOrder,
					key = Control.label .. Control.keyboardInput.layoutOrder
				})))
			end
		end
		return Elements
	end, { p1.controls, p1.group })
	
	return ReactModule.createElement(View, {
		tag = "col align-y-top align-x-center size-full gap-xxsmall",
		testId = "KeyboardGroup",
		LayoutOrder = p1.group.layoutOrder
	}, UseMemoResult)
end)