-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local CreateEditSessionModule = require(MomentsCreation.Stores.createEditSession)
local _ = require(MomentsCreation.Reframe.reframeModes)

return function()
	-- upvalues: CreateEditSessionModule (copy)
	local EditSessionModule = CreateEditSessionModule()
	local v1 = nil
	
	return {
		getDraft = EditSessionModule.getDraft,
		getIsDirty = EditSessionModule.getIsDirty,
		begin = function(p1)
			-- upvalues: v1 (ref), EditSessionModule (copy)
			v1 = p1
			EditSessionModule.begin(p1)
		end,
		update = EditSessionModule.update,
		commit = function()
			-- upvalues: EditSessionModule (copy), v1 (ref)
			local CommitResult = EditSessionModule.commit()
			v1 = CommitResult
			
			return CommitResult
		end,
		discard = EditSessionModule.discard,
		getBaseline = function()
			-- upvalues: v1 (ref)
			return v1
		end
	}
end