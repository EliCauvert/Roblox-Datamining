-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local InExperienceLocalesModule = require(Parent.InExperienceLocales)
local SignalsModule = require(Parent.Signals)
local ExperienceGuidelinesRatingDisplayMocksModule = require(Parent.DataHydration.ExperienceGuidelinesRatingDisplayMocks)
local LocalizationService = game:GetService("LocalizationService")

return {
	makeAnimationBindings = function()
		-- upvalues: ReactModule (copy)
		return {
			keyart = {
				rotation = ReactModule.createBinding(15),
				sizeScale = ReactModule.createBinding(1),
				coverTransparency = ReactModule.createBinding(1)
			},
			frame = {
				rotation = ReactModule.createBinding(-15),
				sizeScale = ReactModule.createBinding(1),
				groupTransparency = ReactModule.createBinding(0)
			},
			title = {
				reveal = ReactModule.createBinding(1),
				slide = ReactModule.createBinding(UDim.new(0, 0))
			},
			creator = {
				reveal = ReactModule.createBinding(1),
				slide = ReactModule.createBinding(UDim.new(0, 0))
			},
			verified = { reveal = ReactModule.createBinding(1) }
		}
	end,
	makeStatusPanelProps = function(List)
		local Data = {
			status = "",
			statusText = "",
			queuePosition = nil,
			queueTreatment = nil,
			followUserId = 0,
			isSubjectToChinaPolicies = false,
			onAutoJoinNewServer = function() end,
			onJoinNewServer = function() end,
			onJoinTheLine = function() end,
			onShowConnectionHealth = function() end
		}
		
		if List then
			for i, Value in List do
				Data[i] = Value
			end
		end
		return Data
	end,
	makeRatingDisplay = function(List)
		-- upvalues: SignalsModule (copy), ExperienceGuidelinesRatingDisplayMocksModule (copy)
		local Data = {
			controller = {
				getPhase = SignalsModule.createSignal("Displaying"),
				getDisplayRating = SignalsModule.createSignal(ExperienceGuidelinesRatingDisplayMocksModule.PEGI_7),
				reportPresented = function() end
			},
			requestDismiss = function(Callback: () -> ())
				Callback()
			end,
			registerSlot = function() end,
			getSlotHidden = SignalsModule.createSignal(false),
			getCompact = SignalsModule.createSignal(false),
			destroy = function() end
		}
		
		if List then
			for i, Value in List do
				Data[i] = Value
			end
		end
		return Data
	end,
	renderWithFoundation = function(Callback, Subject)
		-- upvalues: ReactModule (copy), FoundationModule (copy), LocalizationModule (copy), InExperienceLocalesModule (copy), LocalizationService (copy)
		return Callback(ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
			Localization = ReactModule.createElement(LocalizationModule.LocalizationProvider, {
				localization = InExperienceLocalesModule.Localization.new(LocalizationService.RobloxLocaleId)
			}, { Subject = Subject })
		}))
	end
}