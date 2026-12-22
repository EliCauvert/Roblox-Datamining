local function _(Value: number): number
	return if Value > 0 then math.floor(Value) else math.ceil(Value)
end

local _ = function(Text, p1: number, p2): string
	local Largest = math.max(#Text, p1)
	
	return ((p2 or " "):rep(Largest) .. Text):sub(-Largest)
end

return {
	default = function(p1, p2, p3): string
		local list = { "n", "μ", "m", "" }
		local Value = (p2 or -3) / 3
		local Text = tostring(p1)
		local Largest = math.max(#Text, p3 or 0)
		
		return ("%s %ss"):format(((" "):rep(Largest) .. Text):sub(-Largest), list[math.max(0, (math.min((if Value > 0 then math.floor(Value) else math.ceil(Value)) + #list - 1, #list - 1))) + 1])
	end
}