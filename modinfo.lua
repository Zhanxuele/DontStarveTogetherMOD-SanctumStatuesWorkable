name = "Sanctum Statue Workable"
description = "people can dig the statues in the sanctum. \n 让圣殿内的雕像变为可开采状态，并能随着圣殿重置而再生 \n\n\n\n\n 作者：古微书"
author = "Wei Shu Gu"
version = "1.0.0"

forumthread = ""

-- This lets other players know if your mod is out of date, update it to match the current version in the game
api_version = 10

--Let the mod system know that this mod is functional with Don't Starve Together
dst_compatible = true

client_only_mod = false
all_clients_require_mod = true 

icon_atlas = "modicon.xml"

icon = "modicon.tex"

configuration_options =
{
    {
        name = "ENABLE_SANCTUM_STATUES",
        label = "圣殿雕像",
        hover = "让圣殿内的雕像都处于可开采状态",
        options = {
            {description = "关闭", data = false},
            {description = "开启", data = true},
        },
        default = true,
    },

    {
        name = "ENABLE_SANCTUM_FURNITURE",
        label = "圣殿桌椅",
        hover = "让圣殿内的遗物桌椅都处于可破坏状态",
        options = {
            {description = "关闭", data = false},
            {description = "开启", data = true},
        },
        default = true,
    },
}
