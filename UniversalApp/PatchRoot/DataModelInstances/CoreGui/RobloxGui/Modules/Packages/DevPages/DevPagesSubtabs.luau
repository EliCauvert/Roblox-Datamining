return table.freeze({
	enabledById = function(p1, _)
		return table.freeze({
			MockSubtabs = {
				mockViewSwitching = p1.MockSubtabs.mockViewSwitching,
				mockViewSwitchingPeer = p1.MockSubtabs.mockViewSwitchingPeer
			}
		})
	end,
	noPatches = table.freeze({})
})