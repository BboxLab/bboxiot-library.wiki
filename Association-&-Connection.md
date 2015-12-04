## API : Association & Connection

These API are used to associate / disassociate a BLE device and connect / disconnect to/from it :

* associate a device
* disassociate a device
* disassociate all devices
* connect to a device
* disconnect from a device
* retrieved list of associated devices

## Associate device

Association is the pairing process, it will connect to BLE device and register it in local database

```
boolean status = bboxIotService.getBluetoothManager().associateDevice("bt78A5045A9E78");

if (status){
	// association request has been sent successfully
}
else {
	// asociation request failed
}

```

You have to register to event with topic `REGISTRATION_CONNECTION` to receive connection event and get a feedback about association request completion or failure.

## Disassociate device

You can disassociate a device in association list with `boolean disassociateDevice(String deviceUid)` API :

```
boolean status = bboxIotService.getBluetoothManager().disassociateDevice("bt78A5045A9E78");

if (status){
	// disassociation request has been sent successfully
}
else {
	// disassociation request failed
}

```

<div></div>

## Disassociate all devices

`boolean disassociateAll()` will clear all devices in association list

```
boolean status = bboxIotService.getBluetoothManager().disassociateAll();

if (status){
	// disassociation request has been sent successfully
}
else {
	// disassociation request failed
}

```

## Association list

Association list features all associated device in local database.

Retrieve association list with `String getAssociationList()` API giving a json string, you can parse with `Map<String, BtConnection> IotEvent.parseAssociationList(String request)` method :

```
String associationListReq = bboxIotService.getBluetoothManager().getAssociationList();

Map<String, BtConnection> associationList = IotEvent.parseAssociationList(associationListReq);

```

`Map<String, BtConnection>` features bluetooth device uid in key and `BtConnection` for the value

<i>Note : a BLE device cant show up in both scanning list and association list. Once a device is associated, it wont show up in scanning list until it is disassociated</i>

<div></div>

## Connect

You have to connect to a BLE device in order to be able to control its characterisitics (read / write data).

Call `int connect(String deviceUuid,int attempt,boolean maxPriority)` API :

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.connection;

.....


int status = bboxIotService.getBluetoothManager().connect("bt78A5045A9E78", 2 ,true);

ConnectionStatus connectionStatus = ConnectionStatus.getStatus(status);

switch (connectionStatus){
	
	case CONNECTION_SUCCESS:
	{
		// connection has been initiated successfully
		break;
	}
	case CONNECTION_FAILURE:
	{
		// connection has failed
		break;
	}
	case CONNECTION_WAITING:
	{
		// connection is in waiting status
		break;
	}
}

```

* Connection status

|   name             |    value          |    description      |
|--------------------|-------------------|---------------------|
|   CONNECTION_SUCCESS  |    0           |    connection is successfully initiated                   |
|   CONNECTION_FAILURE  |    1           |    connection has failed                   |
|   CONNECTION_WAITING  |    2           |    connection for this device is added to waiting list                   |

<div></div>

## Disconnect

You can disconnect a device with `boolean disconnect(String deviceUuid)` API :

```
boolean status = bboxIotService.getBluetoothManager().disconnect("bt78A5045A9E78");

if (status) {
	// disconnect request successfully initiated
}
else {
	// disconnect request failure
}

```

## Get a connection element from device uid

You can retrieve directly an element of association list by device uid with `String getConnection(String deviceUid)` API :

Retrieve connection item with `String getConnection(String deviceUid)` API giving a json string, you can parse with `BtConnection IotEvent.parseConnectionItem(String request)` method :

```
String connectionReq = bboxIotService.getBluetoothManager().getConnection("bt78A5045A9E78");

BtConnection connection = IotEvent.parseConnectionItem(connectionReq);

```

## Check device uid presence

You can check if device with a given uid is in association list with `boolean hasConnection(String deviceUid)` API :

```
boolean check = bboxIotService.getBluetoothManager().hasConnection("bt78A5045A9E78");

if (check) {
	// device with uid "bt78A5045A9E78" is in association list
}
else {
	// device with uid "bt78A5045A9E78" is not in association list
}

```