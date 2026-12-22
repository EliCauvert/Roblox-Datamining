local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
DescribeFunction("Friendships in-game friends", function()
	-- upvalues: ItFunction (copy), Callback (copy), Friends (copy), ExpectFunction (copy)
	ItFunction("groups the InGame friends with a universe id by game, sorted", function()
		-- upvalues: Callback (upval), Friends (upval), ExpectFunction (upval)
		Callback()
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		
		local function _(UserId, UserPresenceType, UniverseId)
			return {
				userId = UserId,
				userPresenceType = UserPresenceType,
				universeId = UniverseId
			}
		end
		
		GetResult.applyPresences({
			{
				userId = 9,
				userPresenceType = "InGame",
				universeId = "100"
			},
			{
				userId = 3,
				userPresenceType = "InGame",
				universeId = "100"
			},
			{
				userId = 4,
				userPresenceType = "InGame",
				universeId = "200"
			},
			{
				userId = 5,
				userPresenceType = "Online",
				universeId = "100"
			},
			{
				userId = 6,
				userPresenceType = "InStudio",
				universeId = "300"
			},
			{ userId = 7, userPresenceType = "InGame", universeId = "" }
		}, {})
		ExpectFunction(GetResult.getFriendsInGame("100", false)).toEqual({ "3", "9" })
		ExpectFunction(GetResult.getFriendsInGame("200", false)).toEqual({ "4" })
		ExpectFunction(GetResult.hasFriendsInGame("100", false)).toBe(true)
		ExpectFunction(GetResult.hasFriendsInGame("300", false)).toBe(false)
		ExpectFunction(GetResult.getFriendsInGame("400", false)).toEqual({})
	end)
	ItFunction("never lists the signed-in user as their own friend, as a presence row for them arrives", function()
		-- upvalues: Callback (upval), Friends (upval), ExpectFunction (upval)
		Callback().set.userId(5)
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.applyPresences({
			{
				userId = 5,
				userPresenceType = "InGame",
				universeId = "100"
			},
			{
				userId = 3,
				userPresenceType = "InGame",
				universeId = "100"
			}
		}, {})
		ExpectFunction(GetResult.getFriendsInGame("100", false)).toEqual({ "3" })
		ExpectFunction(#GetResult.getOnlineFriends(false)).toBe(1)
	end)
	ItFunction("follows a change of the friends and clears on a user change", function()
		-- upvalues: Callback (upval), Friends (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		ExpectFunction(GetResult.hasFriendsInGame("1", false)).toBe(false)
		GetResult.applyPresences({
			{
				userId = 3,
				userPresenceType = "InGame",
				universeId = "1"
			}
		}, {})
		ExpectFunction(GetResult.getFriendsInGame("1", false)).toEqual({ "3" })
		CallbackResult.set.userId(2)
		ExpectFunction(require(Friends.Generated.StateStores.FriendshipsStateStore).get().hasFriendsInGame("1", false)).toBe(false)
	end)
	ItFunction("SHOULD answer hasFriendsInGame from the shared map, false once a game's last friend leaves", function()
		-- upvalues: Callback (upval), Friends (upval), ExpectFunction (upval)
		Callback()
		local GetResult = require(Friends.Generated.StateStores.FriendshipsStateStore).get()
		GetResult.applyPresences({
			{
				userId = 3,
				userPresenceType = "InGame",
				universeId = "1"
			}
		}, {})
		ExpectFunction(GetResult.hasFriendsInGame("1", false)).toBe(true)
		ExpectFunction(GetResult.hasFriendsInGame("2", false)).toBe(false)
		GetResult.applyPresences({
			{ userId = 3, userPresenceType = "Online", universeId = "" }
		}, {})
		ExpectFunction(GetResult.hasFriendsInGame("1", false)).toBe(false)
	end)
end)