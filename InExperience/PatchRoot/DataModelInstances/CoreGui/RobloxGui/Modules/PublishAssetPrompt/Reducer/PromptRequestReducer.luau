-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent.Parent
local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)

return (RoduxModule.createReducer({ promptInfo = {}, queue = {} }, {
	[require(Parent.Actions.OpenPublishAssetPrompt).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1.promptInfo.promptType == nil then
			return CryoModule.Dictionary.join(p1, { promptInfo = p2.promptInfo })
		else
			return CryoModule.Dictionary.join(p1, {
				queue = CryoModule.List.join(p1.queue, { p2.promptInfo })
			})
		end
	end,
	[require(Parent.Actions.OpenPublishAvatarPrompt).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1.promptInfo.promptType == nil then
			return CryoModule.Dictionary.join(p1, { promptInfo = p2.promptInfo })
		else
			return CryoModule.Dictionary.join(p1, {
				queue = CryoModule.List.join(p1.queue, { p2.promptInfo })
			})
		end
	end,
	[require(Parent.Actions.OpenPublishAvatarAssetPrompt).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1.promptInfo.promptType == nil then
			return CryoModule.Dictionary.join(p1, { promptInfo = p2.promptInfo })
		else
			return CryoModule.Dictionary.join(p1, {
				queue = CryoModule.List.join(p1.queue, { p2.promptInfo })
			})
		end
	end,
	[require(Parent.Actions.OpenPublishMakeupLookPrompt).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		if p1.promptInfo.promptType == nil then
			return CryoModule.Dictionary.join(p1, { promptInfo = p2.promptInfo })
		else
			return CryoModule.Dictionary.join(p1, {
				queue = CryoModule.List.join(p1.queue, { p2.promptInfo })
			})
		end
	end,
	[require(Parent.Actions.SetHumanoidModel).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			promptInfo = CryoModule.Dictionary.join(p1.promptInfo, { humanoidModel = p2.humanoidModel })
		})
	end,
	[require(Parent.Actions.SetAccessoryInstance).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			promptInfo = CryoModule.Dictionary.join(p1.promptInfo, { accessoryInstance = p2.accessoryInstance })
		})
	end,
	[require(Parent.Actions.SetPriceInRobux).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			promptInfo = CryoModule.Dictionary.join(p1.promptInfo, { priceInRobux = p2.priceInRobux })
		})
	end,
	[require(Parent.Actions.CloseOpenPrompt).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		if CryoModule.isEmpty(p1.queue) then
			return { promptInfo = {}, queue = p1.queue }
		else
			return CryoModule.Dictionary.join(p1, {
				promptInfo = p1.queue[1],
				queue = CryoModule.List.removeIndex(p1.queue, 1)
			})
		end
	end,
	[require(Parent.Actions.OpenResultModal).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { resultModalType = p2.resultType })
	end,
	[require(Parent.Actions.CloseResultModal).name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { resultModalType = CryoModule.None })
	end,
	[require(Parent.Actions.OpenValidationErrorModal).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			promptInfo = CryoModule.Dictionary.join(p1.promptInfo, { errorMessage = p2.errorMessage })
		})
	end,
	[require(Parent.Actions.SetPromptVisibility).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			promptInfo = CryoModule.Dictionary.join(p1.promptInfo, { promptVisible = p2.promptVisible })
		})
	end
}))