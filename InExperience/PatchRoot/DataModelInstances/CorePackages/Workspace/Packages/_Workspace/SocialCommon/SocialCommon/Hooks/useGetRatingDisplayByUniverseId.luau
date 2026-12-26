-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.DataHydrationTypes)
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local FFlagExperienceGuidelinesRatingDisplayStoreModule = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local Config = {
	data = SignalsModule.createSignal(nil),
	status = SignalsModule.createSignal("Ready")
}

return function(p1)
	-- upvalues: ReactModule (copy), FFlagExperienceGuidelinesRatingDisplayStoreModule (copy), Config (copy), ExperienceGuidelinesModule (copy), SignalsReactModule (copy)
	local Number = if p1 == nil then nil else tonumber(p1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagExperienceGuidelinesRatingDisplayStoreModule (upval), Number (copy), Config (upval), ExperienceGuidelinesModule (upval)
		if FFlagExperienceGuidelinesRatingDisplayStoreModule and Number ~= nil then
			return ExperienceGuidelinesModule.getExperienceGuidelinesStore().getAndFetchRatingDisplay(Number)
		else
			return Config
		end
	end, { Number })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.status)
	local DisplayRating = if UseSignalStateResult then UseSignalStateResult.displayRating else nil
	
	if DisplayRating and DisplayRating.sourceType ~= "RATING_SOURCE_TYPE_RA" then
		DisplayRating = nil
	end
	return DisplayRating, UseSignalStateResult1
end