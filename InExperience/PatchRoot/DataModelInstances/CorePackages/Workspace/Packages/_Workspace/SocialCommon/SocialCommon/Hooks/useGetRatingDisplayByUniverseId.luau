local Parent = script:FindFirstAncestor("SocialCommon").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.DataHydrationTypes)
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local config = {
	data = SignalsModule.createSignal(nil),
	status = SignalsModule.createSignal("Ready")
}

return function(p1)
	-- upvalues: ReactModule (copy), FFlagExperienceGuidelinesRatingDisplayStoreModule (copy), config (copy), ExperienceGuidelinesModule (copy), SignalsReactModule (copy)
	local Number = if p1 == nil then nil else tonumber(p1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagExperienceGuidelinesRatingDisplayStoreModule (upval), Number (copy), config (upval), ExperienceGuidelinesModule (upval)
		return if FFlagExperienceGuidelinesRatingDisplayStoreModule and Number ~= nil then ExperienceGuidelinesModule.getExperienceGuidelinesStore().getAndFetchRatingDisplay(Number) else config
	end, { Number })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.status)
	local DisplayRating = if UseSignalStateResult then UseSignalStateResult.displayRating else nil
	
	if DisplayRating and DisplayRating.sourceType ~= "RATING_SOURCE_TYPE_RA" then
		DisplayRating = nil
	end
	return DisplayRating, UseSignalStateResult1
end