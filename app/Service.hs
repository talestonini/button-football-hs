module Service
( teamTypes
) where

import Model


type Code = String

club :: TeamType
club = TeamType { code = "c", description = "Clube" }

national :: TeamType
national = TeamType { code = "s", description = "Seleção" }

allTeamTypes :: [TeamType]
allTeamTypes = [club, national]


teamTypes :: Maybe Code -> [TeamType]
teamTypes (Just c) = filter (\tt -> code tt == c) allTeamTypes
teamTypes Nothing  = allTeamTypes