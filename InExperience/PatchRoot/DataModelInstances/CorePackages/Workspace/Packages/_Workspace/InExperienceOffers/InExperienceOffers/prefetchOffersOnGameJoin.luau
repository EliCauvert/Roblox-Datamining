-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local FFlagEnableOffersPrefetch = require(InExperienceOffers.Parent.SharedFlags).FFlagEnableOffersPrefetch
local FIntOffersPrefetchDelayMsModule = require(InExperienceOffers.Flags.FIntOffersPrefetchDelayMs)
local FStringOffersPrefetchFeatureKeysModule = require(InExperienceOffers.Flags.FStringOffersPrefetchFeatureKeys)
local GetOffersStoreModule = require(InExperienceOffers.Stores.GetOffersStore)
local _ = require(InExperienceOffers.Enums.FeatureKey)
local WhenJoinSettlesModule = require(InExperienceOffers.JoinLifecycle.whenJoinSettles)
local SchedulePrefetchDelayModule = require(InExperienceOffers.JoinLifecycle.schedulePrefetchDelay)
local OffersDebugLoggerModule = require(InExperienceOffers.Internal.OffersDebugLogger)
local function parseFeatureKeys(Text: string)
	local SSes = {}
	
	for _, Value in string.split(Text, ",") do
		local SS = Value:match("^%s*(.-)%s*$")
		
		if SS and SS ~= "" then
			table.insert(SSes, SS)
		end
	end
	return SSes
end

local v1 = parseFeatureKeys(FStringOffersPrefetchFeatureKeysModule)

local function triggerFetch()
	-- upvalues: v1 (copy), GetOffersStoreModule (copy)
	if #v1 ~= 0 then
		GetOffersStoreModule(false).fetchOffers(v1)
	end
end

return function()
	-- upvalues: FFlagEnableOffersPrefetch (copy), OffersDebugLoggerModule (copy), WhenJoinSettlesModule (copy), FIntOffersPrefetchDelayMsModule (copy), v1 (copy), GetOffersStoreModule (copy), SchedulePrefetchDelayModule (copy), triggerFetch (copy)
	if FFlagEnableOffersPrefetch then
		OffersDebugLoggerModule.log("prefetchOffersOnGameJoin: waiting for join to settle")
		WhenJoinSettlesModule(function(p1)
			-- upvalues: OffersDebugLoggerModule (upval), FIntOffersPrefetchDelayMsModule (upval), v1 (upval), GetOffersStoreModule (upval), SchedulePrefetchDelayModule (upval), triggerFetch (upval)
			OffersDebugLoggerModule.logLazy(function(): string
				-- upvalues: p1 (copy)
				return "prefetchOffersOnGameJoin: join settled path=" .. p1
			end)
			
			if not (FIntOffersPrefetchDelayMsModule <= 0) then
				SchedulePrefetchDelayModule(FIntOffersPrefetchDelayMsModule / 1000, triggerFetch)
			elseif #v1 ~= 0 then
				GetOffersStoreModule(false).fetchOffers(v1)
			end
		end)
	end
end