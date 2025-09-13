package com.webx.newwebxvelocity;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.util.Log;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import android.widget.Toast;

import androidx.activity.EdgeToEdge;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.annotation.RequiresApi;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.drawerlayout.widget.DrawerLayout;
import com.google.android.material.navigation.NavigationView;
import com.webx.newwebxvelocity.utils.Constants;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.Instant;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;

import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.embedding.engine.dart.DartExecutor;
import io.flutter.plugin.common.MethodChannel;

public class DimensionResultActivity extends AppCompatActivity implements NavigationView.OnNavigationItemSelectedListener, ViewTreeObserver.OnWindowFocusChangeListener{

    private static final String TAG = DimensionResultActivity.class.getSimpleName();
    private static final int TOKEN_EXPIRATION_HOURS = 18;
    private static final String IN = "in";
    private static final String READY_STATUS = "READY_STATUS";
    private static final int REQUEST_CODE = 100;

    private static final String DATA_WEDGE_INTENT_ACTION_SCANNING_RESULT = "com.zebra.mobiledimensioning.DW_SCANNING_RESULT";
    private static final String DATA_WEDGE_INTENT_DATA_KEY = "com.symbol.datawedge.data_string";
    private static final String DATA_WEDGE_PROFILE_NAME = "MDClient";

    private Context mContext = null;
    private TextView mTxtLength, mTxtWidth, mTxtHeight;

    private Button mStartDimensioningButton, mScanBarcodeButton;
    private TextView mTextViewInch;
    private TextView mTextViewCm;
    private TextView mTextViewReset;
    private TextView mTextViewLengthIcon, mTextViewWidthIcon, mTextViewHeightIcon;
    private CheckBox mReportImageCheckBox;
    private View mLayoutLength, mLayoutWidth, mLayoutHeight;
    private String mUnit = Constants.INCH;
    private BigDecimal mReadyLength, mReadyWidth, mReadyHeight;
    public static String mBundleVersion, mFrameworkVersion, mServiceVersion, mRegulatoryApproval;

    private ActionBarDrawerToggle actionBarDrawerToggle;
    private DrawerLayout drawerLayout;

    static Instant mTokenExpiration;
    static String token = "";

    // Save values to display after orientation change
    private static boolean mPersistValue = false;
    private static BigDecimal mPersistLength, mPersistWidth, mPersistHeight;
    private static String mPersistLengthStatus = READY_STATUS;
    private static String mPersistWidthStatus = READY_STATUS;
    private static String mPersistHeightStatus = READY_STATUS;
    private static String mPersistUnit = null;

    // Save UI elements when going to About screen
    private static boolean mPersistImage = false;
    private static String mPersistBoxId;
    private static boolean mIsDimensionServiceEnabling = false;
    private static boolean mIsDimensionServiceEnabled = false;
    private static final long ENABLE_RETRY_DELAY = 500L;
    private static final int MAX_ENABLE_RETRIES = 3;
    private static int mEnableRetryCount = 0;

    public static final String RESULT_KEY = "scanned_dimensions";
    private static final String CHANNEL = "com.webx.dimension";
    private MethodChannel methodChannel;

    @Override
    public void onWindowFocusChanged(boolean hasFocus)
    {
        if (hasFocus)
        {
            setDataWedgeProfile();
        }
    }

    private void setDataWedgeProfile()
    {
        Bundle mainBundle = new Bundle();
        mainBundle.putString("PROFILE_NAME", DATA_WEDGE_PROFILE_NAME);
        mainBundle.putString("PROFILE_ENABLED", "true");
        mainBundle.putString("CONFIG_MODE", "CREATE_IF_NOT_EXIST");

        //PLUGIN_CONFIG BUNDLE PROPERTIES
        Bundle intentPluginConfig = new Bundle();
        intentPluginConfig.putString("PLUGIN_NAME", "INTENT");
        intentPluginConfig.putString("RESET_CONFIG", "true");

        Bundle keyStrokePluginConfig = new Bundle();
        keyStrokePluginConfig.putString("PLUGIN_NAME", "KEYSTROKE");
        keyStrokePluginConfig.putString("RESET_CONFIG", "true");

        Bundle intentConfigParams = new Bundle();
        intentConfigParams.putString("intent_output_enabled", "true");
        intentConfigParams.putString("intent_action", DATA_WEDGE_INTENT_ACTION_SCANNING_RESULT);
        intentConfigParams.putInt("intent_delivery", 2);

        intentPluginConfig.putBundle("PARAM_LIST", intentConfigParams);

        Bundle keystrokeConfigParams = new Bundle();
        keystrokeConfigParams.putString("keystroke_output_enabled", "false");

        keyStrokePluginConfig.putBundle("PARAM_LIST", keystrokeConfigParams);

        ArrayList<Bundle> configList = new ArrayList<>();
        configList.add(intentPluginConfig);
        configList.add(keyStrokePluginConfig);

        mainBundle.putParcelableArrayList("PLUGIN_CONFIG", configList);

        Intent setConfigIntent = new Intent();
        setConfigIntent.setAction("com.symbol.datawedge.api.ACTION");
        setConfigIntent.putExtra("com.symbol.datawedge.api.SET_CONFIG", mainBundle);

        sendBroadcast(setConfigIntent);

        Intent switchProfileIntent = new Intent();
        switchProfileIntent.setAction("com.symbol.datawedge.api.ACTION");
        switchProfileIntent.putExtra("com.symbol.datawedge.api.SWITCH_TO_PROFILE", DATA_WEDGE_PROFILE_NAME);

        sendBroadcast(switchProfileIntent);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_dimension_result);
        initialization();

