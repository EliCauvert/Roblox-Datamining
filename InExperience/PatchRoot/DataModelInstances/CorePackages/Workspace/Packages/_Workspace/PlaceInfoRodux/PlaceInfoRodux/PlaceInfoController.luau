-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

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
	
	return (setmetatable({ _placeInfo = {}, _requestImpl = p1 or ConfigResult }, Module))
end

function Module:name(p1)
	return self:_getInfo(p1, "name")
end

function Module:description(p1)
	return self:_getInfo(p1, "description")
end

function Module:universeId(p1)
	return self:_getInfo(p1, "universeId")
end

function Module:_fetchPlacesInfo(PlaceIds)
	-- upvalues: Url (copy)
	return self._requestImpl(string.format("%sv1/games/multiget-place-details?%s", Url.GAME_URL, (Url:makeQueryString({ placeIds = PlaceIds }))), "GET")
end

function Module:getPlacesInfo(PlaceIds)
	-- upvalues: PromiseModule (copy)
	local NewPromise = PromiseModule.new(function(Callback, Callback1)
		-- upvalues: self (copy), PlaceIds (copy)
		self:_fetchPlacesInfo(PlaceIds):andThen(function(Result)
			-- upvalues: Callback (copy), self (upval)
			if not Result or not Result.responseBody then
				Callback(nil)
				
				return
			end
			local T = {}
			
			for _, Value in Result.responseBody do
				local Data = {
					universeId = Value.universeId,
					name = Value.name,
					description = Value.description
				}
				T[Value.placeId] = Data
				self._placeInfo[Value.placeId] = Data
			end
			Callback(T)
		end):catch(function(Err)
			-- upvalues: Callback1 (copy)
			Callback1(Err)
		end)
	end)
	local Places = {}
	
	for _, PlaceId in PlaceIds do
		if self._placeInfo[PlaceId] then
			Places[PlaceId] = PromiseModule.resolve(self._placeInfo[PlaceId])
		else
			self._placeInfo[PlaceId] = NewPromise:andThen(function(Result)
				-- upvalues: PlaceId (copy)
				return Result[PlaceId]
			end)
			Places[PlaceId] = self._placeInfo[PlaceId]
		end
	end
	return Places
end

function Module:_getInfo(p1, p2)
	-- upvalues: PromiseModule (copy)
	if self._placeInfo[p1] and self._placeInfo[p1][p2] then
		return PromiseModule.resolve(self._placeInfo[p1][p2])
	elseif self._placeInfo[p1] then
		return self._placeInfo[p1]:andThen(function(_)
			-- upvalues: self (copy), p1 (copy), p2 (copy)
			return self._placeInfo[p1][p2]
		end)
	else
		return (self:getPlacesInfo({ p1 })[p1]:andThen(function(Result)
			-- upvalues: p2 (copy)
			return Result[p2]
		end))
	end
end

Module.default = Module.new()

return Module