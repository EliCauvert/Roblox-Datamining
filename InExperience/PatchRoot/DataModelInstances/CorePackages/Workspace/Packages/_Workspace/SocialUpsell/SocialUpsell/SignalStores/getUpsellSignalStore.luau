-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local _ = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local _ = require(SocialUpsell.Enum.SocialUpsellType)
local _ = require(SocialUpsell.Types)
local v1 = nil

local function createUpsellSignalStore()
	-- upvalues: SignalsModule (copy), CryoModule (copy)
	local T = {}
	
	local function getOrCreateUpsellBannerDataStore(Key) --[[ Line: 40 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), SignalsModule (upval)
		local Entry = T[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { getBannerData = Signal, setBannerData = Signal2 }
			T[Key] = Entry
		end
		return Entry
	end
	
	return {
		getUpsellBannerDataGetter = function(p1)
			-- upvalues: T (copy), SignalsModule (upval), getOrCreateUpsellBannerDataStore (copy)
			return getOrCreateUpsellBannerDataStore(p1).getBannerData
		end,
		setUpsellBannerData = function(p1, p2, p3)
			-- upvalues: T (copy), SignalsModule (upval), CryoModule (upval), getOrCreateUpsellBannerDataStore (copy)
			getOrCreateUpsellBannerDataStore(p1).setBannerData(function(p4)
				-- upvalues: p3 (copy), CryoModule (upval), p2 (copy)
				local JoinResult = CryoModule.Dictionary.join(p4 or {}, {
					[p2] = if p3 == nil then CryoModule.None else { isVisible = true }
				})
				
				return if next(JoinResult) == nil then nil else JoinResult
			end)
		end
	}
end

return function()
	-- upvalues: v1 (ref), SignalsModule (copy), createUpsellSignalStore (copy)
	if v1 == nil then
		v1 = SignalsModule.createComputed(createUpsellSignalStore)(false)
	end
	return v1
end