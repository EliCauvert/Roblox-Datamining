-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local AnswersCardViewModule = require(script.Parent.AnswersCardView)
local UseAnswersCardViewModelModule = require(script.Parent.useAnswersCardViewModel)

return function(p1)
	-- upvalues: UseAnswersCardViewModelModule (copy), ReactModule (copy), AnswersCardViewModule (copy)
	return ReactModule.createElement(AnswersCardViewModule, (UseAnswersCardViewModelModule(p1)))
end