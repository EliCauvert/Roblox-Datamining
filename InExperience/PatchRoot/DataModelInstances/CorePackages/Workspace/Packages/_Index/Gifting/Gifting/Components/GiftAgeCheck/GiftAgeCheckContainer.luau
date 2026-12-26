-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Gifting").Parent.React)
local GiftAgeCheckViewModule = require(script.Parent.GiftAgeCheckView)
local UseGiftAgeCheckViewModelModule = require(script.Parent.useGiftAgeCheckViewModel)

return function(p1)
	-- upvalues: UseGiftAgeCheckViewModelModule (copy), ReactModule (copy), GiftAgeCheckViewModule (copy)
	return ReactModule.createElement(GiftAgeCheckViewModule, (UseGiftAgeCheckViewModelModule(p1)))
end