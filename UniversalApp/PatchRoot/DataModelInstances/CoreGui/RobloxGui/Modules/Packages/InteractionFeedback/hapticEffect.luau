return table.freeze({
	create = function(Type)
		local HapticEffect = Instance.new("HapticEffect")
		HapticEffect.Type = Type
		HapticEffect.Parent = workspace
		
		return HapticEffect
	end
})