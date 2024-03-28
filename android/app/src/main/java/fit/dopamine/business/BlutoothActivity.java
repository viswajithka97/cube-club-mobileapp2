package fit.dopamine.business;

import android.Manifest;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Handler;
import android.util.Log;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ListView;
import android.widget.TextView;
import org.json.JSONException;
import org.json.JSONObject;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

import com.google.gson.Gson;
import com.pingwang.bluetoothlib.BaseBlueToothActivity;
import com.pingwang.bluetoothlib.BroadcastDataParsing;

import java.util.ArrayList;
import java.util.List;

import cn.net.aicare.algorithmutil.AlgorithmUtil;
import cn.net.aicare.algorithmutil.BodyFatData;

public class BlutoothActivity extends BaseBlueToothActivity implements BroadcastDataParsing.OnBroadcastDataParsing {
    private static final int REQUEST_ALL_PERMISSIONS = 1;
    private static final String[] PERMISSIONS = {
            android.Manifest.permission.BLUETOOTH,
            android.Manifest.permission.BLUETOOTH_ADMIN,
            Manifest.permission.ACCESS_FINE_LOCATION,
            // Add more permissions if needed
    };

    private BroadcastDataParsing mBroadcastDataParsing;
    private int[] TianShengKey = new int[]{0x54493049, 0x4132794E, 0x53783148, 0x476c6531};
//    private ListView mListView;
    // private List<String> mStringList = new ArrayList<>();
    private ArrayAdapter mArrayAdapter;

    // TextView broadcastText;
    // Button saveButton;

    private int gender = 1; // Default to male
    private int age = 18; // Default age
    private int heightCm = 170; // Default height in cm


    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Log.d("TAG", "onCreate: inside oncreateee");

        // Retrieve gender, age, and height from intent extras
        gender = getIntent().getIntExtra("gender", 1); // Default to male
        age = getIntent().getIntExtra("age", 18); // Default age
        heightCm = getIntent().getIntExtra("height_cm", 170); // Default height in cm
        System.out.println(heightCm);

        // setTitle("Loading Data");
        // setContentView(R.layout.activity_blutooth);
        // broadcastText=findViewById(R.id.broadcastText);
        // saveButton=findViewById(R.id.saveButton);
        // saveButton.setOnClickListener(
        //         new View.OnClickListener() {
        //             @Override
        //             public void onClick(View v) {
                        
        //             }
        //         }
        // );
        mBroadcastDataParsing = new BroadcastDataParsing(this);

        // Check and request permissions
        checkAndRequestPermissions();

        // Intent backIntent=new Intent();
        //                 backIntent.putExtra("data",R.id.broadcastText);
        //                 setResult(1,backIntent);
        //                 finish();

        // attemptToSendDataAfterDelay(broadcastText.getText().toString());
    }
    private void checkAndRequestPermissions() {
        Log.d("TAG", "checkAndRequestPermissions: insidee checkPermission");
        List<String> missingPermissions = new ArrayList<>();
        for (String permission : PERMISSIONS) {
            if (ContextCompat.checkSelfPermission(this, permission) != PackageManager.PERMISSION_GRANTED) {
                missingPermissions.add(permission);
            }
        }
        Log.d("TAG", "checkAndRequestPermissions: insidee checkPermission after forr");
        if (!missingPermissions.isEmpty()) {
        Log.d("TAG", "checkAndRequestPermissions: insidee missing permission not empty");

            // ActivityCompat.requestPermissions(this, missingPermissions.toArray(new String[0]), REQUEST_ALL_PERMISSIONS);
        }
        Log.d("TAG", "checkAndRequestPermissions: insidee checkPermission after if");
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        Log.d("TAG", "onRequestPermissionsResult: ");
        if (requestCode == REQUEST_ALL_PERMISSIONS) {
            // Check if all permissions are granted
            boolean allPermissionsGranted = true;
            for (int result : grantResults) {
                if (result != PackageManager.PERMISSION_GRANTED) {
                    allPermissionsGranted = false;
                    break;
                }
            }
            if (allPermissionsGranted) {
                // All permissions granted, proceed with your app logic
                // For example, start Bluetooth scanning
                startBluetoothScanning();
            } else {
                // Permissions not granted, handle accordingly
                Log.e("MainActivity", "Permissions not granted.");
//                showLogs("Permissions not granted.");
                // You may choose to inform the user and/or gracefully degrade functionality
            }
        }
    }
    private void startBluetoothScanning() {
        // Start Bluetooth scanning
        // Your existing code to start scanning
        Log.d("MainActivity", "Starting Bluetooth scanning...");
        onServiceSuccess(); // Call onServiceSuccess after permissions are granted
    }
    @Override
    public void onServiceSuccess() {
        Log.d("MainActivity", "onServiceSuccess: Bluetooth scanning started");

        // Start Bluetooth scanning
        startScanBle(0, TianShengKey);
//        showLogs("Scan Method Called Successfully");
    }

