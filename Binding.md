## Binding to BboxIoT Service

To use BboxIoT API, you have to bind to BboxIoT service.

Create a binding to component with package name `fr.bouyguestelecom.tv.bboxiot.main` and service `fr.bouyguestelecom.tv.bboxiot.main.IotService`: 

```
import fr.bouyguestelecom.tv.bboxiot.IBboxIotService;

...........

IBboxIotService iotService;

...........

//create intent
Intent intent = new Intent();
intent.setComponent(ComponentName.unflattenFromString("fr.bouyguestelecom.tv.bboxiot.main/.IotService"));

ServiceConnection mServiceConnection = new ServiceConnection() {

	@Override
	public void onServiceConnected(ComponentName componentName, IBinder service) {

		Log.i(TAG, "Service IoT has connected");

		//get api wrapper
		iotService = IBboxIotService.Stub.asInterface(service);

	}

	@Override
	public void onServiceDisconnected(ComponentName componentName) {

		Log.i(TAG, "Service IoT has disconnected");

	}
};

boolean isBound = getApplicationContext().bindService(intent, 
	mServiceConnection, 
	Context.BIND_AUTO_CREATE);

```
## Bluetooth API

You can access to Bluetooth API from `IBboxIotService.getBluetoothManager()` which is an AIDL interface referencing all Bluetooth API described in this wiki

```
IBluetoothManager bluetoothManager = IBboxIotService.getBluetoothManager();

.........

```