-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local function getButtonStackHeight(ButtonStackProps) --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	if ButtonStackProps == nil or ButtonStackProps.buttons == nil then
		return 0
	else
		local CountButtons = #ButtonStackProps.buttons
		
		return if CountButtons == 0 then 0 else CountButtons * (ButtonStackProps.buttonHeight or 36) + (CountButtons - 1) * (ButtonStackProps.marginBetween or 12)
	end
end

return {
	SCROLL_GAP = 12,
	getMaxMiddleHeight = function(p1, p2): number
		-- upvalues: getButtonStackHeight (copy)
		local ButtonStackProps = p1.buttonStackProps
		local ButtonStackHeight = getButtonStackHeight(ButtonStackProps)
		return (math.max((p2 or p1.screenSize.Y) - (ButtonStackHeight + 72 + 24 + 12), 48))
	end
}