//    private void updateAdapter() {
//        if (mArrayAdapter != null) {
//            //mArrayAdapter.notifyDataSetChanged();
//        }
//    }
    @Override
    public void onBroadCastData(String mac, String dataHexStr, byte[] data, boolean isAilink) {
        mBroadcastDataParsing.dataParsing(data, isAilink);
    }



    @Override
    public void onServiceErr() {
//        showLogs("onServiceErr");
    }

    @Override
    public void unbindServices() {
//        showLogs("unbindServices");
    }

    @Override
    protected void onScanTimeOut() {
//        showLogs("onScanTimeOut");
    }

@Override
    public void getWeightData(int status, int tempUnit, int weightUnit, int weightDecimal, int weightStatus, int weightNegative, int weight, int adc, int algorithmId, int tempNegative, int temp) {
        String data="status" + status + " weight:" + weight + " weightDecimal:" + weightDecimal + "  weightUnit:" + weightUnit + "  adc" + adc + "  algorithmId" + algorithmId;
        JSONObject json = new JSONObject();

        System.out.println("status: "+status);

        try {
            json.put("weightUnit", weightUnit);
            json.put("weight", weight);
            json.put("weightDecimal", weightDecimal);

            double actualWeight;

            if (weightUnit == 0) {
                actualWeight = weight / Math.pow(10, weightDecimal);
                // actualWeight = (weight / 10);
            } else {
                actualWeight = (weight / Math.pow(10, weightDecimal)) * 0.453592;
            }

            json.put("actualWeight", actualWeight);
                System.out.println("actualWeight: "+actualWeight);


            // mStringList.add("Calling algorithm library method Gender Male 1 Female 2 Age 0-120 (included); Weight 0-220kg (included); Height 0-270cm (included); Impedance less than or equal to 1000");
            // mStringList.add("AlgorithmUtil.getBodyFatData(AlgorithmUtil.AlgorithmType.TYPE_AICARE, sex, age, weight_kg, height_cm, adc);");

            BodyFatData bodyFatData = AlgorithmUtil.getBodyFatData(AlgorithmUtil.AlgorithmType.TYPE_AICARE, gender, age, actualWeight, heightCm, 500);
            // BodyFatData bodyFatData = AlgorithmUtil.getBodyFatData(AlgorithmUtil.AlgorithmType.TYPE_AICARE, 1, 18, 60, 170, 500);
            if (bodyFatData != null) {
                String strbody = new Gson().toJson(bodyFatData);
                System.out.println("Body Fat Data: "+strbody);
                json.put("bodyFatData", strbody);
            }
            
            String jsonString = json.toString();
             attemptToSendDataAfterDelay(jsonString);
            // broadcastText.setText(jsonString);
        } catch (JSONException e) {
            e.printStackTrace();
        }

    }
     private void attemptToSendDataAfterDelay(final String data) {
    if (data == null || data.isEmpty()) {
        Log.d("TAG", "No data to send.");
        return; // No data to send, exit early
    }

    new Handler().postDelayed(new Runnable() {
        @Override
        public void run() {
            // Here, check again if data is still not null or empty, then send it
            if (data != null && !data.isEmpty()) {
                Intent backIntent = new Intent();
                backIntent.putExtra("data", data);
                setResult(1, backIntent);
                finish();
            }
        }
    }, 3000); // 3000 milliseconds delay for 3 seconds
}


}