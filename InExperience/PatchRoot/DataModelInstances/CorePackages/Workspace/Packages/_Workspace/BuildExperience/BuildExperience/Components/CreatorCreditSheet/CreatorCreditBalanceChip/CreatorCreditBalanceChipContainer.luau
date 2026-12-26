-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local CreatorCreditBalanceChipViewModule = require(script.Parent.CreatorCreditBalanceChipView)
local UseCreatorCreditBalanceChipViewModelModule = require(script.Parent.useCreatorCreditBalanceChipViewModel)

return function()
	-- upvalues: UseCreatorCreditBalanceChipViewModelModule (copy), ReactModule (copy), CreatorCreditBalanceChipViewModule (copy)
	return ReactModule.createElement(CreatorCreditBalanceChipViewModule, (UseCreatorCreditBalanceChipViewModelModule()))
end