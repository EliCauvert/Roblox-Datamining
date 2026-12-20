local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local GameTileHiddenModule = require(Games.StoreExtensions.GameTileHidden)

local function _()
	return { hiddenGames = {} }
end

local function createState()
	-- upvalues: CreateSignalMapModule (copy), SignalsExperimentalModule (copy)
	local SignalMapModule = CreateSignalMapModule(({ hiddenGames = {} }).hiddenGames)
	local Count = 0
	
	return {
		getHiddenGames = SignalMapModule.get,
		hiddenGamesMap = SignalMapModule,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), SignalMapModule (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: SignalMapModule (upval)
				SignalMapModule.clear()
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function() end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local ApiFunction = GameTileHiddenModule.api

local function create(p1)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Keep = ObserveIdentityFunction(p1.identity, "keep", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Keep (copy), State2 (copy)
		Keep()
		State2()
	end
	
	return {
		getHiddenGames = State.getHiddenGames,
		hiddenGamesMap = State.hiddenGamesMap,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		setGameHidden = ApiFunction(State, p1).setGameHidden
	}
end

local GamesGameTileHidden = HostScopedModule("Games.GameTileHidden", function(p1)
	-- upvalues: create (copy)
	local Tbl = {}
	
	return {
		get = function(p2)
			-- upvalues: Tbl (copy), create (upval), p1 (copy)
			local Text = tostring(p2)
			local Entry = Tbl[Text]
			
			if Entry == nil then
				Entry = create(p1)
				Tbl[Text] = Entry
			end
			return Entry
		end,
		dispose = function()
			-- upvalues: Tbl (copy)
			for _, value in Tbl do
				value.dispose()
			end
			table.clear(Tbl)
		end
	}
end)

return table.freeze({
	create = create,
	get = function(p2)
		-- upvalues: GamesGameTileHidden (copy)
		return GamesGameTileHidden.get().get(p2)
	end
})