-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	kind = "Document",
	definitions = {
		{
			operation = "mutation",
			kind = "OperationDefinition",
			selectionSet = {
				kind = "SelectionSet",
				selections = {
					{
						kind = "Field",
						selectionSet = {
							kind = "SelectionSet",
							selections = {
								{
									kind = "Field",
									arguments = {},
									name = { value = "enablePushNotifications", kind = "Name" },
									directives = {}
								}
							}
						},
						arguments = {},
						name = { value = "virtualEvents", kind = "Name" },
						directives = {}
					}
				}
			},
			directives = {},
			name = { value = "EnablePushNotifications", kind = "Name" },
			variableDefinitions = {}
		}
	}
}