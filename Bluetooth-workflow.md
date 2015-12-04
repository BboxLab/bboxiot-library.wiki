## API : Bluetooth workflow

These API are used to monitor Bluetooth flow state to avoid bugs and connection issues with Android Blutooth APIs :

* retrieve Bluetooth workflow state
* delete connection in waiting list
* prevent a specific device from connecting
* allow all devices to connect
* remove a device from disconnection list
* keep a device connected (prevent this device from disconnecting)

#### Bluetooth Workflow state

Bluetooth workflow state helps to maintain a stable interaction with Bluetooth Android APIs to avoid bugs and connection issues

```
int state = iotService.getBluetoothFlowState();
```

<div></div>

Possible states : 

| name                                                                | value              | description       |
|---------------------------------------------------------------------|--------------|------------------------|
| STATE_NONE                                                          |      0             |   initial  |
| STATE_CONNECT                                                       |      1             |   connection |
| STATE_SCAN                                                                  |                    2              |    scanning due to device not found |
| STATE_SCAN_SUCCESS                                                                  |                    4              |   scanning success |
| STATE_SCAN_FAILURE                                                                  |                    3              |   scan failure (device not found) |
| STATE_CONNECT_GATT                                                                  |                    5              |   connect to gatt server |
| STATE_CONNECT_GATT_ERROR                                                                  |                    8              |  gatt connection error |
| STATE_CONNECT_GATT_TIMEOUT                                                                  |                    7              | gatt connection timeout | |
| STATE_CONNECT_GATT_SUCCESS                                                                  |                    6              | gatt connection success |
| STATE_SERVICE_DISCOVERY                                                                  |                    9              | service discovery |
| STATE_SERVICE_DISCOVERY_SUCCESS                                                                  |                    10              |  service discovery success |
| STATE_SERVICE_DISCOVERY_ERROR                                                                  |                    12              |   service discovery error |
| STATE_SERVICE_DISCOVERY_TIMEOUT                                                                  |                    11              | service discovery timeout |
| STATE_INIT_DEVICE                                                                  |                    13              | device initialization |
| STATE_INIT_SUCCESS                                                                  |                    14              | device initialization success | |
| STATE_INIT_TIMEOUT                                                                  |                    15              | device initialization timeout |
| STATE_INIT_ERROR                                                                  |                    16              | device initialization error |
| STATE_DISCONNECT                                                                  |                    17              | disconnection |
| STATE_DISCONNECT_SUCCESS                                                                  |                    18              | disconnection success |
| STATE_DISCONNECT_TIMEOUT                                                                  |                    19              | disconnection timeout |
| STATE_GATT_CLOSE                                                                  |                    21              |  close gatt server |
| STATE_PROCESS_NEXT_DISCONNECTION                                                                  |                    22              | process next device to disconnect | |
| STATE_PROCESS_SCAN                                                                  |                    23              | scan processing state |
| STATE_PROCESS_NEXT_CONNECTION                                                                  |                    24              | process next device to connect |
| STATE_SCAN_DEVICES                                                                  |                    25              | scanning state (from a regular API call) |
| STATE_SCAN_DEVICES_END                                                                  |                    26              | scanning ended state |
| STATE_RETRY_CONNECTION                                                                  |                    27              | retry a connection for a device |
| STATE_BLUETOOTH_OFF                                                                  |                    28              | bluetooth switched to off |
| STATE_BLUETOOTH_ON                                                                  |                    29              | bluetooth switched to on |
| STATE_DISCONNECT_MAX_DEVICE                                                                  |                    30              | disconnect devices due to bluetooth limitation |
| STATE_SCAN_PENDING                                                                  |                    31                       | state where we have to look if scan is to be launched |

<div></div>

#### Delete a device from waiting list

A call to ``deleteWaitingConnection()`` will delete device entry from waiting list

#### Prevent device from connecting

You can block all connection attemp except for a single device with ``blockConnectionExcept(String deviceUid)``, this can be useful if you have a waiting connection list and want to ensure that only your specified device will connect :

```
iotService.blockConnectionExcept("bt78A50459F7B9");
```
This will block all connection for device which are not bt78A50459F7B9


### Allow all devices to connect

To unlock connection :

```
iotService.unlockConnections();
```

#### Remove device from disconnection list

When a device is disconnected, it is asynchronous and it takes time for the Android Bluetooth API to get Bluetooth disconnected signal. Furthermore, it can eventually timeout and never receive that signal. To ensure, no other task are performed during disconnection there is a disconnection list that contains all device calling a `disconnect()`. When disconnection is processed, the device is removed from this list.

There are some case where a device is disconnected and then reconnected. The device is not removed from disconnection list when it is connected since it can be wanted to connect and disconnect the device immediately. Thus, you have the api ``removeFromDisconnectionList(String deviceUid)`` which aims at removing a device from disconnection list to avoid this device to be disconnnected after it connected successfully.

```
iotService.removeFromDisconnectionList("bt78A50459F7B9");
```

#### Keep a device connected

A call to ``setDeviceUidToKeepConnected(String deviceUid)`` would prevent the device from disconnecting indefinitly.

```
iotService.setDeviceUidToKeepConnected("bt78A50459F7B9");
```

Then to authorize disconnection for this device : 

```
iotService.setDeviceUidToKeepConnected(null);
```