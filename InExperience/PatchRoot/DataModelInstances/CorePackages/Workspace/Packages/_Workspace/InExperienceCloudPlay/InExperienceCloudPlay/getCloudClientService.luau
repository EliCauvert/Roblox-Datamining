-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CloudClientSessionApiEngineFeature = game:GetEngineFeature("CloudClientSessionApi")

return function(p1)
	-- upvalues: CloudClientSessionApiEngineFeature (copy)
	return if CloudClientSessionApiEngineFeature then (p1 or game):GetService("CloudClientService") else nil
end