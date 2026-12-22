return function(p1): boolean
	local Presentation = p1.options.presentation
	
	return if Presentation == nil then p1.options.withoutSupportSlot ~= "overlay" else Presentation == "page" and p1.options.withoutSupportSlot ~= "overlay"
end