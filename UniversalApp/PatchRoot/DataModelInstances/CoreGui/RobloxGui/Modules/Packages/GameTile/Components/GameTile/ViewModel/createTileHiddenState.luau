local Parent = script:FindFirstAncestor("Components").Parent.Parent
local SignalsModule = require(Parent.Signals)

return {
	createTileHiddenState = function(p1, Callback)
		-- upvalues: SignalsModule (copy), Parent (copy)
		local Computed = nil
		
		return function(p2)
			-- upvalues: Callback (copy), Computed (ref), SignalsModule (upval), Parent (upval), p1 (copy)
			if not Callback(p2) then
				return false
			end
			if Computed == nil then
				Computed = SignalsModule.createComputed(function(p3): boolean
					-- upvalues: Parent (upval), p1 (upval)
					return require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get(p1.inputs(p3).collectionId).getHiddenGames(p3)[p1.inputs(p3).universeId or ""] == true
				end)
			end
			return Computed(p2)
		end
	end,
	watchTileHidden = function(p1, Callback2, Callback, Callback1)
		p1.whileAttached(function(p2)
			-- upvalues: Callback1 (copy), Callback2 (copy), p1 (copy), Callback (copy)
			if Callback1 == nil or Callback1() then
				p2.effect(function(p3)
					-- upvalues: Callback2 (upval), p1 (upval), Callback (upval)
					if Callback2(p3) then
						p1.defer(function()
							-- upvalues: p1 (upval), Callback2 (upval), Callback (upval)
							if p1.attached(false) and Callback2(false) then
								Callback()
							end
						end)
					end
				end)
				
				return
			end
		end)
	end
}