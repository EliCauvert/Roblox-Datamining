local _ = script:FindFirstAncestor("SduiDialogRouteDev").Parent.Parent.SduiDialogRoute

return function()
	return {
		root = function(_)
			return nil
		end
	}
end