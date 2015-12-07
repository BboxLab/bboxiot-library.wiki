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

You have to subscribe to event with topic `CONNECTION` to receive connection event and get a feedback about association request completion or failure.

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

Call `int connect(String deviceUuid)` API :

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.connection;

.....


int status = bboxIotService.getBluetoothManager().connect("bt78A5045A9E78");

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

## Add a device to association list

If you want to add advertizing device without going through the scanning and association phase, it is possible to add a static device to association list.
Note that, this will not work on device NOT in advertizing mode.
This is the way to go if you want to associate a button from which you know the device address / device uid / manufacturer name / product name :

```
GenericDevice genericDevice = new GenericDevice();

BluetoothSmartDevice device = new BluetoothSmartDevice("01:02:03:04:05:06", 
	"bt010203040506",
	new ArrayList<>(), 
	new byte[]{}, 
	0, 
	genericDevice, 
	ConnectionMode.MODE_ADVERTIZING);

String request = EventBuilder.buildAddDeviceEvent(device).toJsonString();

boolean status = addDeviceToAssociationList(request)

if (status) {
	// device has successfully been added to association list
}
else {
	// device association failure (maybe something is wrong in your BluetoothSmartDevice object)
}

```
Note that an `ASSOCIATION_COMPLETE` event will be sent if device is successfully associated

### Bluetooth association / connection event

#### Topic & Events

subscription TOPIC : `EventSubscription.CONNECTION`

You can catch following association/connection event with `fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.enums.ConnectionState` enum :

| enum string |   enum value  |       description           |
|------------|-----------|--------------------|
| ASSOCIATION_COMPLETE      |  1  | a device has been associated   |
| CONNECTED       |   2     | a device has been connected   |
| DISCONNECTED   |    3   | a device has been disconnected    |
| DEVICE_NOT_FOUND | 4    |      a device was not found on network  |
| CONNECTION_ERROR |  5   | a device failed to connect  |
| CONNECTION_IDLE |  6   | all connections are in idle state  |

#### Event subscription

If you want to catch incoming Bluetooth connection change, you have to register to Bluetooth state event with `String subscribe(String request, IBluetoothEventListener listener)`.<br/>
Arguments are : 

* `String request` 

This is JSON string request featuring a set of `EventSubscription` element. `EventSubscription` is an enum which contains all subscription types, a client can registrate to.<br/>


* `IBluetoothEventListener listener` 

This is a listener whose callback will be called on each event pushed by BboxIoT service

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.IBluetoothEventListener;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.IGenericEvent;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.impl.BluetoothStateEvent;
......
IBboxIotService service = .... ;
......

Set<EventSubscription> subscriptionSet = new HashSet<>();
subscriptionSet.add(EventSubscription.CONNECTION);

String request = EventBuilder.buildSubscription(subscriptionSet).toJsonString();

String listenerId = bboxIotService.getBluetoothManager().subscribe(request, new IBluetoothEventListener.Stub() {

	public void onEventReceived(int type, int topic, String event) {

		IGenericEvent genericEvent = IotEvent.parse(event);

		if (genericEvent != null) {

			if (genericEvent instanceof AssociationEvent) {

				AssociationEvent btEvent = (AssociationEvent) genericEvent;

				BtConnection connection = btEvent.getConnection();

				switch (btEvent.getState()) {

					case ASSOCIATION_COMPLETE: {
						break;
					}
					case CONNECTED: {
						break;
					}
					case DISCONNECTED: {
						break;
					}
					case DEVICE_NOT_FOUND: {
						break;
					}
					case CONNECTION_ERROR: {
						break;
					}
					case CONNECTION_IDLE: {
						beak;
					}
				}
			}
		}
	}
});
```

You will notice that we use `EventBuilder` class to build subscription JSON event which take a Set of `EventSubscription` as input parameter. You can add as much `EventSubscription` entries as you want if you want to subscribe to other subscription types.

Event is parsed with `IGenericEvent IotEvent.parse(String event)` which will give you an interface you can cast to whichever Event you are interested in.

#### Event object : `AssociationEvent`

| method |   type  |       description           |
|------------|-----------|--------------------|
| getConnection()      |  BtConnection  | Bluetooth connection object which triggered the event  |
| getState()       |  ConnectionState | connection state received   |

### Delete a device from waiting list

When you want to connect to a lot of device, all connections will be processed one after another. This queue is controlled inside BboxIoT. Furthermore, when a client wants to connect devices when there is already a device connecting, they will be added in a "waiting list" (FIFO). The process will go on until this list is empty. Thus, if you dont want these devices to connect anymore, you can remove them from the waiting list with `deleteWaitingConnection()` API.
This API will clear the waiting list :

```
iotService.deleteWaitingConnections();
```

<i>Note : you know if connection has been added to waiting list reading return parameter of `ConnectionStatus connect(String deivceUid)` API</i>

### Keep a device connected

In Android implementation, you cant connect more than 7 devices simultaneously. Thus, BboxIoT will disconnect a device when the maximum number is reached to be able to control as much device as possible simultaneouly.

To prevent a device from being disconnected, you can use `keepConnected(String deviceUid)` API to make sure this device will remain connected.

A call to ``keepConnected(String deviceUid)`` will prevent the device from being disconnected : 

```
iotService.keepConnected("bt78A50459F7B9");
```

To authorize disconnection for this device : 

```
iotService.keepConnected(null);
```
