-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("RoduxSquads").Parent
local SquadInviteeModelModule = require(script.Parent.SquadInviteeModel)
local SquadMemberModelModule = require(script.Parent.SquadMemberModel)
local SquadSelfPermissionsModelModule = require(script.Parent.SquadSelfPermissionsModel)
local CryoModule = require(Parent.Cryo)
local TModule = require(Parent.t)
local FFlagEnableSquadRegroupExperimentation = require(Parent.SharedFlags).FFlagEnableSquadRegroupExperimentation
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function tryGetSquadId(p1)
	return p1.groupUpId or p1.squadId
end

function Module.mock(p1)
	-- upvalues: CryoModule (copy), SquadMemberModelModule (copy), SquadInviteeModelModule (copy), Module (copy), FFlagEnableSquadRegroupExperimentation (copy)
	local p2 = p1 or {}
	local MapResult = CryoModule.List.map(p2.members or { { userId = 1234 } }, function(p3)
		-- upvalues: SquadMemberModelModule (upval)
		return SquadMemberModelModule.mock(p3)
	end)
	local MapResult1 = CryoModule.List.map(p2.invitees or { { userId = 2345, invitedAtTimestampMs = 3333333 } }, function(p3)
		-- upvalues: SquadInviteeModelModule (upval)
		return SquadInviteeModelModule.mock(p3)
	end)
	local Flags = {
		canSeeRegroupPromptToast = false,
		canSeeRegroupJoinButton = false
	}
	
	return (Module.new({
		squadId = tryGetSquadId(p2) or "12345",
		initiatorId = p2.initiatorId or 54321,
		createdAtTime = p2.createdAtTime or "2024-07-19T21:02:47.777+00:00",
		updatedAtTime = p2.updatedAtTime or "2024-07-19T21:02:47.777+00:00",
		deletedAtTime = p2.deletedAtTime,
		parentChannelId = p2.parentChannelId or "23456",
		members = MapResult,
		invitees = MapResult1,
		selfPermissions = if FFlagEnableSquadRegroupExperimentation then p2.selfPermissions or Flags else nil
	}))
end

function Module.format(p1)
	-- upvalues: CryoModule (copy), SquadMemberModelModule (copy), SquadInviteeModelModule (copy), Module (copy), FFlagEnableSquadRegroupExperimentation (copy)
	return (Module.new({
		createdAtTime = p1.createdAtTime,
		deletedAtTime = p1.deletedAtTime,
		initiatorId = p1.initiatorId,
		invitees = CryoModule.List.map(p1.invitees, function(p2)
			-- upvalues: SquadInviteeModelModule (upval)
			return SquadInviteeModelModule.format(p2)
		end),
		members = CryoModule.List.map(p1.members, function(p2)
			-- upvalues: SquadMemberModelModule (upval)
			return SquadMemberModelModule.format(p2)
		end),
		parentChannelId = p1.parentChannelId,
		squadId = tryGetSquadId(p1),
		updatedAtTime = p1.updatedAtTime,
		selfPermissions = if FFlagEnableSquadRegroupExperimentation then p1.selfPermissions else nil
	}))
end

Module.isValid = TModule.strictInterface({
	createdAtTime = TModule.string,
	deletedAtTime = TModule.optional(TModule.string),
	initiatorId = TModule.number,
	invitees = TModule.array(SquadInviteeModelModule.isValid),
	members = TModule.array(SquadMemberModelModule.isValid),
	parentChannelId = TModule.string,
	squadId = TModule.string,
	updatedAtTime = TModule.string,
	selfPermissions = if FFlagEnableSquadRegroupExperimentation then TModule.optional(SquadSelfPermissionsModelModule.isValid) else TModule.none
})

return Module