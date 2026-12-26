-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local AnswerFormViewModule = require(script.Parent.AnswerFormView)
local UseAnswerFormViewModelModule = require(script.Parent.useAnswerFormViewModel)

return function(p1)
	-- upvalues: UseAnswerFormViewModelModule (copy), ReactModule (copy), AnswerFormViewModule (copy)
	local UseAnswerFormViewModelModuleResult = UseAnswerFormViewModelModule(p1)
	
	if UseAnswerFormViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(AnswerFormViewModule, UseAnswerFormViewModelModuleResult)
	end
end