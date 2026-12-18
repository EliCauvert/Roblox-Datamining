local AVATARDESCRIPTIONNAME = require(script.Parent.captureSnapshotTree).AVATAR_DESCRIPTION_NAME

return function(Model)
	-- upvalues: AVATARDESCRIPTIONNAME (copy)
	local Model1 = Model
	local AVATARDESCRIPTIONNAME1 = nil
	while Model1 ~= nil do
		if Model1:IsA("Model") then
			AVATARDESCRIPTIONNAME1 = Model1:FindFirstChild(AVATARDESCRIPTIONNAME)
			
			if AVATARDESCRIPTIONNAME1 ~= nil and AVATARDESCRIPTIONNAME1:IsA("HumanoidDescription") then
				return AVATARDESCRIPTIONNAME1, Model1.Name
			end
		end
		Model1 = Model1.Parent
	end
	return nil, nil
end