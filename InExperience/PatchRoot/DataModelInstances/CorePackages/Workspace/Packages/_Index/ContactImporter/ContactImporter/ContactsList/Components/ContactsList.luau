-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DependenciesModule = require(script.Parent.Parent.Parent.dependencies)
local ContactsListContainerModule = require(script.ContactsListContainer)
local Dash = DependenciesModule.Dash
local Roact = DependenciesModule.Roact
local UseNavigationFunction = DependenciesModule.useNavigation

function ContactsList(p1)
	-- upvalues: UseNavigationFunction (copy), Roact (copy), ContactsListContainerModule (copy), Dash (copy)
	return Roact.createElement(ContactsListContainerModule, Dash.join({ navigation = UseNavigationFunction() }, p1 or {}))
end

return ContactsList