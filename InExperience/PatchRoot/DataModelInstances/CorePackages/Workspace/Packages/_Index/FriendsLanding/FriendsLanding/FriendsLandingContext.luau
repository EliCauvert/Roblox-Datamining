-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DependenciesModule = require(script:FindFirstAncestor("FriendsLanding").dependencies)
local Context = DependenciesModule.SocialLibraries.Context
local React = DependenciesModule.React
local ContextModule = require(script.Context)

return {
	Context = ContextModule,
	Provider = ContextModule.Provider,
	Consumer = ContextModule.Consumer,
	with = Context.getWith(ContextModule),
	connect = Context.getConnect(ContextModule),
	useContext = function()
		-- upvalues: React (copy), ContextModule (copy)
		return (React.useContext(ContextModule))
	end
}