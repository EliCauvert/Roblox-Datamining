-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local LocalizationService = game:GetService("LocalizationService")
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local ReactModule = require(Parent.React)
local RobloxAppLocalesModule = require(Parent.RobloxAppLocales)
local SetReplaceableToastMessageFunction = require(Parent.ToastRodux).Thunks.SetReplaceableToastMessage
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ListenForMomentShareBroadcastModule = require(script.Parent.listenForMomentShareBroadcast)

return function()
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), ExperienceService (copy), ListenForMomentShareBroadcastModule (copy), RobloxAppLocalesModule (copy), LocalizationService (copy), SetReplaceableToastMessageFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	ReactModule.useEffect(function()
		-- upvalues: ExperienceService (upval), ListenForMomentShareBroadcastModule (upval), RobloxAppLocalesModule (upval), LocalizationService (upval), UseDispatchResult (copy), SetReplaceableToastMessageFunction (upval)
		local Flag = false
		local RegisterForExperienceJoinResult = ExperienceService:RegisterForExperienceJoin(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		local RegisterForExperienceLeaveResult = ExperienceService:RegisterForExperienceLeave(function()
			-- upvalues: Flag (ref)
			Flag = false
		end)
		local v1 = nil
		local ListenForMomentShareBroadcastModuleResult = ListenForMomentShareBroadcastModule({
			localize = function(p1)
				-- upvalues: v1 (ref), RobloxAppLocalesModule (upval), LocalizationService (upval)
				local v2 = v1 or RobloxAppLocalesModule.Localization.new(LocalizationService.RobloxLocaleId)
				v1 = v2
				
				return v2:Format(p1)
			end,
			showToast = function(ToastMessage, p1)
				-- upvalues: UseDispatchResult (upval), SetReplaceableToastMessageFunction (upval)
				UseDispatchResult(SetReplaceableToastMessageFunction({ isLocalized = true, toastMessage = ToastMessage }, p1))
			end,
			shouldIgnore = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		})
		
		return function()
			-- upvalues: ListenForMomentShareBroadcastModuleResult (copy), RegisterForExperienceJoinResult (copy), RegisterForExperienceLeaveResult (copy)
			ListenForMomentShareBroadcastModuleResult()
			
			if RegisterForExperienceJoinResult then
				RegisterForExperienceJoinResult:Disconnect()
			end
			if RegisterForExperienceLeaveResult then
				RegisterForExperienceLeaveResult:Disconnect()
			end
		end
	end, { UseDispatchResult })
	
	return nil
end