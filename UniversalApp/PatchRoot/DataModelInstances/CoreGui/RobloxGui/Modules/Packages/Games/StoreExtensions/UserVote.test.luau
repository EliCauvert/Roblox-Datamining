local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CryoModule = require(Parent.Cryo)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local UpdateUserVoteModule = require(Games.Generated.Mutations.UpdateUserVote)
local UserVoteDataStoreModule = require(Games.Generated.DataStores.UserVoteDataStore)
local VotesDataStoreModule = require(Games.Generated.DataStores.VotesDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(UniverseId, p1)
	-- upvalues: UpdateUserVoteModule (copy)
	return UpdateUserVoteModule.call({
		universeId = UniverseId,
		vote = if p1 == nil then "null" else p1
	}).status
end

local _ = function(p1)
	-- upvalues: ExpectFunction (copy)
	ExpectFunction(p1.type).toBe("error")
	
	return p1.rejection
end

local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(Status, Body)
	-- upvalues: Callback (copy), UserVoteDataStoreModule (copy), VotesDataStoreModule (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Bodies = {}
	CallbackResult.respond(function(p1)
		-- upvalues: Bodies (copy), Status (copy), Body (copy)
		if p1.method == "PATCH" then
			table.insert(Bodies, p1.body or "")
		end
		return {
			ok = Status < 400,
			status = Status,
			body = Body,
			headers = {}
		}
	end)
	local GetResult = UserVoteDataStoreModule.get()
	local GetResult1 = VotesDataStoreModule.get()
	GetResult1.updateVoteItem("123", 5, 10)
	GetResult.update("123", { canVote = true })
	
	return CallbackResult, GetResult, GetResult1, Bodies
end

DescribeFunction("UserVote updateUserVote", function()
	-- upvalues: ItFunction (copy), setup (copy), UpdateUserVoteModule (copy), ExpectFunction (copy), CryoModule (copy)
	ItFunction("votes optimistically, moves the counts, and commits on success", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _, v1, v2, v3 = setup(200, "{}")
		local StatusFunction = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status
		ExpectFunction(v1.getOptimistic("123").data(false)).toEqual({ canVote = true, userVote = true })
		ExpectFunction(v2.get("123").data(false)).toEqual({ upVotes = 11, downVotes = 5, rating = 68 })
		ExpectFunction(v3).toEqual({ "{\"vote\":true}" })
		ExpectFunction(StatusFunction(false)).toEqual({
			type = "success",
			record = { canVote = true, userVote = true }
		})
		ExpectFunction(v1.get("123").data(false)).toEqual({ canVote = true, userVote = true })
	end)
	ItFunction("rolls back the vote and the counts on failure, with the PlayGame reason", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _, ErrorsCode6MessagePlayTheGameFirst2, ErrorsCode6MessagePlayTheGameFirst3 = setup(403, "{\"errors\":[{\"code\":6,\"message\":\"Play the game first\"}]}")
		local StatusFunction = UpdateUserVoteModule.call({ universeId = "123", vote = false }).status
		ExpectFunction(ErrorsCode6MessagePlayTheGameFirst2.getOptimistic("123").data(false)).toEqual({ canVote = true })
		ExpectFunction(ErrorsCode6MessagePlayTheGameFirst3.get("123").data(false)).toEqual({ upVotes = 10, downVotes = 5, rating = 66 })
		local StatusResult = StatusFunction(false)
		ExpectFunction(StatusResult.type).toBe("error")
		ExpectFunction(StatusResult.rejection).toEqual({ reasonForNotVoteable = "PlayGame" })
	end)
	ItFunction("finds PlayGame in a later errors entry", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _ = setup(403, "{\"errors\":[{\"code\":1,\"message\":\"Other\"},{\"code\":6,\"message\":\"Play the game first\"}]}")
		local StatusResult = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status(false)
		ExpectFunction(StatusResult.type).toBe("error")
		ExpectFunction(StatusResult.rejection).toEqual({ reasonForNotVoteable = "PlayGame" })
	end)
	ItFunction("finds PlayGame in an errors entry without a message", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _ = setup(403, "{\"errors\":[{\"code\":6}]}")
		local StatusResult = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status(false)
		ExpectFunction(StatusResult.type).toBe("error")
		ExpectFunction(StatusResult.rejection).toEqual({ reasonForNotVoteable = "PlayGame" })
	end)
	ItFunction("reports FloodCheckThresholdMet when the update answers 429", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _ = setup(429, "{}")
		local StatusResult = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status(false)
		ExpectFunction(StatusResult.type).toBe("error")
		ExpectFunction(StatusResult.rejection).toEqual({ reasonForNotVoteable = "FloodCheckThresholdMet" })
	end)
	ItFunction("reports the stored reason without sending when the user cannot vote", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval)
		local _, v1, v2, v3 = setup(200, "{}")
		v1.update("123", { canVote = false, reasonForNotVoteable = "PlayGame" })
		local StatusResult = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status(false)
		ExpectFunction(StatusResult.type).toBe("error")
		ExpectFunction(StatusResult.rejection).toEqual({ reasonForNotVoteable = "PlayGame" })
		ExpectFunction(v3).toEqual({})
		ExpectFunction(v2.get("123").data(false)).toEqual({ upVotes = 10, downVotes = 5, rating = 66 })
	end)
	ItFunction("clears a vote: the success record has no userVote and no Cryo.None sentinel", function()
		-- upvalues: setup (upval), UpdateUserVoteModule (upval), ExpectFunction (upval), CryoModule (upval)
		local _, v1 = setup(200, "{}")
		local _ = UpdateUserVoteModule.call({ universeId = "123", vote = true }).status
		local StatusResult = UpdateUserVoteModule.call({ universeId = "123", vote = "null" }).status(false)
		ExpectFunction(StatusResult.type).toBe("success")
		ExpectFunction(StatusResult.record.userVote).toBeNil()
		ExpectFunction(StatusResult.record.userVote ~= CryoModule.None).toBe(true)
		ExpectFunction(v1.get("123").data(false).userVote).toBeNil()
	end)
end)
DescribeFunction("UserVote fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), UserVoteDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("requests the user's vote for the universe", function()
		-- upvalues: Callback (upval), UserVoteDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"canVote\":true,\"userVote\":false}",
				headers = {}
			}
		end)
		local _42AndFetch = UserVoteDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({ "https://games.roblox.com/v1/games/42/votes/user" })
		ExpectFunction(_42AndFetch.data(false)).toEqual({ canVote = true, userVote = false })
	end)
	ItFunction("reports an invalid user vote response with the universe id before the fetch fails", function()
		-- upvalues: Callback (upval), UserVoteDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"userVote\":true}",
				headers = {}
			}
		end)
		local _42AndFetch = UserVoteDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		local Flag = false
		
		for _, value in CallbackResult.recorded.telemetry do
			local CustomFields = if value.data then value.data.customFields else nil
			
			if CustomFields ~= nil and CustomFields.errorMessage == "Invalid user vote response" and CustomFields.universeId == "42" then
				Flag = true
			end
		end
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(_42AndFetch.status(false)).toBe("Failed")
	end)
end)