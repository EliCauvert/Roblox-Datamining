-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CryoModule = require(script:FindFirstAncestor("InteractionFeedback").Parent.Cryo)
local _ = require(script.Parent.InteractionFeedbackContext)
local SendHapticAnalyticsModule = require(script.Parent.sendHapticAnalytics)
local HapticEffects = {}

return function(Type, Position, Radius, ContextKey, InteractionType, p1, p2)
	-- upvalues: HapticEffects (copy), CryoModule (copy), SendHapticAnalyticsModule (copy)
	if not HapticEffects[Type] then
		HapticEffects[Type] = Instance.new("HapticEffect")
		HapticEffects[Type].Parent = workspace
		HapticEffects[Type].Type = Type
	end
	HapticEffects[Type].Position = Position
	HapticEffects[Type].Radius = Radius
	HapticEffects[Type]:Play()
	
	if p1 then
		SendHapticAnalyticsModule(CryoModule.Dictionary.join({
			hapticType = Type.Name,
			contextKey = ContextKey,
			interactionType = InteractionType
		}, p2 or {}), p1)
	end
end