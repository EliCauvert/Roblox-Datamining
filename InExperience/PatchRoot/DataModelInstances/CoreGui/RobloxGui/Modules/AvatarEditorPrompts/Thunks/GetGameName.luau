-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local PromiseModule = require(CorePackages.Packages.Promise)
local v1 = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Common.httpRequest)((game:GetService("HttpRbxApiService")))
local GameNameFetchedModule = require(script.Parent.Parent.Actions.GameNameFetched)
local GetGameNameAndDescriptionFunction = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription

return function(p1)
	-- upvalues: PromiseModule (copy), GetGameNameAndDescriptionFunction (copy), v1 (copy), GameNameFetchedModule (copy)
	if game.GameId == 0 then
		return PromiseModule.resolve()
	else
		return GetGameNameAndDescriptionFunction(v1, game.GameId):andThen(function(Result)
			-- upvalues: p1 (copy), GameNameFetchedModule (upval)
			p1:dispatch(GameNameFetchedModule(Result.Name))
			
			return Result.Name
		end, function()
			-- upvalues: PromiseModule (upval)
			warn("Unable to get game name for Avatar Editor Prompts")
			
			return PromiseModule.reject()
		end)
	end
end