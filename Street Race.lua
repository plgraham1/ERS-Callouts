Config.Callouts["street_race"] = {
    Enabled = true,
    CalloutName = "Illegal street race",
    CalloutDescriptions = {
        "Two vehicles suspected in a street race.",
        "Reports of dangerous street racing activity.",
        "Multiple vehicles engaged in a speed contest.",
    },            
    CalloutUnitsRequired = {
        description = "Police (backup recommended).",
        policeRequired = true,
        ambulanceRequired = false,
        fireRequired = false,
        towRequired = false,
    },
    CalloutLocations = {
        [1] = vector3(1035.3, -2400.1, 29.5),
        [2] = vector3(-305.7, -1545.2, 31.0),
        [3] = vector3(2178.5, 3498.2, 44.6),
    },
    PedChanceToFleeFromPlayer = 95,
    PedChanceToAttackPlayer = 5,
    PedChanceToSurrender = 10,
    PedChanceToObtainWeapons = 10,
    PedActionMinimumTimeoutInMs = 7000,
    PedActionMaximumTimeoutInMs = 15000,
    PedActionOnNoActionFound = "flee",
    PedWeaponData = {"weapon_pistol"},
    client = function(plyPed, pedList, vehicleList, playersList, objectList, propList, fireList, smokeList, calloutDataClient)
        for i, vehNetId in ipairs(vehicleList) do
            local veh = NetToVeh(vehNetId)
            if DoesEntityExist(veh) then
                TaskVehicleDriveWander(NetToPed(pedList[i]), veh, 40.0, 786603)
                ERS_CreateTemporaryBlipForEntities({vehNetId}, 20000)
            end
        end
        ERS_PerformTimedActionOnPed(calloutDataClient, pedList)
    end,
    server = function(request, src, calloutData, pedList, vehicleList)
        local raceCars = {"sultan", "jester"}
        for _, model in ipairs(raceCars) do
            local vehCoords = calloutData.Coordinates
            local vehHeading = math.random(360)
            local vehNetId = ERS_CreateVehicle(model, "automobile", vehCoords, vehHeading)
            table.insert(vehicleList, vehNetId)

            local pedModel = ERS_GetRandomModel(Config.randomPeds)
            local pedNetId = ERS_CreatePed(pedModel, vector3(vehCoords.x, vehCoords.y, vehCoords.z + 1.0), math.random(360))
            SetPedIntoVehicle(NetworkGetEntityFromNetworkId(pedNetId), NetworkGetEntityFromNetworkId(vehNetId), -1)
            table.insert(pedList, pedNetId)
        end
        return true
    end
}
