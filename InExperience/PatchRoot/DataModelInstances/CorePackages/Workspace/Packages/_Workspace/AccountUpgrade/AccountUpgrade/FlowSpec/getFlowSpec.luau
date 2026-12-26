-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeFieldModule = require(AccountUpgrade.AccountUpgradeField)
local AccountUpgradeFlowModule = require(AccountUpgrade.AccountUpgradeFlow)
local Map = {
	[AccountUpgradeFlowModule.Pioneer] = {
		canDismiss = true,
		signsOutOnDismiss = false,
		upgradeType = "Pioneer",
		titleTextKey = "Authentication.SignUp.Header.SetUpYourRobloxAccount",
		subtitleTextKey = "Authentication.SignUp.Subtitle.YourProgressCarriesOver",
		submitTextKey = "Authentication.Login.Action.Save",
		requiredFields = {
			AccountUpgradeFieldModule.Birthday,
			AccountUpgradeFieldModule.Username,
			AccountUpgradeFieldModule.Password
		},
		optionalFields = {
			AccountUpgradeFieldModule.Email,
			AccountUpgradeFieldModule.Gender
		}
	},
	[AccountUpgradeFlowModule.PioneerU13] = {
		canDismiss = false,
		signsOutOnDismiss = false,
		upgradeType = "PioneerU13",
		titleTextKey = "Authentication.SignUp.Header.SetUpYourRobloxAccount",
		subtitleTextKey = "Authentication.SignUp.Subtitle.YourProgressCarriesOver",
		submitTextKey = "Authentication.Login.Action.Save",
		requiredFields = {
			AccountUpgradeFieldModule.Username,
			AccountUpgradeFieldModule.Password
		},
		optionalFields = { AccountUpgradeFieldModule.Gender }
	},
	[AccountUpgradeFlowModule.OAuth] = {
		canDismiss = true,
		signsOutOnDismiss = true,
		upgradeType = "OAuth",
		titleTextKey = "Authentication.SignUp.Header.OneLastThing",
		subtitleTextKey = "Authentication.SignUp.Subtitle.AddYourBirthday",
		submitTextKey = "Authentication.SignUp.Action.CreateAccountSentenceCase",
		legalTextKey = "Authentication.SignUp.Description.SignUpAgreement.CreateAnAccount",
		fitsDialogToContent = true,
		showsMarketingConsent = true,
		requiredFields = {
			AccountUpgradeFieldModule.Birthday,
			AccountUpgradeFieldModule.Username
		},
		optionalFields = { AccountUpgradeFieldModule.Gender }
	},
	[AccountUpgradeFlowModule.Signup] = {
		canDismiss = true,
		signsOutOnDismiss = false,
		upgradeType = "Signup",
		titleTextKey = "Authentication.SignUp.Action.CreateAccountSentenceCase",
		subtitleTextKey = nil,
		submitTextKey = "Authentication.SignUp.Action.Create",
		legalTextKey = "Authentication.SignUp.Description.SignUpAgreement.CreateAnAccount",
		linkedAccountLegalTextKey = "Authentication.SignUp.Description.VerificationLinkingText.VariableButtonName",
		boldFieldLabels = true,
		capturesAuditContent = true,
		hostReportsSubmit = true,
		requiredFields = {
			AccountUpgradeFieldModule.Birthday,
			AccountUpgradeFieldModule.Username,
			AccountUpgradeFieldModule.Password
		},
		optionalFields = { AccountUpgradeFieldModule.Gender }
	}
}

return function(p1)
	-- upvalues: Map (copy)
	return Map[p1]
end