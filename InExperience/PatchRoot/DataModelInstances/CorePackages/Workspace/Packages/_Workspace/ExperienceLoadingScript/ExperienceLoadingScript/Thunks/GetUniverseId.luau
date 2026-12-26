-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local SetUniverseIdModule = require(ExperienceLoadingScript.Actions.SetUniverseId)
local Url = require(Parent.Http).Url

return function(Callback, PlaceId)
	-- upvalues: SetUniverseIdModule (copy), Url (copy)
	local function v4(p1)
		-- upvalues: SetUniverseIdModule (upval)
		local PlaceId = game.PlaceId
		local GameId = game.GameId
		while PlaceId <= 0 or GameId <= 0 do
			wait()
			PlaceId = game.PlaceId
			GameId = game.GameId
		end
		p1:dispatch(SetUniverseIdModule({ universeId = GameId, placeId = PlaceId }))
	end
	
	return function(p2)
		-- upvalues: PlaceId (copy), Url (upval), Callback (copy), SetUniverseIdModule (upval), v4 (copy)
		coroutine.wrap(function()
			-- upvalues: PlaceId (upval), Url (upval), Callback (upval), p2 (copy), SetUniverseIdModule (upval), v4 (upval)
			local GameId: number = game.GameId
			
			if PlaceId > 0 and GameId <= 0 then
				Callback(string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, PlaceId), "GET"):andThen(function(Result)
					-- upvalues: GameId (ref), p2 (upval), SetUniverseIdModule (upval), PlaceId (copy), v4 (upval)
					if Result and Result.responseBody then
						GameId = Result.responseBody.universeId
						
						if GameId and GameId >= 0 then
							p2:dispatch(SetUniverseIdModule({ universeId = GameId, placeId = PlaceId }))
							
							return
						end
					end
					v4(p2)
				end, function(_)
					-- upvalues: v4 (upval), p2 (upval)
					v4(p2)
				end)
			else
				v4(p2)
			end
		end)()
	end
end