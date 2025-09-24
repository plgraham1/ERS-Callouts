Config.Callouts["speeding_vehicle"] = {
    Enabled = true,
    CalloutName = "Speeding vehicle",
    CalloutDescriptions = {
        "Reports of a vehicle traveling well above the speed limit.",
        "High-speed vehicle reported on local roads.",
        "Driver spotted recklessly speeding, intercept immediately.",
        "Suspect fleeing in a speeding car, exercise caution.",
    },            
    CalloutUnitsRequired = {
        description = "Police.",
        policeRequired = true,
        ambulanceRequired = false,
        fireRequired = false,
        towRequired = false,
    },
    CalloutLocations = {
        [1] = vector3(1200.5, -1300.6, 35.2),
        [2] = vector3(-1035.4, -2733.7, 20.2),
        [3] = vector3(385.1, 2658.3, 44.5),
        [4] = vector3(-216.8, 6226.1, 31.5),
    },
    PedChanceToFleeFromPlayer = 80,
    PedChanceToAttackPlayer = 5,
    PedChanceToSurrender = 15,
    PedChanceToObtainWeapons = 15,
    PedActionMinimumTimeoutInMs = 8000,
    PedActionMaximumTimeoutInMs = 12000,
    PedActionOnNoActionFound = "flee",
    PedWeaponData = {
        "weapon_pistol",
    },
    client = function(plyPed, pedList, vehicleList, playersList, objectList, propList, fireList, smokeList, calloutDataClient)
        for _, vehNetId in pairs(vehicleList) do
            local veh = NetToVeh(vehNetId)
            if DoesEntityExist(veh) then
                TaskVehicleDriveWander(NetToPed(pedList[1]), veh, 25.0, 786603) -- aggressive driving
                ERS_CreateTemporaryBlipForEntities({vehNetId}, 15000)
            end
        end
        ERS_PerformTimedActionOnPed(calloutDataClient, pedList)
    end,
    server = function(request, src, calloutData, pedList, vehicleList)
        local vehModel = "buffalo" -- sports car
        local vehType = "automobile"
        local vehCoords = calloutData.Coordinates
        local vehHeading = math.random(360)
        local vehNetId = ERS_CreateVehicle(vehModel, vehType, vehCoords, vehHeading)
        table.insert(vehicleList, vehNetId)

        local pedModel = ERS_GetRandomModel(Config.randomPeds)
        local pedCoords = vector3(vehCoords.x, vehCoords.y, vehCoords.z + 1.0)
        local pedNetId = ERS_CreatePed(pedModel, pedCoords, math.random(360))
        SetPedIntoVehicle(NetworkGetEntityFromNetworkId(pedNetId), NetworkGetEntityFromNetworkId(vehNetId), -1)
        table.insert(pedList, pedNetId)

        return true
    end
}
