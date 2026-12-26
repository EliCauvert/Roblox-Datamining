-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CorePackages = game:GetService("CorePackages")

if require(script.Parent.Parent.Flags.FFlagTopBarDeprecateRespawnRodux) then
	return nil
else
	return require(CorePackages.Packages.Rodux).createReducer({ enabled = true, customCallback = nil }, {
		[require(script.Parent.Parent.Actions.SetRespawnBehaviour).name] = function(_, p1)
			return {
				enabled = p1.respawnEnabled,
				customCallback = p1.customCallback
			}
		end
	})
end