local JestGlobalsModule = require(script:FindFirstAncestor("Squads").Parent.Dev.JestGlobals)
local MergePartyModule = require(script.Parent.mergeParty)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(p1, p2)
	-- upvalues: MergePartyModule (copy)
	return (MergePartyModule(p1, p2))
end

local function party(p1)
	local config = {
		squadId = "party-1",
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		members = { { userId = 1 }, { userId = 2 } },
		invitees = {}
	}
	local P2 = p1 or {}
	for i, value in P2 do
		config[i] = value
	end
	return config
end

DescribeFunction("mergeParty", function()
	-- upvalues: party (copy), ItFunction (copy), ExpectFunction (copy), MergePartyModule (copy)
	local PartyResult = party()
	ItFunction("ignores a deleted copy of another party", function()
		-- upvalues: ExpectFunction (upval), MergePartyModule (upval), PartyResult (copy), party (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({
			squadId = "party-2",
			deletedAtTime = "2024-02-01T00:00:00Z"
		})))).toBe(PartyResult)
		ExpectFunction(MergePartyModule(nil, (party({ deletedAtTime = "2024-02-01T00:00:00Z" })))).toBe(nil)
	end)
	ItFunction("ends the party on a deleted copy of it", function()
		-- upvalues: ExpectFunction (upval), MergePartyModule (upval), PartyResult (copy), party (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({ deletedAtTime = "2024-02-01T00:00:00Z" })))).toBe(nil)
	end)
	ItFunction("takes a copy with a newer updatedAtTime", function()
		-- upvalues: party (upval), ExpectFunction (upval), PartyResult (copy), MergePartyModule (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({ updatedAtTime = "2024-01-01T00:00:20Z" }))).updatedAtTime).toBe("2024-01-01T00:00:20Z")
		ExpectFunction(MergePartyModule(PartyResult, (party({ updatedAtTime = "2023-12-31T00:00:00Z" })))).toBe(PartyResult)
	end)
	ItFunction("at the same time takes a new parent channel, other members, other invitees or other permissions", function()
		-- upvalues: ExpectFunction (upval), PartyResult (copy), party (upval), MergePartyModule (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({ parentChannelId = "channel-2" }))).parentChannelId).toBe("channel-2")
		ExpectFunction(#MergePartyModule(PartyResult, (party({ members = { { userId = 1 } } }))).members).toBe(1)
		ExpectFunction(#MergePartyModule(PartyResult, (party({ invitees = { { userId = 3, invitedAtTimestampMs = 5 } } }))).invitees).toBe(1)
		ExpectFunction(MergePartyModule(PartyResult, (party({ selfPermissions = { canSeeRegroupJoinButton = true } }))).selfPermissions).never.toBe(nil)
		ExpectFunction(MergePartyModule(PartyResult, (party()))).toBe(PartyResult)
	end)
	ItFunction("takes another party unless it shares the parent channel and is not newer", function()
		-- upvalues: ExpectFunction (upval), PartyResult (copy), party (upval), MergePartyModule (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({ squadId = "party-2", parentChannelId = "channel-9" }))).squadId).toBe("party-2")
		ExpectFunction(MergePartyModule(PartyResult, (party({ squadId = "party-2" })))).toBe(PartyResult)
		ExpectFunction(MergePartyModule(PartyResult, (party({
			squadId = "party-2",
			createdAtTime = "2024-01-02T00:00:00Z"
		}))).squadId).toBe("party-2")
	end)
	ItFunction("keeps the member list table when its contents did not change", function()
		-- upvalues: party (upval), ExpectFunction (upval), PartyResult (copy), MergePartyModule (upval)
		ExpectFunction(MergePartyModule(PartyResult, (party({ updatedAtTime = "2024-01-01T00:00:20Z" }))).members).toBe(PartyResult.members)
	end)
end)