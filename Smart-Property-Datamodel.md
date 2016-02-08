# Smart Property Datamodel

## Switch function

Features a switch ON/OFF functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.SWITCH (1)             |    Properties.ONOFF (1)                 |  PropertyTypes.BOOLEAN (2)              | Unit.NONE (0)  | state ON/OFF

## RGB Led function

Features an RGB led functionnality (setting color /intensity ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.RGB_LED (5)             |    Properties.COLOR (14)                 |  PropertyTypes.INTEGER (1)              | Unit.NONE (0)  | color value in int (ARGB)
|   Functions.RGB_LED (5)             |    Properties.INTENSITY (15)                 |  PropertyTypes.INTEGER (1)              | Unit.PURCENT (2)  | color intensity


## White Led function

Features a White led functionnality (setting temperature /intensity ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.RGB_LED (5)             |    Properties.TEMPERATURE (16)                 |  PropertyTypes.INTEGER (1)              | Unit.PURCENT (2)  | white temperature in %
|   Functions.RGB_LED (5)             |    Properties.INTENSITY (15)                 |  PropertyTypes.INTEGER (1)             | Unit.PURCENT (2)  | white intensity

## Smart Meter function

Features a power metering device functionnality


|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.SMART_METER (2)             |    Properties.CURRENT (2)                 |  PropertyTypes.FLOAT (3)              | Unit.AMPERE (4)  | value of current 
|   Functions.SMART_METER (2)            |    Properties.TENSION (3)                 |  PropertyTypes.FLOAT (3)             | Unit.VOLTAGE (3)  | value of voltage 
|   Functions.SMART_METER (2)             |    Properties.POWER_FACTOR (4)                 |  PropertyTypes.NONE (0)              | Unit.AMPERE (4)  | value of power factor 
|   Functions.SMART_METER (2)             |    Properties.ACTIVE_POWER (5)                 |  PropertyTypes.FLOAT (3)              | Unit.WATT (6)  | value of active power 
|   Functions.SMART_METER (2)             |    Properties.REACTIVE_POWER (6)                 |  PropertyTypes.FLOAT (3)              | Unit.NONE (0)  | value of reactive power
|   Functions.SMART_METER (2)             |    Properties.REACTIVE_POWER (6)                 |  PropertyTypes.FLOAT (3)              | Unit.WATT (6)  | value of reactive power
|   Functions.SMART_METER (2)             |    Properties.FREQUENCY_MEASUREMENT (7)                 |  PropertyTypes.INTEGER (1)              | Unit.SECOND (5)  |  how frequent measurement are requested

## Battery function

Features a battery functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.BATTERY (3)             |    Properties.STATE (8)                 |  PropertyTypes.INTEGER (1)             | Unit.PURCENT (2)  | battery state in %

## Plant Monitor function

Features a plant monitoring devices (get sensor info of your plant)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.PLANT_MONITOR (4)             |    Properties.SUNLIGHT (9)                 |  PropertyTypes.FLOAT (3)              | Unit.NONE (0) | sunlight
|   Functions.PLANT_MONITOR (4)             |    Properties.AIR_TEMPERATURE (10)                 |  PropertyTypes.FLOAT (3)              | Unit.NONE (0)  | air temperature
|   Functions.PLANT_MONITOR (4)             |    Properties.SOIL_TEMPERATURE (11)                 |  PropertyTypes.FLOAT (3)              | Unit.NONE (0)  | soil temperature
|   Functions.PLANT_MONITOR (4)             |    Properties.SOIL_ELECTRODUCTIVITY (12)                 |  PropertyTypes.FLOAT (3)              | Unit.NONE (0)  | soil electroductivity
|   Functions.PLANT_MONITOR (4)             |    Properties.WATER_CONTENT (13)                 |  PropertyTypes.FLOAT (3)              | Unit.PURCENT (2)  | water content

## Oil diffuser function

Features an oil diffuser functionnality with speed properties (motor actionned)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.OIL_DIFFUSER (7)             |    Properties.SPEED (17)                 |  PropertyTypes.INTEGER (1)              | Unit.PURCENT (2)  | speed value in %

## Temperature function

Features a temperature functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.TEMPERATURE (8)             |    Properties.TEMPERATURE (16)                 |  PropertyTypes.FLOAT (3)              | Unit.CELSIUS (1)  | temperature value in °C

## Humidity function

Features a humidity functionnality

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.HUMIDITY (9)             |    Properties.HUMIDITY (18)                 |  PropertyTypes.FLOAT (3)              | Unit.PURCENT (2) | humidity value in percent


## Button function

Features a Button functionnality (key pressed, long pressed ....)

|   Function         |    Property  |  type      | unit |  description      |
|----------------------|------------------|------------------------|------------------------|-----------------------|
|   Functions.BUTTON  (10)             |    Properties.STATE (8)                 |  PropertyTypes.BUTTON_STATE (7)              | Unit.NONE (0) | button last state