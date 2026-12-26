-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("PlaceInfoRodux").Parent
local PromiseModule = require(Parent.Promise)
local HttpModule = require(Parent.Http)
local HttpRequestModule = require(Parent.HttpRequest)
local _ = require(Parent.LuauPolyfill)
local Url = HttpModule.Url
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: HttpRequestModule (copy), Module (copy)
	local ConfigResult = HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.HttpRbxApi(p2, p3, p4)
		end
	})
	
	return (setmetatable({ _universeVotes = {}, _requestImpl = p1 or ConfigResult }, Module))
end

function Module:upVotes(p1)
	return self:_getVotes(p1, "upVotes")
end

function Module:downVotes(p1)
	return self:_getVotes(p1, "downVotes")
end

function Module:rating(p1)
	return self:_getVotes(p1, "rating")
end

function Module:_fetchUniversesVotes(UniverseIds)
	-- upvalues: Url (copy)
	return self._requestImpl(string.format("%sv1/games/votes?%s", Url.GAME_URL, (Url:makeQueryString({ universeIds = UniverseIds }))), "GET")
end

function Module:getUniversesVotes(UniverseIds)
	-- upvalues: PromiseModule (copy)
	local NewPromise = PromiseModule.new(function(Callback, Callback1)
		-- upvalues: self (copy), UniverseIds (copy)
		self:_fetchUniversesVotes(UniverseIds):andThen(function(Result)
			-- upvalues: Callback (copy), self (upval)
			if not Result or not Result.responseBody then
				Callback(nil)
				
				return
			end
			local T = {}
			
			for _, Entry in Result.responseBody.data do
				local Data = {
					universeId = Entry.id,
					upVotes = Entry.upVotes,
					downVotes = Entry.downVotes,
					rating = if Entry.upVotes + Entry.downVotes == 0 then 0 else Entry.upVotes / (Entry.upVotes + Entry.downVotes)
				}
				T[Entry.id] = Data
				self._universeVotes[Entry.id] = Data
			end
			Callback(T)
		end):catch(function(Err)
			-- upvalues: Callback1 (copy)
			Callback1(Err)
		end)
	end)
	local ResolveResults = {}
	
	for _, UniverseId in UniverseIds do
		if self._universeVotes[UniverseId] then
			ResolveResults[UniverseId] = PromiseModule.resolve(self._universeVotes[UniverseId])
		else
			self._universeVotes[UniverseId] = NewPromise:andThen(function(Result)
				-- upvalues: UniverseId (copy)
				return Result[UniverseId]
			end)
			ResolveResults[UniverseId] = self._universeVotes[UniverseId]
		end
	end
	return ResolveResults
end

function Module:_getVotes(p1, p2)
	-- upvalues: PromiseModule (copy)
	if self._universeVotes[p1] and self._universeVotes[p1][p2] then
		return PromiseModule.resolve(self._universeVotes[p1][p2])
	elseif self._universeVotes[p1] then
		return self._universeVotes[p1]:andThen(function(_)
			-- upvalues: self (copy), p1 (copy), p2 (copy)
			return self._universeVotes[p1][p2]
		end)
	else
		return (self:getUniversesVotes({ p1 })[p1]:andThen(function(Result)
			-- upvalues: p2 (copy)
			return Result[p2]
		end))
	end
end

Module.default = Module.new()

return Module