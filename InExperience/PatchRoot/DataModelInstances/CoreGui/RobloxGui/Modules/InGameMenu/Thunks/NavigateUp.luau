-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent.Parent
local SetCurrentPageModule = require(Parent.Actions.SetCurrentPage)
local PagesModule = require(Parent.Components.Pages)

return function(p1)
	-- upvalues: SetCurrentPageModule (copy), PagesModule (copy)
	p1:dispatch(SetCurrentPageModule(PagesModule.pagesByKey[p1:getState().menuPage].parentPage))
end