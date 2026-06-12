GLOBAL.setmetatable(GLOBAL.getfenv(1),
{__index = function(self, index) return GLOBAL.rawget(GLOBAL, index) end})

local enable_sanctum_statues = GetModConfigData("ENABLE_SANCTUM_STATUES") or false
local enable_sanctum_furniture = GetModConfigData("ENABLE_SANCTUM_FURNITURE") or false

local function OnWorkFinished(inst)
    local collapse_fx = SpawnPrefab("collapse_small")
    	collapse_fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    	collapse_fx:SetMaterial("stone")
        inst.components.lootdropper:DropLoot()
        inst:Remove()
end

AddPrefabPostInit("vault_statues", function(inst)
    if enable_sanctum_statues then
        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.MINE)
        inst.components.workable:SetWorkLeft(6)
        inst.components.workable:SetOnFinishCallback(OnWorkFinished)
        inst:AddComponent("lootdropper")
        inst.components.lootdropper:AddRandomLoot("thulecite", 1)

        inst.OnSave = OnSave
        inst.OnLoad = OnLoad
    end
end)

AddPrefabPostInit("vault_furniture", function(inst)
    if enable_sanctum_furniture then
        if not TheWorld.ismastersim then
            return inst
        end
    end
end)

--以下废弃
--缺少开采一部分后的剩余动画，只能暂时忽视掉ShowWorkState，采用月台月化的花的形式
--[[ local function ShowWorkState(inst, worker, workleft)
    --NOTE: worker is nil when called from ShowPhaseState
    inst.AnimState:PlayAnimation(
        (   (workleft < TUNING.MARBLEPILLAR_MINE / 3 and "hit_low") or
            (workleft < TUNING.MARBLEPILLAR_MINE * 2 / 3 and "hit_med") or
            "idle_full"
        )..(inst._suffix or ""),
        true
    )
end   ]]

--开采完成后的灰尘特效
--[[ local function onworkfinished(inst)
    SpawnPrefab("rock_break_fx").Transform:SetPosition(inst.Transform:GetWorldPosition())
    inst:Remove()
end ]]
    --[[ inst.components.workable:SetOnWorkCallback(ShowWorkState) ]]
    --[[]inst.components.workable:SetOnFinishCallback(OnWorkFinished)]]


