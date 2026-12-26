-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local ImmersiveHeaderChromeModule = require(script.Parent.ImmersiveHeaderChrome)
local MomentsHeaderViewModule = require(script.Parent.MomentsHeaderView)
local UseMomentsHeaderViewModelModule = require(script.Parent.useMomentsHeaderViewModel)

return function(p1)
	-- upvalues: UseMomentsHeaderViewModelModule (copy), ReactModule (copy), MomentsHeaderViewModule (copy), ImmersiveHeaderChromeModule (copy)
	local IsAnimateWithImmersiveChrome = p1.animateWithImmersiveChrome == true
	local Element = ReactModule.createElement(MomentsHeaderViewModule, (UseMomentsHeaderViewModelModule(p1, IsAnimateWithImmersiveChrome, p1.showHamburger ~= false)))
	
	if IsAnimateWithImmersiveChrome then
		return ReactModule.createElement(ImmersiveHeaderChromeModule, { layoutOrder = p1.layoutOrder, children = Element })
	else
		return Element
	end
end