local Parent = script:FindFirstAncestor("GamesDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	ChartsPageSession = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Games.Generated.StateStores.ChartsPageSessionStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end,
	DiscoverPageSession = function(p3, p4)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Games.Generated.StateStores.DiscoverPageSessionStateStore).create(CreateFakeHostModule())
		local P2 = p3 or {}
		for Text, value in P2 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P3 = p4 or {}
		for i, value1 in P3 do
			Copy[i] = value1
		end
		return Copy
	end,
	GameTileHidden = function(p5, p6)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).create(CreateFakeHostModule())
		local P4 = p5 or {}
		for Text, value in P4 do
			if Text ~= "hiddenGames" then
				CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
			end
		end
		if p5 ~= nil and p5.hiddenGames ~= nil then
			local HiddenGames = p5.hiddenGames
			CreateResult.hiddenGamesMap.update(function(p7)
				-- upvalues: HiddenGames (copy)
				for i, hiddenGame in HiddenGames do
					p7[i] = hiddenGame
				end
			end)
		end
		local Copy = table.clone(CreateResult)
		local P5 = p6 or {}
		for i, value1 in P5 do
			Copy[i] = value1
		end
		return Copy
	end,
	HomePageSession = function(p7, p8)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Games.Generated.StateStores.HomePageSessionStateStore).create(CreateFakeHostModule())
		local P7 = p7 or {}
		for Text, value in P7 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P8 = p8 or {}
		for i, value1 in P8 do
			Copy[i] = value1
		end
		return Copy
	end,
	SearchLandingPageSession = function(p9, p10)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Games.Generated.StateStores.SearchLandingPageSessionStateStore).create(CreateFakeHostModule())
		local P9 = p9 or {}
		for Text, value in P9 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P10 = p10 or {}
		for i, value1 in P10 do
			Copy[i] = value1
		end
		return Copy
	end
})