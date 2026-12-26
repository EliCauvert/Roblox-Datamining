-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)

return {
	useGameInfo = function(p1)
		-- upvalues: ReactModule (copy), SignalsModule (copy), DataHydrationModule (copy), SignalsReactModule (copy)
		local Text = if p1 == nil then nil else tostring(p1)
		
		return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), Text (copy), DataHydrationModule (upval)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Text (upval), DataHydrationModule (upval)
				if Text == nil then
					return nil
				else
					return DataHydrationModule.Game.getGameInfoStore(p2).getAndFetchGameInfo(Text).data(p2)
				end
			end)
		end, { Text })))
	end,
	isGameInfoReady = function(p1): boolean
		return p1 ~= nil and not p1.isUnavailable
	end,
	getGameInfoName = function(p1)
		return if p1 == nil or p1.isUnavailable or typeof(p1.name) ~= "string" or p1.name == "" then nil else p1.name
	end,
	isTitleDescriptionReady = function(p1): boolean
		return (if p1 == nil or p1.isUnavailable or typeof(p1.name) ~= "string" or p1.name == "" then nil else p1.name) ~= nil
	end
}