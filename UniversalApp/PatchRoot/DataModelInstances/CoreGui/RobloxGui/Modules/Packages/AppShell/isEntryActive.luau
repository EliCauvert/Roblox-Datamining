return function(p1, Key): boolean
	local AppLayerEntry = p1.appLayer[#p1.appLayer]
	
	if AppLayerEntry ~= nil then
		return AppLayerEntry.entry.key == Key
	end
	local OpenDrawer = p1.openDrawer
	
	if OpenDrawer ~= nil then
		return OpenDrawer.entry.key == Key
	end
	local Active = p1.active
	local Transient = Active.transient
	
	if Transient ~= nil then
		return Transient.key == Key
	end
	local AppCompanion = p1.appCompanion
	
	if AppCompanion ~= nil and AppCompanion.entry.key == Key then
		return true
	end
	local Companion = Active.context.companion
	
	if Companion ~= nil and Companion.key == Key then
		return true
	end
	local Regions = Active.regions
	
	if Regions.content.key == Key or Regions.support ~= nil and Regions.support.key == Key then
		return true
	else
		local SubtabState = Active.context.subtabStates[Key]
		
		return SubtabState ~= nil and (Regions.content.key == SubtabState.selected.key or Regions.support ~= nil and Regions.support.key == SubtabState.selected.key)
	end
end