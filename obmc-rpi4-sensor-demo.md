# Sensor demo on OpenBMC with Raspberry Pi 4

## 创建虚拟传感器

OpenBMC 包含 `phosphor-virtual-sensor` 这个包，并相应配置传感器。（已在OpenBMC集成配置）

## IPMI接口绑定传感器

需要配置 `raspberrypi-ipmi-oem-sensor-inventory`和`raspi-yaml-config` ，并引入上一步骤生成的传感器。（已在OpenBMC集成配置）

## Redfish接口绑定传感器

需要配置 `phosphor-inventory-manager`和`entity-manager`，定义一个虚拟的主机，关联上述传感器。（已在OpenBMC集成配置）

## Demo: 模拟虚拟传感器的温度变化

保存以下脚本并在终端后台执行。
``` bash
#! /bin/sh

min=50
max=65
range=$((max-min+1))
while true
do
	t=$(((RANDOM % range) + min))
	#echo value ${t}
	busctl set-property xyz.openbmc_project.VirtualSensor /xyz/openbmc_project/sensors/temperature/InletTemp xyz.openbmc_project.Sensor.Value Value "d" ${t}
	sleep 1
done
```
