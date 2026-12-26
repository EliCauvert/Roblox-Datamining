-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.1ms ]]

return "\ttype Names {\n\t\talias: String\n\t\tcombinedName: String\n\t\tcontactName: String\n\t\tdisplayName: String\n\t\tinExperienceCombinedName: String\n\t\tusername: String\n\t\tplatformName: String\n\t}\n\n\ttype UserProfile implements User {\n\t\tid: ID!\n\t\tdisplayName: String!\n\t\tnames: Names\n\t\tplatformProfileId: String\n\t\tisVerified: Boolean\n\t\tisDeleted: Boolean\n\t}\n\n\ttype Query {\n\t\tuserProfiles(userIds: [String]!): [UserProfile]!\n\t}\n"