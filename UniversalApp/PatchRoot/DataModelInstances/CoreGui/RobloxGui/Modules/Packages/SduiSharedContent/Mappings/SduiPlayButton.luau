local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local _ = SduiSharedContent.Parent
local PlayButtonInputsModule = require(SduiSharedContent.playButtonInputs)

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: PlayButtonInputsModule (copy)
		return PlayButtonInputsModule.fromProps(p1.props(p2))
	end
})