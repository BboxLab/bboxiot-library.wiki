## Generic Device

This is a generic device defining a specific supported device and a protocol.

A Generic device object is instanced by `fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.config.GenericDevice` class

* `GenericDevice` features following fields :

| Property   |   type    |  method name  |     description           |
|------------|-----------|---------------|--------------------------------------------------|
| supportedDevice      |  SupportedDevices      |   getSupportedDevice() |  identify a specifici manufacturer/product couple |
| protocol           |   Protocols               |    getProtocol()            |  identify device protocol   |


## Bluetooth Smart device

This is a Bluetooth Device item defining information about this device on the Bluetooth network.

A Bluetooth Smart device object is instanced by `fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.BluetoothSmartDevice` class

* `BluetoothSmartDevice` features following fields :

| Property   |   type    |  method name  |     description           |
|------------|-----------|---------------|--------------------------------------------------|
| genericDevice      |  GenericDevice      |   getGenericDevice() |  generic device object used to identify the device precisely with protocol used and product/manufacturer name  |
| deviceUp           |   int               |    isUp()            |  define if device is present on Bluetooth network or not   |
| deviceUuid         |   String            | getDeviceUuid()      | device unique identifier |
| deviceNameList     |   List<String>      | getDeviceNameList()  | a list of String used to identify Bluetooth device from device name value present in advertizing frames | 
| manufacturerData   |   byte[]            | getManufacturerData() | an array of byte defining a filter to identify Bluetooth device from manufacturer data present in advertizing frame |
| lastActivityTimeStamp | long             | getLastActivityTime() | timestamp indicating the last time device was seen on network |
| deviceMode            | ConnectionMode   | getDeviceMode()       | a ConnectionMode item defining in which mode Bluetooth device is set |
| address               | String           | getDeviceAddress()    | Bluetooth device address |
| device                | BluetoothDevice  | getDevice()           | Android Bluetooth device object |

## Bluetooth Connection

This is a Bluetooth Connection item defining Bluetooth device connection lifecycle 

A Bluetooth Connection object is instanced by `fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.connection.BtConnection` class

* `BtConnection` features following fields : 


| Property   |   type    |  method name  |     description           |
|------------|-----------|---------------|--------------------------------------------------|
| btSmartDevice      |  BluetoothSmartDevice      |   getBtSmartDevice()  |  Bluetooth Smart device object linked to this connection |
| firstConnection    |  boolean                   |   isFirstConnection() | property set to true when device has connected at least one time |
| busy               |  boolean                   |   isBusy()            | property set to true when device is busy. This means the device is connecting or disconnecting |
| deviceUuid         | String                     |   getDeviceUuid()     | device unique identifier |
| connected          | boolean                    |  isConnected()        | device connection status |

