# Smart Property Datamodel

## Switch function

Features a switch ON/OFF functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.SWITCH             |    Properties.ONOFF                 |  PropertyTypes.BOOLEAN              | Unit.NONE  | state ON/OFF

## RGB Led function

Features an RGB led functionnality (setting color /intensity ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.RGB_LED             |    Properties.COLOR                 |  PropertyTypes.INTEGER              | Unit.NONE  | color value in int (ARGB)
|   Functions.RGB_LED             |    Properties.INTENSITY                 |  PropertyTypes.INTEGER              | Unit.PURCENT  | color intensity


## White Led function

Features a White led functionnality (setting temperature /intensity ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.RGB_LED             |    Properties.TEMPERATURE                 |  PropertyTypes.INTEGER              | Unit.PURCENT  | white temperature in %
|   Functions.RGB_LED             |    Properties.INTENSITY                 |  PropertyTypes.INTEGER              | Unit.PURCENT  | white intensity

## Smart Meter function

Features a power metering device functionnality


|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.SMART_METER             |    Properties.CURRENT                 |  PropertyTypes.FLOAT              | Unit.AMPERE  | value of current 
|   Functions.SMART_METER             |    Properties.CURRENT                 |  PropertyTypes.FLOAT              | Unit.AMPERE  | value of voltage 
|   Functions.SMART_METER             |    Properties.POWER_FACTOR                 |  PropertyTypes.FLOAT              | Unit.AMPERE  | value of power factor 
|   Functions.SMART_METER             |    Properties.ACTIVE_POWER                 |  PropertyTypes.FLOAT              | Unit.VOLTAGE  | value of active power 
|   Functions.SMART_METER             |    Properties.REACTIVE_POWER                 |  PropertyTypes.FLOAT              | Unit.NONE  | value of reactive power
|   Functions.SMART_METER             |    Properties.REACTIVE_POWER                 |  PropertyTypes.FLOAT              | Unit.WATT  | value of reactive power
|   Functions.SMART_METER             |    Properties.FREQUENCY_MEASUREMENT                 |  PropertyTypes.INTEGER              | Unit.SECOND  |  how frequent measurement are requested

## Battery function

Features a battery functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.BATTERY             |    Properties.STATE                 |  PropertyTypes.INTEGER              | Unit.PURCENT  | battery state in %

## Plant Monitor function

Features a plant monitoring devices (get sensor info of your plant)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.PLANT_MONITOR             |    Properties.SUNLIGHT                 |  PropertyTypes.FLOAT              | Unit.NONE  | sunlight
|   Functions.PLANT_MONITOR             |    Properties.AIR_TEMPERATURE                 |  PropertyTypes.FLOAT              | Unit.NONE  | air temperature
|   Functions.PLANT_MONITOR             |    Properties.SOIL_TEMPERATURE                 |  PropertyTypes.FLOAT              | Unit.NONE  | soil temperature
|   Functions.PLANT_MONITOR             |    Properties.SOIL_ELECTRODUCTIVITY                 |  PropertyTypes.FLOAT              | Unit.NONE  | soil electroductivity
|   Functions.PLANT_MONITOR             |    Properties.WATER_CONTENT                 |  PropertyTypes.FLOAT              | Unit.PURCENT  | water content

## Oil diffuser function

Features an oil diffuser functionnality with speed properties (motor actionned)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.OIL_DIFFUSER             |    Properties.SPEED                 |  PropertyTypes.INTEGER              | Unit.PURCENT  | speed value in %

## Temperature function

Features a temperature functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.TEMPERATURE             |    Properties.TEMPERATURE                 |  PropertyTypes.FLOAT              | Unit.CELSIUS  | temperature value in °C

## Humidity function

Features a humidity functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.HUMIDITY             |    Properties.HUMIDITY                 |  PropertyTypes.FLOAT              | Unit.PURCENT  | humidity value in percent


## Button function

Features a Button functionnality (key pressed, long pressed ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.BUTTON             |    Properties.STATE                 |  PropertyTypes.BUTTON_STATE              | Unit.NONE  | button last state