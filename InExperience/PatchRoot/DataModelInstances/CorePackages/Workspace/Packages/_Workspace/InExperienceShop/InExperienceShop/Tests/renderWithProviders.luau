-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local ReactModule = require(Parent.React)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FoundationProvider = require(Parent.Foundation).FoundationProvider

return function(p1)
	-- upvalues: ReactTestingLibraryModule (copy), ReactModule (copy), FoundationProvider (copy)
	return ReactTestingLibraryModule.render(ReactModule.createElement(FoundationProvider, { colorMode = "Dark" }, p1))
end