local JestGlobalsModule = require(script:FindFirstAncestor("GamePlayButton").Parent.Dev.JestGlobals)
local GetPlayButtonStateModule = require(script.Parent.getPlayButtonState)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(List)
	local config = {
		isLoading = false,
		playability = nil,
		productInfo = nil,
		isPlayableWhenLoading = false,
		disablePlayableWhenLoading = false,
		shouldShowVpcPlayButtonUpsells = false,
		partySize = 0,
		isInvitePending = false,
		maxPlayers = nil
	}
	
	for i, value in List do
		config[i] = value
	end
	return config
end

DescribeFunction("getPlayButtonState", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetPlayButtonStateModule (copy)
	ItFunction("SHOULD map each playability status to its state", function()
		-- upvalues: ExpectFunction (upval), GetPlayButtonStateModule (upval)
		local config = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i, value in { playability = { isPlayable = true } } do
			config[i] = value
		end
		ExpectFunction(GetPlayButtonStateModule(config)).toBe("Playable")
		local config1 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i1, value1 in {
			playability = {
				isPlayable = false,
				playabilityStatus = "PurchaseRequired"
			},
			productInfo = { isForSale = true }
		} do
			config1[i1] = value1
		end
		ExpectFunction(GetPlayButtonStateModule(config1)).toBe("PaidAccess")
		local config2 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i2, value2 in {
			playability = {
				isPlayable = false,
				playabilityStatus = "FiatPurchaseRequired"
			},
			productInfo = { isForSale = true }
		} do
			config2[i2] = value2
		end
		ExpectFunction(GetPlayButtonStateModule(config2)).toBe("FiatPaidAccess")
		local config3 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i3, value3 in {
			playability = {
				isPlayable = false,
				playabilityStatus = "PurchaseRequired"
			},
			productInfo = { isForSale = false }
		} do
			config3[i3] = value3
		end
		ExpectFunction(GetPlayButtonStateModule(config3)).toBe("UnplayableOther")
		local config4 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i4, value4 in {
			playability = {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityAgeCheckRequired"
			}
		} do
			config4[i4] = value4
		end
		ExpectFunction(GetPlayButtonStateModule(config4)).toBe("ActionNeeded")
		local config5 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i5, value5 in {
			playability = {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls"
			}
		} do
			config5[i5] = value5
		end
		ExpectFunction(GetPlayButtonStateModule(config5)).toBe("UnplayableOther")
		local config6 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i6, value6 in {
			shouldShowVpcPlayButtonUpsells = true,
			playability = {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls"
			}
		} do
			config6[i6] = value6
		end
		ExpectFunction(GetPlayButtonStateModule(config6)).toBe("ActionNeeded")
		local config7 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i7, value7 in {
			playability = { isPlayable = false, playabilityStatus = "Other" }
		} do
			config7[i7] = value7
		end
		ExpectFunction(GetPlayButtonStateModule(config7)).toBe("UnplayableOther")
	end)
	ItFunction("SHOULD play when the fetch failed, and read Loading unless shown as Playable", function()
		-- upvalues: ExpectFunction (upval), GetPlayButtonStateModule (upval)
		local config = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i, value in {} do
			config[i] = value
		end
		ExpectFunction(GetPlayButtonStateModule(config)).toBe("Playable")
		local config1 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i1, value1 in { isLoading = true } do
			config1[i1] = value1
		end
		ExpectFunction(GetPlayButtonStateModule(config1)).toBe("Loading")
		local config2 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i2, value2 in { isLoading = true, isPlayableWhenLoading = true } do
			config2[i2] = value2
		end
		ExpectFunction(GetPlayButtonStateModule(config2)).toBe("Playable")
		local config3 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i3, value3 in {
			isLoading = true,
			isPlayableWhenLoading = true,
			disablePlayableWhenLoading = true
		} do
			config3[i3] = value3
		end
		ExpectFunction(GetPlayButtonStateModule(config3)).toBe("Loading")
	end)
	ItFunction("SHOULD turn Playable into the party states in a party of two or more", function()
		-- upvalues: ExpectFunction (upval), GetPlayButtonStateModule (upval)
		local Playability = { isPlayable = true }
		local config = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i, value in { partySize = 2, playability = Playability } do
			config[i] = value
		end
		ExpectFunction(GetPlayButtonStateModule(config)).toBe("PlayableWithParty")
		local config1 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i1, value1 in {
			partySize = 2,
			isInvitePending = true,
			playability = Playability
		} do
			config1[i1] = value1
		end
		ExpectFunction(GetPlayButtonStateModule(config1)).toBe("WaitingForParty")
		local config2 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i2, value2 in { partySize = 2, maxPlayers = 1, playability = Playability } do
			config2[i2] = value2
		end
		ExpectFunction(GetPlayButtonStateModule(config2)).toBe("Playable")
		local config3 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i3, value3 in { partySize = 1, playability = Playability } do
			config3[i3] = value3
		end
		ExpectFunction(GetPlayButtonStateModule(config3)).toBe("Playable")
		local config4 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i4, value4 in {
			isLoading = true,
			isPlayableWhenLoading = true,
			partySize = 2,
			maxPlayers = 1
		} do
			config4[i4] = value4
		end
		ExpectFunction(GetPlayButtonStateModule(config4)).toBe("PlayableWithParty")
		local config5 = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i5, value5 in { partySize = 2, playability = { isPlayable = false } } do
			config5[i5] = value5
		end
		ExpectFunction(GetPlayButtonStateModule(config5)).toBe("UnplayableOther")
	end)
	ItFunction("SHOULD load while the Fiat prepare-purchase request runs, even when Loading reads as Playable", function()
		-- upvalues: ExpectFunction (upval), GetPlayButtonStateModule (upval)
		local config = {
			isLoading = false,
			playability = nil,
			productInfo = nil,
			isPlayableWhenLoading = false,
			disablePlayableWhenLoading = false,
			shouldShowVpcPlayButtonUpsells = false,
			partySize = 0,
			isInvitePending = false,
			maxPlayers = nil
		}
		
		for i, value in {
			isPreparingPurchase = true,
			isPlayableWhenLoading = true,
			playability = { isPlayable = true }
		} do
			config[i] = value
		end
		ExpectFunction(GetPlayButtonStateModule(config)).toBe("Loading")
	end)
end)