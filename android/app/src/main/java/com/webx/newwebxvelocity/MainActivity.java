package com.webx.newwebxvelocity;
import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import org.json.JSONObject;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;


public class MainActivity extends FlutterActivity {

    private static final String SCAN_CHANNEL = "com.webx.dimension";
    private static final int SCAN_REQUEST_CODE = 1001;
    private MethodChannel.Result pendingResult;

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        FlutterEngine flutterEngine = getFlutterEngine();
        if (flutterEngine != null) {
            setupScanChannel(flutterEngine);
        }
    }

    private void setupScanChannel(FlutterEngine flutterEngine) {
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), SCAN_CHANNEL)
                .setMethodCallHandler((call, result) -> {
                    Log.d("TAG", "Scan Channel Received: " + call.method);
                    if (call.method.equals("scanDimensions")) {
                        pendingResult = result;
                        Intent intent = new Intent(this, DimensionResultActivity.class);
                        startActivityForResult(intent, SCAN_REQUEST_CODE);
                    } else {
                        result.notImplemented();
                    }
                });
    }

    @Override
    public void onActivityResult(int requestCode, int resultCode, @Nullable Intent data) {
        super.onActivityResult(requestCode, resultCode, data);

        if (requestCode == SCAN_REQUEST_CODE) {
            if (resultCode == Activity.RESULT_OK && data != null) {
                try {
                    String length = data.getStringExtra("length");
                    String width = data.getStringExtra("width");
                    String height = data.getStringExtra("height");

                    JSONObject jsonResult = new JSONObject();
                    jsonResult.put("length", length);
                    jsonResult.put("width", width);
                    jsonResult.put("height", height);

                    String dimensions = jsonResult.toString();

                    if (pendingResult != null) {
                        pendingResult.success(dimensions);
                        pendingResult = null;
                    }
                } catch (Exception e) {
                    if (pendingResult != null) {
                        pendingResult.error("ERROR", "Failed to process data", null);
                        pendingResult = null;
                    }
                }
            } else {
                if (pendingResult != null) {
                    pendingResult.error("ERROR", "No data received", null);
                    pendingResult = null;
                }
            }
        }
    }


    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        setupScanChannel(flutterEngine);
    }

}


