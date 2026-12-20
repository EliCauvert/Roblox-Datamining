local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AgeVerificationOverlayDataStoreModule = require(Games.Generated.DataStores.AgeVerificationOverlayDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("AgeVerificationOverlay fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), AgeVerificationOverlayDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("gets the universe's overlay settings and keeps the voice fields", function()
		-- upvalues: Callback (upval), AgeVerificationOverlayDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return {
				ok = true,
				status = 200,
				body = "{\"showAgeVerificationOverlay\":false,\"showVoiceOptInOverlay\":true,\"elegibleToSeeVoiceUpsell\":true,\"voiceSettings\":{\"isVoiceEnabled\":true},\"universePlaceVoiceEnabledSettings\":{\"isPlaceEnabledForVoice\":true,\"isUniverseEnabledForVoice\":true,\"isUniverseEnabledForAvatarVideo\":false}}",
				headers = {}
			}
		end)
		local _42AndFetch = AgeVerificationOverlayDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(1)
		ExpectFunction(List[1].url).toBe("https://voice.roblox.com/v1/settings/verify/show-age-verification-overlay/42")
		ExpectFunction(List[1].method).toBe("GET")
		ExpectFunction(_42AndFetch.data(false)).toEqual({
			isPlaceEnabledForVoice = true,
			isUniverseEnabledForVoice = true,
			isVoiceEnabled = true,
			showVoiceOptInOverlay = true,
			isUniverseEnabledForAvatarVideo = false,
			elegibleToSeeVoiceUpsell = true
		})
	end)
	ItFunction("reads voice as off without voiceSettings and fails a response without the overlay settings", function()
		-- upvalues: Callback (upval), AgeVerificationOverlayDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local list = {
			"{\"showAgeVerificationOverlay\":false,\"showVoiceOptInOverlay\":false,\"elegibleToSeeVoiceUpsell\":false,\"universePlaceVoiceEnabledSettings\":{\"isPlaceEnabledForVoice\":true,\"isUniverseEnabledForVoice\":true,\"isUniverseEnabledForAvatarVideo\":false}}",
			"{}"
		}
		local Count = 0
		CallbackResult.respond(function(_)
			-- upvalues: Count (ref), list (copy)
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = list[Count],
				headers = {}
			}
		end)
		local _42AndFetch = AgeVerificationOverlayDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(1)
		local DataResult = _42AndFetch.data(false)
		ExpectFunction(DataResult and DataResult.isVoiceEnabled).toBe(false)
		local _43AndFetch = AgeVerificationOverlayDataStoreModule.get().getAndFetch("43")
		CallbackResult.advance(1)
		ExpectFunction(_43AndFetch.status(false)).toBe("Failed")
	end)
end)