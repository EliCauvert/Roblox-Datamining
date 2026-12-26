-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent

return RoduxModule.createReducer({
	numFeedbackSubmissionAttempts = nil,
	showHelpModal = false,
	showOnboardingModal = true,
	sourceLanguageName = ""
}, {
	[require(Parent.Actions.IncrementFeedbackSubmissionAttempts).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			numFeedbackSubmissionAttempts = p2.numFeedbackSubmissionAttempts
		})
	end,
	[require(Parent.Actions.ShowHelpModal).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { showHelpModal = p2.helpModalVisible })
	end,
	[require(Parent.Actions.ShowOnboardingModal).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { showOnboardingModal = p2.onboardingModalVisible })
	end,
	[require(Parent.Actions.SetSourceLanguageName).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { sourceLanguageName = p2.sourceLanguageName })
	end
})