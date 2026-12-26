-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local SetPromptStateModule = require(Parent.Actions.SetPromptState)
local PromptStateModule = require(Parent.Enums.PromptState)
local PurchaseWarningModule = require(Parent.Enums.PurchaseWarning)
local LaunchRobuxUpsellModule = require(Parent.Thunks.launchRobuxUpsell)
local ThunkModule = require(Parent.Thunk)

return function(ParentalConsentWarningPaymentModal13To)
	-- upvalues: ThunkModule (copy), PurchaseWarningModule (copy), SetPromptStateModule (copy), PromptStateModule (copy), LaunchRobuxUpsellModule (copy)
	return ThunkModule.new(script.Name, {}, function(p1, _)
		-- upvalues: ParentalConsentWarningPaymentModal13To (copy), PurchaseWarningModule (upval), SetPromptStateModule (upval), PromptStateModule (upval), LaunchRobuxUpsellModule (upval)
		if ParentalConsentWarningPaymentModal13To == PurchaseWarningModule.U13PaymentModal then
			return p1:dispatch(SetPromptStateModule(PromptStateModule.U13PaymentModal))
		elseif ParentalConsentWarningPaymentModal13To == PurchaseWarningModule.U13MonthlyThreshold1Modal then
			return p1:dispatch(SetPromptStateModule(PromptStateModule.U13MonthlyThreshold1Modal))
		elseif ParentalConsentWarningPaymentModal13To == PurchaseWarningModule.RequireEmailVerification then
			return p1:dispatch(SetPromptStateModule(PromptStateModule.RequireEmailVerification))
		elseif ParentalConsentWarningPaymentModal13To == PurchaseWarningModule.U13MonthlyThreshold2Modal then
			return p1:dispatch(SetPromptStateModule(PromptStateModule.U13MonthlyThreshold2Modal))
		elseif ParentalConsentWarningPaymentModal13To == PurchaseWarningModule.ParentalConsentWarningPaymentModal13To17 then
			return p1:dispatch(SetPromptStateModule(PromptStateModule.ParentalConsentWarningPaymentModal13To17))
		else
			return p1:dispatch(LaunchRobuxUpsellModule())
		end
	end)
end