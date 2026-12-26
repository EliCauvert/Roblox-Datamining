-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local View = FoundationModule.View
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ReactionExplosionModule = if require(Moments.Flags.FFlagMomentsUseSharedReactions) then require(Parent.Reactions.ReactionExplosion) else require(script.Parent.ReactionExplosion)
local UseReactionEffectsFunction = require(script.Parent.ReactionEffectsContext).useReactionEffects
local ExplosionLayerZindex = require(script.Parent.reactionsConstants).EXPLOSION_LAYER_ZINDEX
local Signal = SignalsModule.createSignal({})

return ReactModule.memo(function()
	-- upvalues: UseReactionEffectsFunction (copy), Signal (copy), UseSignalStateFunction (copy), ReactModule (copy), ReactionExplosionModule (copy), View (copy), ExplosionLayerZindex (copy)
	local UseReactionEffectsResult = UseReactionEffectsFunction()
	local Elements = {}
	
	for _, Value in UseSignalStateFunction(if UseReactionEffectsResult == nil then Signal else UseReactionEffectsResult.getExplosions) do
		Elements[`explosion_{Value.id}`] = ReactModule.createElement(ReactionExplosionModule, {
			reactionType = Value.reactionType,
			position = UDim2.fromOffset(Value.originLocal.X, Value.originLocal.Y),
			onComplete = function()
				-- upvalues: UseReactionEffectsResult (copy), Value (copy)
				if UseReactionEffectsResult ~= nil then
					UseReactionEffectsResult.onExplosionComplete(Value.id)
				end
			end
		})
	end
	return ReactModule.createElement(View, {
		tag = "size-full",
		BackgroundTransparency = 1,
		ref = if UseReactionEffectsResult == nil then nil else UseReactionEffectsResult.layerRef,
		ZIndex = ExplosionLayerZindex
	}, Elements)
end)