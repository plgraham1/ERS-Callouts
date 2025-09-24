Config.Callouts["suspicious_person"] = {
    Enabled = true,
    CalloutName = "Suspicious person with weapon",
    CalloutDescriptions = {
        "Caller reports a person brandishing a weapon.",
        "Suspicious activity involving an armed individual.",
        "Individual seen loitering with a weapon in hand.",
    },            
    CalloutUnitsRequired = {
        description = "Police (possible backup).",
        policeRequired = true,
        ambulanceRequired = true,
        fireRequired = false,
        towRequired = false,
    },
    CalloutLocations = {
        [1] = vector3(-1205.6, -1560.2, 4.6),
        [2] = vector3(255.3, -45.6, 69.0),
        [3] = vector3(1725.1, 3698.3, 34.1),
    },
    PedChanceToFleeFromPlayer = 40,
    PedChanceToAttackPlayer = 60,
    PedChanceToSurrender = 20,
    PedChanceToObtainWeapons = 100, -- always armed
    PedActionMinimumTimeoutInMs = 5000,
    PedActionMaximumTimeoutInMs = 12000,
    PedActionOnNoActionFound = "attack",
    PedWeaponData = {
        "weapon_knife",
        "weapon_pistol",
        "weapon_bat",
    },
    client = function(plyPed, pedList, vehicleList, playersList, objectList, propList, fireList, smokeList, calloutDataClient)
        for _, pedNetId in ipairs(pedList) do
            local ped = NetToPed(pedNetId)
            if DoesEntityExist(ped) then
                ERS_RequestNetControlForEntity(ped)
                ERS_SetPedToAttackPlayer(ped)
                ERS_CreateTemporaryBlipForEntities({pedNetId}, 15000)
            end
        end
        ERS_PerformTimedActionOnPed(calloutDataClient, pedList)
    end,
    server = function(request, src, calloutData, pedList)
        local pedModel = ERS_GetRandomModel(Config.randomPeds)
        local pedCoords = vector3(calloutData.Coordinates.x, calloutData.Coordinates.y, calloutData.Coordinates.z)
        local pedNetId = ERS_CreatePed(pedModel, pedCoords, math.random(360))
        GiveWeaponToPed(NetworkGetEntityFromNetworkId(pedNetId), GetHashKey("weapon_pistol"), 50, false, true)
        table.insert(pedList, pedNetId)
        return true
    end
}