        FlutterEngine flutterEngine = new FlutterEngine(this);
        flutterEngine.getDartExecutor().executeDartEntrypoint(
                DartExecutor.DartEntrypoint.createDefault()
        );

        methodChannel = new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL);

        mReportImageCheckBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener()
        {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked)
            {
                Log.d("TAG", "ImageCheckBox: "+mIsDimensionServiceEnabled);
                if (mIsDimensionServiceEnabled)
                {
                    sendIntentApi(Constants.INTENT_ACTION_SET_DIMENSION_PARAMETER, Constants.REPORT_IMAGE, isChecked);
                }
            }
        });

        mTextViewInch.setOnClickListener(new View.OnClickListener()
        {
            @SuppressLint("UseCompatLoadingForDrawables")
            @Override
            public void onClick(View v)
            {
                callIntentApiForToggleSwitch(Constants.INCH);
                mTextViewInch.setBackground(mContext.getResources().getDrawable(R.drawable.selected_inch_bg, null));
                mTextViewCm.setBackground(mContext.getResources().getDrawable(R.drawable.unselected_cm_bg, null));
            }
        });

        mTextViewCm.setOnClickListener(new View.OnClickListener()
        {
            @SuppressLint("UseCompatLoadingForDrawables")
            @Override
            public void onClick(View v)
            {
                callIntentApiForToggleSwitch(Constants.CM);
                mTextViewInch.setBackground(mContext.getResources().getDrawable(R.drawable.unselected_inch_bg, null));
                mTextViewCm.setBackground(mContext.getResources().getDrawable(R.drawable.selected_cm_bg, null));
            }
        });

        mStartDimensioningButton.setOnClickListener(new View.OnClickListener()
        {
            @Override
            public void onClick(View view)
            {
                Log.d(TAG, "Start Dimensioning");
                if (mIsDimensionServiceEnabled)
                {
                    sendIntentApi(Constants.INTENT_ACTION_GET_DIMENSION, Constants.PARCEL_ID, "");
                }
                disableStartDimensioningButton();
            }
        });

    }

    public void callIntentApiForToggleSwitch(String selectedUnit)
    {
        mPersistValue = false;
        if (mIsDimensionServiceEnabled)
        {
            Log.d(TAG, "Calling Set Dimension Parameter Intent selectedUnit = " + selectedUnit);
            sendIntentApi(Constants.INTENT_ACTION_SET_DIMENSION_PARAMETER,
                    Constants.DIMENSIONING_UNIT, selectedUnit);
        }
    }

    public void sendIntentApi(String action, String extraKey, String extraValue)
    {
        Log.d(TAG, "sendIntentApi");
        Bundle extras = new Bundle();
        extras.putString(extraKey, extraValue);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            sendIntentApi(action, extras);
        }
    }

    public void sendIntentApi(String action, String extraKey, boolean extraValue)
    {
        Bundle extras = new Bundle();
        extras.putBoolean(extraKey, extraValue);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            sendIntentApi(action, extras);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    public void sendIntentApi(String action, Bundle extras)
    {
        if (BuildConfig.REQUIRE_TOKEN && (token == null || token.isEmpty()))
        {
            Log.e(TAG, "Token is Null");
            return;
        }

        Log.d(TAG, "sendIntentApi " + action);
        Intent intent = new Intent();
        intent.setAction(action);
        intent.setPackage(Constants.ZEBRA_DIMENSIONING_PACKAGE);
        if (BuildConfig.REQUIRE_TOKEN)
        {
            intent.putExtra(Constants.APPLICATION_PACKAGE, getPackageName());
            intent.putExtra(Constants.TOKEN, token);
        }

        if (extras != null)
        {
            intent.putExtras(extras);
        }

        PendingIntent lobPendingIntent = createPendingResult(REQUEST_CODE, new Intent(),
                PendingIntent.FLAG_UPDATE_CURRENT);

        intent.putExtra(Constants.CALLBACK_RESPONSE, lobPendingIntent);

        if (intent.getAction().equals(Constants.INTENT_ACTION_ENABLE_DIMENSION))
        {
            mIsDimensionServiceEnabling = true;
            mIsDimensionServiceEnabled = false;
            startForegroundService(intent);
        }
        else
        {
            if (intent.getAction().equals(Constants.INTENT_ACTION_DISABLE_DIMENSION))
            {
                disableStartDimensioningButton();
                mIsDimensionServiceEnabling = false;
                mIsDimensionServiceEnabled = false;
                intent.setFlags(Intent.FLAG_RECEIVER_FOREGROUND);
            }
            sendBroadcast(intent);
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, @Nullable Intent intent)
    {
        super.onActivityResult(requestCode, resultCode, intent);
        try
        {
            if (requestCode == REQUEST_CODE)
            {
                if (intent != null)
                {
                    String actionName = intent.getAction();
                    int dimResultCode = intent.getIntExtra(Constants.RESULT_CODE, Constants.FAILURE);
                    String dimResultMessage = intent.getStringExtra(Constants.RESULT_MESSAGE);
                    if (dimResultMessage == null)
                        dimResultMessage = "";
                    Log.d(TAG, "onActivityResult: " + actionName + ", " + dimResultCode + ", " + dimResultMessage);
                    Log.d(TAG, "ActionName: "+actionName);
                    switch (actionName)
                    {
                        case Constants.INTENT_ACTION_ENABLE_DIMENSION:
                            try
                            {
                                if (!mIsDimensionServiceEnabling)
                                {
                                    // We ignore ENABLE response when no longer enabling
                                }
                                else if (dimResultCode == Constants.SUCCESS)
                                {
                                    mIsDimensionServiceEnabled = true;

                                    Bundle params = new Bundle();
                                    if (mReportImageCheckBox.isChecked())
                                    {
                                        params.putBoolean(Constants.REPORT_IMAGE, true);
                                    }
                                    if (mPersistUnit != null)
                                    {
                                        params.putString(Constants.DIMENSIONING_UNIT, mPersistUnit);
                                    }

                                    if (params.isEmpty())
                                    {
                                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                            sendIntentApi(Constants.INTENT_ACTION_GET_DIMENSION_PARAMETER);
                                        }
                                    }
                                    else
                                    {
                                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                            sendIntentApi(Constants.INTENT_ACTION_SET_DIMENSION_PARAMETER, params);
                                        }
                                    }
                                }
                                else if (dimResultCode == Constants.FAILURE && mEnableRetryCount < MAX_ENABLE_RETRIES)
                                {
                                    disableStartDimensioningButton();
                                    mEnableRetryCount++;
                                    new Handler(Looper.getMainLooper()).postDelayed(() ->
                                    {
                                        if (mIsDimensionServiceEnabling)
                                            sendIntentApi(Constants.INTENT_ACTION_ENABLE_DIMENSION, Constants.MODULE,
                                                    Constants.PARCEL_MODULE);
                                    }, ENABLE_RETRY_DELAY);
                                }
                                else
                                {
                                    Log.d(TAG, "onActivityResult: "+dimResultMessage);
                                    Toast.makeText(this, dimResultMessage, Toast.LENGTH_SHORT).show();
                                    disableStartDimensioningButton();
                                }
                            }
                            catch (Exception e)
                            {
                                Log.d(TAG, "Exception : " + e);
                            }
                            break;

                        case Constants.INTENT_ACTION_GET_DIMENSION:
                            try
                            {
                                if (dimResultCode == Constants.SUCCESS)
                                {
                                    BigDecimal length = new BigDecimal(0);
                                    BigDecimal width = new BigDecimal(0);
                                    BigDecimal height = new BigDecimal(0);
                                    String lengthStatus = Constants.NO_DIM;
                                    String widthStatus = Constants.NO_DIM;
                                    String heightStatus = Constants.NO_DIM;
                                    Instant timestamp = null;
                                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                        timestamp = Instant.EPOCH;
                                    }

                                    Bundle extras = intent.getExtras();
                                    if (extras.containsKey(Constants.DIMENSIONING_UNIT))
                                    {
                                        mUnit = intent.getStringExtra(Constants.DIMENSIONING_UNIT);
                                    }
                                    if (extras.containsKey(Constants.LENGTH))
                                    {
                                        length = (BigDecimal) intent.getSerializableExtra(Constants.LENGTH);
                                    }
                                    if (extras.containsKey(Constants.WIDTH))
                                    {
                                        width = (BigDecimal) intent.getSerializableExtra(Constants.WIDTH);
                                    }
                                    if (extras.containsKey(Constants.HEIGHT))
                                    {
                                        height = (BigDecimal) intent.getSerializableExtra(Constants.HEIGHT);
                                    }
                                    if (extras.containsKey(Constants.LENGTH_STATUS))
                                    {
                                        lengthStatus = intent.getStringExtra(Constants.LENGTH_STATUS);
                                    }
                                    if (extras.containsKey(Constants.WIDTH_STATUS))
                                    {
                                        widthStatus = intent.getStringExtra(Constants.WIDTH_STATUS);
                                    }
                                    if (extras.containsKey(Constants.HEIGHT_STATUS))
                                    {
                                        heightStatus = intent.getStringExtra(Constants.HEIGHT_STATUS);
                                    }
                                    if (extras.containsKey(Constants.TIMESTAMP))
                                    {
                                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                            timestamp = (Instant) intent.getSerializableExtra(Constants.TIMESTAMP);
                                        }
                                        Log.d(TAG, "Time stamp is : " + timestamp);
                                    }
                                    if (extras.containsKey(Constants.IMAGE))
                                    {
                                        Bitmap bitmapImage = (Bitmap) intent.getParcelableExtra(Constants.IMAGE);
                                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                            saveImage(bitmapImage, timestamp);
                                        }
                                        Log.d(TAG, "bitmapImage is : " + bitmapImage);
                                    }
                                    if (extras.containsKey(Constants.PARCEL_ID))
                                    {
                                        String PARCEL_ID = intent.getStringExtra(Constants.PARCEL_ID);
                                        Log.d(TAG, "PARCEL_ID is : " + PARCEL_ID);
                                    }

                                    showDimensioningParameterStatus(length, width, height, lengthStatus, widthStatus, heightStatus, mUnit);
                                    sendResultToFlutter();
                                }
                                else
                                {
                                    showDimensioningParameterStatus(mReadyLength, mReadyWidth, mReadyHeight,
                                            READY_STATUS, READY_STATUS, READY_STATUS, mUnit);
                                }
                                if ((dimResultCode != Constants.SUCCESS) && (dimResultCode != Constants.CANCELED))
                                {
                                    Toast.makeText(this, dimResultMessage, Toast.LENGTH_SHORT).show();
                                    sendIntentApi(Constants.INTENT_ACTION_DISABLE_DIMENSION, Constants.MODULE, Constants.PARCEL_MODULE);
                                }
                                else
                                {
                                    enableStartDimensioningButton();
                                }
                            }
                            catch (Exception e)
                            {
                                Log.d(TAG, "Exception : " + e);
                            }
                            break;

                        case Constants.INTENT_ACTION_GET_DIMENSION_PARAMETER:
                            try
                            {
                                if (dimResultCode == Constants.SUCCESS)
                                {
                                    Bundle extras = intent.getExtras();
                                    if (extras.containsKey(Constants.READY_LENGTH))
                                    {
                                        mReadyLength = (BigDecimal) intent.getSerializableExtra(Constants.READY_LENGTH);
                                        Log.d(TAG, "Get Dimension Parameter Result mReadyLength: " + mReadyLength);
                                    }
                                    if (extras.containsKey(Constants.READY_WIDTH))
                                    {
                                        mReadyWidth = (BigDecimal) intent.getSerializableExtra(Constants.READY_WIDTH);
                                        Log.d(TAG, "Get Dimension Parameter Result mReadyWidth: " + mReadyWidth);
                                    }
                                    if (extras.containsKey(Constants.READY_HEIGHT))
                                    {
                                        mReadyHeight = (BigDecimal) intent.getSerializableExtra(Constants.READY_HEIGHT);
                                        Log.d(TAG, "Get Dimension Parameter Result mReadyHeight: " + mReadyHeight);
                                    }
                                    if (extras.containsKey(Constants.DIMENSIONING_UNIT))
                                    {
                                        mUnit = intent.getStringExtra(Constants.DIMENSIONING_UNIT);
                                        Log.d(TAG, "Get Dimension Parameter Result mUnit : " + mUnit);
                                    }
                                    if (extras.containsKey(Constants.BUNDLE_VERSION))
                                    {
                                        mBundleVersion = intent.getStringExtra(Constants.BUNDLE_VERSION);
                                        Log.d(TAG, "Get Dimension Parameter Result mBundleVersion: " + mBundleVersion);
                                    }
                                    if (extras.containsKey(Constants.FRAMEWORK_VERSION))
                                    {
                                        mFrameworkVersion = intent.getStringExtra(Constants.FRAMEWORK_VERSION);
                                        Log.d(TAG, "Get Dimension Parameter Result mFrameworkVersion: " + mFrameworkVersion);
                                    }
                                    if (extras.containsKey(Constants.SERVICE_VERSION))
                                    {
                                        mServiceVersion = intent.getStringExtra(Constants.SERVICE_VERSION);
                                        Log.d(TAG, "Get Dimension Parameter Result mServiceVersion: " + mServiceVersion);
                                    }
                                    if (extras.containsKey(Constants.SUPPORTED_UNITS))
                                    {
                                        String[] supportedUnits = intent.getStringArrayExtra(Constants.SUPPORTED_UNITS);
                                        updateUnitSwitch(supportedUnits);
                                        Log.d(TAG, "Get Dimension Parameter Result supportedUnits: " + Arrays.toString(supportedUnits));
                                    }
                                    if (extras.containsKey(Constants.REGULATORY_APPROVAL))
                                    {
                                        mRegulatoryApproval = intent.getStringExtra(Constants.REGULATORY_APPROVAL);
                                        Log.d(TAG, "Get Dimension Parameter Result mRegulatoryApproval: " + mRegulatoryApproval);
                                    }
                                    if (extras.containsKey(Constants.REPORT_IMAGE))
                                    {
                                        boolean reportImage = intent.getBooleanExtra(Constants.REPORT_IMAGE, false);
                                        Log.d(TAG, "Get Dimension Parameter Result reportImage: " + reportImage);
                                    }
                                    if (mPersistValue && mPersistUnit != null)
                                    {
                                        showDimensioningParameterStatus(mPersistLength, mPersistWidth, mPersistHeight,
                                                mPersistLengthStatus, mPersistWidthStatus, mPersistHeightStatus, mPersistUnit);
                                    }
                                    else
                                    {
                                        showDimensioningParameterStatus(mReadyLength, mReadyWidth, mReadyHeight,
                                                READY_STATUS, READY_STATUS, READY_STATUS, mUnit);
                                    }

                                    enableStartDimensioningButton();
                                }
                                else
                                {
                                    Toast.makeText(this, dimResultMessage, Toast.LENGTH_SHORT).show();
                                    sendIntentApi(Constants.INTENT_ACTION_DISABLE_DIMENSION, Constants.MODULE, Constants.PARCEL_MODULE);
                                }
                            }
                            catch (Exception e)
                            {
                                Log.d(TAG, "Exception : " + e);
                            }
                            break;
                        case Constants.INTENT_ACTION_SET_DIMENSION_PARAMETER:
                            try
                            {
                                if (dimResultCode == Constants.SUCCESS)
                                {
                                    //Below Intent is called to update the ready values everytime the switch is toggled
                                    if (mIsDimensionServiceEnabled)
                                    {
                                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                            sendIntentApi(Constants.INTENT_ACTION_GET_DIMENSION_PARAMETER);
                                        }
                                    }
                                }
                                else
                                {
                                    Toast.makeText(this, dimResultMessage, Toast.LENGTH_SHORT).show();
                                    if (mIsDimensionServiceEnabled)
                                    {
                                        sendIntentApi(Constants.INTENT_ACTION_DISABLE_DIMENSION, Constants.MODULE, Constants.PARCEL_MODULE);
                                    }
                                }
                            }
                            catch (Exception e)
                            {
                                Log.d(TAG, "Exception : " + e);
                            }
                            break;
                        case Constants.INTENT_ACTION_DISABLE_DIMENSION:
                            try
                            {
                                if (dimResultCode != Constants.SUCCESS)
                                {
                                    Toast.makeText(this, dimResultMessage, Toast.LENGTH_SHORT).show();
                                }
                            }
                            catch (Exception e)
                            {
                                Log.d(TAG, "Exception : " + e);
                            }
                            break;
                    }
                }
            }
        }
        catch (Exception e)
        {
            Log.d(TAG, "Exception : " + e);
        }
    }

    public void updateUnitSwitch(String[] supportedUnits)
    {
        if (supportedUnits.length <= 1)
        {
            mTextViewInch.setVisibility(View.GONE);
            mTextViewCm.setVisibility(View.GONE);
        }
        else
        {
            mTextViewInch.setVisibility(View.VISIBLE);
            mTextViewCm.setVisibility(View.VISIBLE);
        }
    }

    public void enableStartDimensioningButton()
    {
        mStartDimensioningButton.setEnabled(true);
        mStartDimensioningButton.setClickable(true);
        mStartDimensioningButton.setBackgroundColor(Color.parseColor("#2185D5"));
        mReportImageCheckBox.setClickable(true);
        mTextViewCm.setClickable(true);
        mTextViewInch.setClickable(true);
    }

    @SuppressLint("UseCompatLoadingForDrawables")
    public void showDimensioningParameterStatus(final BigDecimal length, final BigDecimal width,
                                                final BigDecimal height, String mLengthStatus,
                                                String mWidthStatus, String mHeightStatus, String unit)
    {
        String uiUnit = " " + (unit.equalsIgnoreCase(Constants.INCH) ? IN : unit.toLowerCase());

        String dimensionLength = length.toString() + uiUnit;
        Log.d(TAG, "showDimensioning dimensionLength: "+dimensionLength);
        mTxtLength.setText(dimensionLength);
        String dimensionWidth = width.toString() + uiUnit;
        Log.d(TAG, "showDimensioning dimensionWidth: "+dimensionWidth);
        mTxtWidth.setText(dimensionWidth);
        String dimensionHeight = height.toString() + uiUnit;
        Log.d(TAG, "showDimensioning dimensionHeight: "+dimensionHeight);
        mTxtHeight.setText(dimensionHeight);

        mPersistLength = length;
        mPersistWidth = width;
        mPersistHeight = height;
        mPersistLengthStatus = mLengthStatus;
        mPersistWidthStatus = mWidthStatus;
        mPersistHeightStatus = mHeightStatus;
        mPersistUnit = unit;
        mPersistValue = true;

//        sendDimensionResult(mPersistLength,mPersistWidth,mPersistHeight);

        Log.d("TAG", "mPersistLength: "+mPersistLength);
        Log.d("TAG", "mPersistWidth: "+mPersistWidth);
        Log.d("TAG", "mPersistHeight: "+mPersistHeight);

//        sendResultToFlutter();

        if (unit.equalsIgnoreCase(Constants.CM))
        {
            mTextViewInch.setBackground(mContext.getResources().getDrawable(R.drawable.unselected_inch_bg, null));
            mTextViewCm.setBackground(mContext.getResources().getDrawable(R.drawable.selected_cm_bg, null));
        }
        else if (unit.equalsIgnoreCase(Constants.INCH))
        {
            mTextViewInch.setBackground(mContext.getResources().getDrawable(R.drawable.selected_inch_bg, null));
            mTextViewCm.setBackground(mContext.getResources().getDrawable(R.drawable.unselected_cm_bg, null));
        }

        if (mWidthStatus.equalsIgnoreCase(Constants.NO_DIM) || mHeightStatus.equalsIgnoreCase(Constants.NO_DIM) ||
                mLengthStatus.equalsIgnoreCase(Constants.NO_DIM))
        {
            Log.d(TAG, "Dimensioning: "+Constants.NO_DIM);
            mTxtLength.setText(Constants.NO_DIM);
            mLayoutLength.setBackground(mContext.getResources().getDrawable(R.drawable.red_background, null));
            mTextViewLengthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_error, 0);
            mTxtWidth.setText(Constants.NO_DIM);
            mLayoutWidth.setBackground(mContext.getResources().getDrawable(R.drawable.red_background, null));
            mTextViewWidthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_error, 0);
            mTxtHeight.setText(Constants.NO_DIM);
            mLayoutHeight.setBackground(mContext.getResources().getDrawable(R.drawable.red_background, null));
            mTextViewHeightIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_error, 0);
        }
        else
        {
            if (mLengthStatus.equalsIgnoreCase(Constants.ABOVE_RANGE) || mLengthStatus.equalsIgnoreCase(Constants.BELOW_RANGE))
            {
                mLayoutLength.setBackground(mContext.getResources().getDrawable(R.drawable.orange_background, null));
                mTextViewLengthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_warning_out_of_range, 0);
            }
            else if (mLengthStatus.equalsIgnoreCase(Constants.IN_RANGE))
            {
                mLayoutLength.setBackground(mContext.getResources().getDrawable(R.drawable.green_background, null));
                mTextViewLengthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_check, 0);
            }
            else if (mLengthStatus.equalsIgnoreCase(READY_STATUS))
            {
                mLayoutLength.setBackground(mContext.getResources().getDrawable(R.drawable.box, null));
                mTextViewLengthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, 0, 0);
            }

            if (mWidthStatus.equalsIgnoreCase(Constants.ABOVE_RANGE) || mWidthStatus.equalsIgnoreCase(Constants.BELOW_RANGE))
            {
                mLayoutWidth.setBackground(mContext.getResources().getDrawable(R.drawable.orange_background, null));
                mTextViewWidthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_warning_out_of_range, 0);
            }
            else if (mWidthStatus.equalsIgnoreCase(Constants.IN_RANGE))
            {
                mLayoutWidth.setBackground(mContext.getResources().getDrawable(R.drawable.green_background, null));
                mTextViewWidthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_check, 0);
            }
            else if (mWidthStatus.equalsIgnoreCase(READY_STATUS))
            {
                mLayoutWidth.setBackground(mContext.getResources().getDrawable(R.drawable.box, null));
                mTextViewWidthIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, 0, 0);
            }

            if (mHeightStatus.equalsIgnoreCase(Constants.ABOVE_RANGE) || mHeightStatus.equalsIgnoreCase(Constants.BELOW_RANGE))
            {
                mLayoutHeight.setBackground(mContext.getResources().getDrawable(R.drawable.orange_background, null));
                mTextViewHeightIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_warning_out_of_range, 0);
            }
            else if (mHeightStatus.equalsIgnoreCase(Constants.IN_RANGE))
            {
                mLayoutHeight.setBackground(mContext.getResources().getDrawable(R.drawable.green_background, null));
                mTextViewHeightIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, R.drawable.ic_check, 0);
            }
            else if (mHeightStatus.equalsIgnoreCase(READY_STATUS))
            {
                mLayoutHeight.setBackground(mContext.getResources().getDrawable(R.drawable.box, null));
                mTextViewHeightIcon.setCompoundDrawablesWithIntrinsicBounds(0, 0, 0, 0);
            }
        }
    }

    private void sendDimensionResult(BigDecimal mPersistLength, BigDecimal mPersistWidth, BigDecimal mPersistHeight) {
        if (methodChannel != null) {
            HashMap<String, Object> resultData = new HashMap<>();
            resultData.put("length", mPersistLength != null ? mPersistLength.toString() : "0");
            resultData.put("width", mPersistWidth != null ? mPersistWidth.toString() : "0");
            resultData.put("height", mPersistHeight != null ? mPersistHeight.toString() : "0");

            methodChannel.invokeMethod("onDimensionResult", resultData);
            Log.d("DimensionResultActivity", "Sending Dimension Data to Flutter: " + resultData);
        }
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    private String saveImage(Bitmap bitmapImage, Instant mTimeStamp)
    {
        File imageDir = new File(getApplicationContext().getExternalFilesDir("Image").getAbsolutePath());
        if (!imageDir.exists())
        {
            imageDir.mkdirs();
        }

        DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss")
                .withZone(ZoneId.systemDefault());
        File filePath = new File(imageDir, "Image_" + DATE_TIME_FORMATTER.format(mTimeStamp) + ".PNG");
        FileOutputStream fos = null;
        try
        {
            fos = new FileOutputStream(filePath);
            bitmapImage.compress(Bitmap.CompressFormat.PNG, 100, fos);
            Log.d(TAG, "saveImage() : " + filePath);
            MediaStore.Images.Media.insertImage(getContentResolver(), String.valueOf(filePath),
                    "Image_" + DATE_TIME_FORMATTER.format(mTimeStamp) + ".PNG", null);
        }
        catch (Exception e)
        {
            Log.e(TAG, "saveImage", e);
        }
        finally
        {
            try
            {
                if (fos != null)
                {
                    fos.close();
                }
            }
            catch (IOException e)
            {
                Log.e(TAG, "saveImage", e);
            }
        }
        return imageDir.getAbsolutePath();
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    public void sendIntentApi(String action)
    {
        sendIntentApi(action, null);
    }

    public void disableStartDimensioningButton()
    {
        mStartDimensioningButton.setEnabled(false);
        mStartDimensioningButton.setClickable(false);
        mStartDimensioningButton.setBackgroundColor(Color.parseColor("#808080"));
        mReportImageCheckBox.setClickable(false);
        mTextViewCm.setClickable(false);
        mTextViewInch.setClickable(false);
    }

    public void initialization()
    {

        mContext = getApplicationContext();
        mTxtLength = findViewById(R.id.textViewLength);
        mTxtWidth = findViewById(R.id.textViewWidth);
        mTxtHeight = findViewById(R.id.textViewHeight);
        mTextViewInch = findViewById(R.id.in);
        mTextViewCm = findViewById(R.id.cm);
        mTextViewLengthIcon = findViewById(R.id.lengthTextViewIcon);
        mTextViewWidthIcon = findViewById(R.id.widthTextViewIcon);
        mTextViewHeightIcon = findViewById(R.id.heightTextViewIcon);
        mStartDimensioningButton = findViewById(R.id.button);
        mLayoutLength = findViewById(R.id.frameLayoutLength);
        mLayoutWidth = findViewById(R.id.frameLayoutWidth);
        mLayoutHeight = findViewById(R.id.frameLayoutHeight);
        mReportImageCheckBox = findViewById(R.id.checkBoxReportImage);

        IntentFilter filter = new IntentFilter();
        filter.addCategory(Intent.CATEGORY_DEFAULT);
        filter.addAction(DATA_WEDGE_INTENT_ACTION_SCANNING_RESULT);
    }

    @Override
    public boolean onNavigationItemSelected(@NonNull MenuItem menuItem) {
        return false;
    }

    @Override
    public void onPointerCaptureChanged(boolean hasCapture) {
        super.onPointerCaptureChanged(hasCapture);
    }


    @RequiresApi(api = Build.VERSION_CODES.O)
    @Override
    protected void onStart() {
        Log.d(TAG, "onStart()");
        mEnableRetryCount = 0;
        if (BuildConfig.REQUIRE_TOKEN && (token == null || token.isEmpty() || mTokenExpiration.isBefore(Instant.now())))
            generateToken();
        enableDimensioning();
        if (mPersistImage)
        {
            mReportImageCheckBox.setChecked(mPersistImage);
            mPersistImage = false;
        }
        if (mPersistBoxId != null)
        {
//            mParcelID.setText(mPersistBoxId);
            mPersistBoxId = null;
        }
        super.onStart();
    }

    private void enableDimensioning()
    {
        Log.d("TAG", "enableDimensioning: "+isDimensioningServiceAvailable());
        if (isDimensioningServiceAvailable())
        {
            sendIntentApi(Constants.INTENT_ACTION_ENABLE_DIMENSION, Constants.MODULE, Constants.PARCEL_MODULE);
        }
        else
        {
            Log.e(TAG, "Dimensioning service not available");

            runOnUiThread(new Runnable()
            {
                public void run()
                {
                    Toast.makeText(mContext, getResources().getString(R.string.dimensioning_service_availability_check), Toast.LENGTH_SHORT).show();
                }
            });
        }
    }

    private boolean isDimensioningServiceAvailable()
    {
        PackageManager pm = getPackageManager();
        @SuppressLint("QueryPermissionsNeeded") List<ApplicationInfo> packages = pm.getInstalledApplications(PackageManager.GET_META_DATA);
        for (ApplicationInfo applicationInfo : packages)
        {
            try
            {
                if (applicationInfo.packageName.equals(Constants.ZEBRA_DIMENSIONING_PACKAGE))
                {
                    Log.d(TAG, "checkInstalledApplications : packageName : " + applicationInfo.packageName);
                    return true;
                }
            }
            catch (Exception e)
            {
                Log.d(TAG, "checkInstalledApplications() exception : " + e);
            }
        }
        return false;
    }

    private final BroadcastReceiver datawedgeBroadcastReceiver = new BroadcastReceiver()
    {
        @Override
        public void onReceive(Context context, Intent intent)
        {
            String action = intent.getAction();
            intent.getExtras();

            if (action.equals(DATA_WEDGE_INTENT_ACTION_SCANNING_RESULT))
            {
                try
                {
                    displayScanResult(intent);
                }
                catch (Exception e)
                {
                    Log.d(TAG, "Exception : " + e);
                }
            }
        }
    };

    private void displayScanResult(Intent initiatingIntent)
    {
        String decodedData = initiatingIntent.getStringExtra(DATA_WEDGE_INTENT_DATA_KEY);
//        mParcelID.getText().clear();
//        mParcelID.setText(decodedData);
    }

    @RequiresApi(api = Build.VERSION_CODES.O)
    public void generateToken()
    {
        Log.d(TAG, "generateToken()");
        Uri ZDM_AUTHORITY_URI = Uri.parse("content://com.zebra.devicemanager.zdmcontentprovider");
        Uri ACQUIRE_TOKEN_URI = Uri.withAppendedPath(ZDM_AUTHORITY_URI, "AcquireToken");

        try
        {
            Cursor cursor = this.getContentResolver().query(ACQUIRE_TOKEN_URI, (String[]) null,
                    "delegation_scope=?", new String[]{Constants.SERVICE_IDENTIFIER}, (String) null);
            if (cursor != null && cursor.getCount() > 0)
            {
                cursor.moveToFirst();
                int columnIndex = cursor.getColumnIndex("query_result");
                if (columnIndex >= 0)
                {
                    token = cursor.getString(columnIndex);
                }
                cursor.close();
            }
        }
        catch (Exception var3)
        {
            if (var3 instanceof SecurityException)
            {
                Log.e(TAG, "Invalid Token/Caller");
            }
            else
            {
                Log.e(TAG, "Unknown Caller to acquire token");
            }
        }

        if (token != null && !token.isEmpty())
        {
            mTokenExpiration = Instant.now().plus(TOKEN_EXPIRATION_HOURS, ChronoUnit.HOURS);
        }
        else
        {
            Log.d(TAG, "Token is empty or null");
            runOnUiThread(new Runnable()
            {
                public void run()
                {
                    Toast.makeText(mContext, getResources().getString(R.string.permission_not_granted), Toast.LENGTH_SHORT).show();
                }
            });
        }
    }

    @Override
    protected void onRestart()
    {
        Log.d(TAG, "onRestart()");
        mPersistValue = false;
        mReportImageCheckBox.setChecked(false);
//        mParcelID.setText("");
        super.onRestart();
    }


    @Override
    protected void onDestroy()
    {
//        unregisterReceiver(datawedgeBroadcastReceiver);
        super.onDestroy();
    }

    @Override
    protected void onStop()
    {
        Log.d(TAG, "onStop()");
        if (!isChangingConfigurations())
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                sendIntentApi(Constants.INTENT_ACTION_DISABLE_DIMENSION);
            }
        super.onStop();
    }

    private void sendResultToFlutter() {
        Log.d("TAG", "sendResultToFlutter: "+mPersistLength.toString());
        Intent resultIntent = new Intent();
        resultIntent.putExtra("length", mPersistLength.toString());
        resultIntent.putExtra("width", mPersistWidth.toString());
        resultIntent.putExtra("height", mPersistHeight.toString());

        setResult(Activity.RESULT_OK, resultIntent);
        finish();
    }

}
/*

public class DimensionResultActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_dimension_result);

    }
}*/
