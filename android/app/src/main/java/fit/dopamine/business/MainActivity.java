package fit.dopamine.business;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import com.pingwang.bluetoothlib.BaseBlueToothActivity;

import org.json.JSONException;
import org.json.JSONObject;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public final class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "flutter/dopamine";
    private MethodChannel.Result result;

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler(
                        (call, result) -> {
                            this.result=result;
                            Log.d("TAG", "configureFlutterEngine: ");
                            if (call.method.equals("start")){
                                Log.d("TAG", "configureFlutterEngine: start");
                                Intent myIntent = new Intent(this, BlutoothActivity.class);

                                // Hardcoded values
                               int gender = call.argument("gender"); // 1 for male, 2 for female
                                int age = call.argument("age"); // Age value
                                int heightCm = call.argument("height"); 
                                
                                // Add extras to the intent
                                myIntent.putExtra("gender", gender);
                                myIntent.putExtra("age", age);
                                myIntent.putExtra("height_cm", heightCm);

                                myIntent.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
//                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
//                                    Log.d("TAG", "configureFlutterEngine: serviceeee");
////                                    startService(myIntent);
//                                }
//                                startActivityForResult(myIntent,0);
                                this.startActivityForResult(myIntent,1);
                            }
                        }
                );

    }

  @Override
protected void onActivityResult(int requestCode, int resultCode, Intent data) {
    super.onActivityResult(requestCode, resultCode, data);
    if (requestCode == 1) { // Check if this is the response we're waiting for
        if (resultCode == RESULT_OK && data != null) { // Also check for RESULT_OK
            if (result != null) {
                result.success(data.getStringExtra("data"));
                result = null; // Reset after use
            } else {
                Log.e("TAG", "Result is null in onActivityResult");
            }
        } else {
            if (result != null) {
                result.error("ERROR", "Failed or cancelled operation", null);
                result = null; // Reset after use
            }
        }
    }
}

}
