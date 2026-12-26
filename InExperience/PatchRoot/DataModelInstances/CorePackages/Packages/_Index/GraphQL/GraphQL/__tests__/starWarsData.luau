-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local Array = require(Parent.LuauPolyfill).Array
local PromiseModule = require(Parent.Promise)
local HumanInfo = {
	type = "Human",
	id = "1000",
	name = "Luke Skywalker",
	homePlanet = "Tatooine",
	friends = { "1002", "1003", "2000", "2001" },
	appearsIn = { 4, 5, 6 }
}
local HumanInfo1 = {
	type = "Human",
	id = "1001",
	name = "Darth Vader",
	homePlanet = "Tatooine",
	friends = { "1004" },
	appearsIn = { 4, 5, 6 }
}
local HumanInfo2 = {
	type = "Human",
	id = "1002",
	name = "Han Solo",
	friends = { "1000", "1003", "2001" },
	appearsIn = { 4, 5, 6 }
}
local HumanInfo3 = {
	type = "Human",
	id = "1003",
	name = "Leia Organa",
	homePlanet = "Alderaan",
	friends = { "1000", "1002", "2000", "2001" },
	appearsIn = { 4, 5, 6 }
}
local HumanInfo4 = {
	type = "Human",
	id = "1004",
	name = "Wilhuff Tarkin",
	friends = { "1001" },
	appearsIn = { 4 }
}
local Map = {
	[HumanInfo.id] = HumanInfo,
	[HumanInfo1.id] = HumanInfo1,
	[HumanInfo2.id] = HumanInfo2,
	[HumanInfo3.id] = HumanInfo3,
	[HumanInfo4.id] = HumanInfo4
}
local DroidInfo = {
	type = "Droid",
	id = "2000",
	name = "C-3PO",
	primaryFunction = "Protocol",
	friends = { "1000", "1002", "1003", "2001" },
	appearsIn = { 4, 5, 6 }
}
local DroidInfo1 = {
	type = "Droid",
	id = "2001",
	name = "R2-D2",
	primaryFunction = "Astromech",
	friends = { "1000", "1002", "1003" },
	appearsIn = { 4, 5, 6 }
}
local Map1 = { [DroidInfo.id] = DroidInfo, [DroidInfo1.id] = DroidInfo1 }

local function getCharacter(p1)
	-- upvalues: PromiseModule (copy), Map (copy), Map1 (copy)
	return PromiseModule.resolve(Map[p1] or Map1[p1])
end

return {
	getHuman = function(p1)
		-- upvalues: Map (copy)
		return Map[p1]
	end,
	getCharacter = getCharacter,
	getDroid = function(p1)
		-- upvalues: Map1 (copy)
		return Map1[p1]
	end,
	getFriends = function(p1)
		-- upvalues: Array (copy), getCharacter (copy)
		return Array.map(p1.friends, function(p2)
			-- upvalues: getCharacter (upval)
			return getCharacter(p2)
		end)
	end,
	getHero = function(p1)
		-- upvalues: HumanInfo (copy), DroidInfo1 (copy)
		return if p1 == 5 then HumanInfo else DroidInfo1
	end
}