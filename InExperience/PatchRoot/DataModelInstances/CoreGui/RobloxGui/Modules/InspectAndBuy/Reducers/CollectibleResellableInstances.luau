-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local SetCollectibleResellableInstancesModule = require(Parent.Actions.SetCollectibleResellableInstances)
local CollectibleInstanceModule = require(Parent.Models.CollectibleInstance)

return RoduxModule.createReducer({}, {
	[SetCollectibleResellableInstancesModule.name] = function(p1, p2)
		-- upvalues: CollectibleInstanceModule (copy), CryoModule (copy)
		local CollectibleItemId = p2.collectibleItemId
		local FromGetCollectibleItemInstancesResults = {}
		
		for _, CollectibleItemInstance in p2.collectibleItemInstances do
			local FromGetCollectibleItemInstancesResult = CollectibleInstanceModule.fromGetCollectibleItemInstances(CollectibleItemInstance)
			FromGetCollectibleItemInstancesResults[FromGetCollectibleItemInstancesResult.collectibleInstanceId] = FromGetCollectibleItemInstancesResult
		end
		return CryoModule.Dictionary.join(p1, {
			[CollectibleItemId] = FromGetCollectibleItemInstancesResults
		})
	end
})