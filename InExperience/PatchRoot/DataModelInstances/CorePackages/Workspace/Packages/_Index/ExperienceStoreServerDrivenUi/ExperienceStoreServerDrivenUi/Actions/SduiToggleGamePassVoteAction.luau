-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local DataHydrationModule = require(Parent.DataHydration)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local GetSduiPageEntrySnackbarStoreFunction = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local FFlagGameItemDetailsHideErrorSnackbarIconModule = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsHideErrorSnackbarIcon)
local FFlagGameItemDetailsBuyGamePassVoteMessageModule = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsBuyGamePassVoteMessage)
local Config = {
	FloodCheckThresholdMet = "Feature.Toast.VoteError.FloodCheckThresholdMet"
}

if FFlagGameItemDetailsBuyGamePassVoteMessageModule then
	Config.BuyGamePass = "Feature.VotingPanel.Label.BuyGamePassMessage"
end
local function showVoteErrorSnackbar(p1, ReasonForNotVoteable)
	-- upvalues: Config (copy), GetSduiPageEntrySnackbarStoreFunction (copy), FFlagGameItemDetailsHideErrorSnackbarIconModule (copy), FoundationModule (copy), SduiErrorType (copy), SduiActionType (copy)
	local ConfigKey = p1.configKey
	
	if ConfigKey == nil then return end
	local Setting = ReasonForNotVoteable and Config[ReasonForNotVoteable] or "Feature.Toast.VoteError.NotSaved"
	local Success, Result = pcall(function()
		-- upvalues: GetSduiPageEntrySnackbarStoreFunction (upval), ConfigKey (copy), p1 (copy), Setting (copy), FFlagGameItemDetailsHideErrorSnackbarIconModule (upval), FoundationModule (upval)
		GetSduiPageEntrySnackbarStoreFunction().show(ConfigKey, {
			title = p1.dependencies.localization:Format(Setting),
			icon = if FFlagGameItemDetailsHideErrorSnackbarIconModule then nil else FoundationModule.Enums.IconName.X
		})
	end)
	
	if not Success then
		p1.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
			name = SduiActionType.ToggleGamePassVote,
			message = tostring(Result)
		}, p1.appPage)
	end
end

local Effects = {}

return function(p1, _, p2)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), DataHydrationModule (copy), Effects (copy), SignalsModule (copy), showVoteErrorSnackbar (copy)
	local ActionParams = p1 and p1.actionParams
	
	if ActionParams == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			name = SduiActionType.ToggleGamePassVote
		}, p2.appPage)
		
		return
	end
	local GamePassId = ActionParams.gamePassId
	local VoteDirection = ActionParams.voteDirection
	
	if GamePassId == nil or typeof(VoteDirection) ~= "boolean" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing gamePassId or voteDirection",
			name = SduiActionType.ToggleGamePassVote
		}, p2.appPage)
		
		return
	end
	local Text = tostring(GamePassId)
	local GamePassVoteStore = DataHydrationModule.Game.getGamePassVoteStore(false)
	local DataResult = GamePassVoteStore.getGamePassVote(Text).data(false)
	local UserVote = if DataResult then DataResult.userVote else nil
	local UpdateUserVoteResult = GamePassVoteStore.updateUserVote(Text, if UserVote == VoteDirection then nil else VoteDirection, ActionParams.isOwned == false)
	local T = {}
	local Flag = false
	
	local function stopWatching() --[[ Line: 98 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), Effects (upval), T (copy)
		Flag = true
		local Effect: () -> () = Effects[T]
		Effects[T] = nil
		
		if Effect then
			Effect()
		end
	end
	
	local Effect: () -> () = SignalsModule.createEffect(function(p3)
		-- upvalues: UpdateUserVoteResult (copy), Flag (ref), Effects (upval), T (copy), showVoteErrorSnackbar (upval), p2 (copy), stopWatching (copy)
		local UpdateUserVoteResultResult = UpdateUserVoteResult(p3)
		
		if UpdateUserVoteResultResult == nil then return end
		stopWatching()
		if UpdateUserVoteResultResult.type == "error" then
			showVoteErrorSnackbar(p2, UpdateUserVoteResultResult.reasonForNotVoteable)
		end
	end)
	
	if Flag then
		Effect()
	else
		Effects[T] = Effect
	end
end