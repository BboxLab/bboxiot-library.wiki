## API : Bluetooth State

These API are used to set and retrieve bluetooth state direcly from BboxIoT service


### Retrieve Bluetooth state

Use `getBluetoothState()` method of Bluetooth manager :

```
IBboxIotService service = .... ;


boolean btState = service.getBluetoothManager().getBluetoothState();

if (btState){
	//bluetooth is ON
}
else {
	//bluetooth is OFF
}

```

### Set Bluetooth state

Use `boolean setBluetoothState(boolean state)` method if Bluetooth manager :

```
IBboxIotService service = .... ;


boolean status = service.getBluetoothManager().setBluetoothState(false);

if (status) {
	// Bluetooth set OFF request has been sent successfully
} else {
	// Bluetooth set OFF request has failed
}

```

This method return a boolean value set to `true` if request has been set successfully or `false` if request failed.
For instance, `false` is returned if you are trying to set the same bluetooth state as the current state.

<div></div>

### Bluetooth state event

If you want to catch incoming Bluetooth state change, you have to register to Bluetooth state event with `String registerEvents(String request, IBluetoothEventListener listener)`.<br/>
Arguments are : 

* `String request` 

This is JSON string request featuring a set of `EventRegistration` element. `EventRegistration` is an enum which contains all registration types, a client can registrate to.<br/>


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

Set<EventRegistration> registrationSet = new HashSet<>();
registrationSet.add(EventRegistration.REGISTRATION_BLUETOOTH_STATE);

String request = EventBuilder.buildRegistration(registrationSet).toJsonString();

bboxIotService.getBluetoothManager().registerEvents(request, new IBluetoothEventListener.Stub() {

	public void onEventReceived(int type, int topic, String event) {

		IGenericEvent genericEvent = IotEvent.parse(event);

		if (genericEvent != null) {

			if (genericEvent instanceof BluetoothStateEvent) {

				BluetoothStateEvent btEvent = (BluetoothStateEvent) genericEvent;

				if (btEvent.getBluetoothState()) {
					// bluetooth state has been set to ON
				} else {
					// bluetooth state has been set to OFF
				}
			}
		}
	}
});
```

You will notice that we use `EventBuilder` class to build registration JSON event which take a Set of `EventRegistration` as input parameter. You can add as much `EventRegistration` entries as you want if you want to register to other registration types.

Event is parsed with `IGenericEvent IotEvent.parse(String event)` which will give you an interface you can cast to whichever Event you are interested in.

<div></div>

### JSON Event details

* topic used is 5 (TOPIC_BLUETOOTH_STATE)

### Incoming Bluetooth state event

* event details

| key        |   value type   |       description           |
|------------|-----------|--------------------|
| topic      |  int  | event topic set to  5 (TOPIC_BLUETOOTH_STATE)   |
| type       |   int     | event type set to  4 (EVENT_INCOMING)   |
| event_id   |    string   | event unique identifier    |
| data       |    object   | request data   |

* event data details

| key        |  value type    |    description         |
|------------|-----------|---------------------|
| value      |   bool | bluetooth state value  |

* example

```
{
	"topic": 5,
	"type": 4,
	"event_id": "8qnsq63u90uao2x5u8r5",
	"data": {
		"value": true
	}
}
```

<div></div>

### Bluetooth state registration event

* event details

| key        |   value type   |       description           |
|------------|-----------|--------------------|
| topic      |  int  | event topic set to  5 (TOPIC_BLUETOOTH_STATE)   |
| type       |   int     | event type set to  3 (EVENT_REGISTRATION)   |
| event_id   |    string   | event unique identifier   |
| data       |    object   | request data   |

* event data details

| key        |  value type    |    description         |
|------------|-----------|---------------------|
| data       |   array of int | an array of `EventRegistration` enum value  |

* example

```
{
	"topic": 5,
	"type": 3,
	"event_id": "eqrx91rzikifv6zucool",
	"data": {
		"data": [4]
	}
}
```

<i>`EventRegistration` value is 4 for REGISTRATION_BLUETOOTH_STATE</i>

