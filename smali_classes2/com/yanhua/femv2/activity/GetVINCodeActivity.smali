.class public Lcom/yanhua/femv2/activity/GetVINCodeActivity;
.super Landroid/app/Activity;
.source "GetVINCodeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final RESET_AVATAR_REQ_CODE:I = 0x64


# instance fields
.field private actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

.field private bitmapforquery:Landroid/graphics/Bitmap;

.field edt_aivnum_1:Landroid/widget/EditText;

.field image_picture:Landroid/widget/ImageView;

.field mContext:Landroid/content/Context;

.field private picPath:Ljava/lang/String;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field txt_getpicture:Landroid/widget/TextView;

.field txt_queryvin:Landroid/widget/TextView;

.field private vincode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 64
    iput-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->vincode:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->queryvininfor()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)Lcom/yanhua/femv2/ui/ActionSheet;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)Ljava/lang/String;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->picPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/GetVINCodeActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->picPath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getvincodenew()V

    return-void
.end method

.method public static getParam(ILjava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 226
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "dataType"

    .line 228
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "dataValue"

    .line 229
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 231
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private getvincodenew()V
    .locals 10

    const-string v0, "http://vin.market.alicloudapi.com"

    const-string v1, "/api/predict/ocr_vin"

    .line 241
    iget-object v2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->picPath:Ljava/lang/String;

    .line 243
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "side"

    const-string v5, "face"

    .line 245
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 247
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    .line 249
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "POST"

    .line 252
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 254
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "APPCODE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "ba29a2254e2b420f92d06e8043280731"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Authorization"

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 259
    :try_start_1
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    long-to-int v2, v8

    new-array v2, v2, [B

    .line 261
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 262
    invoke-virtual {v8, v2}, Ljava/io/FileInputStream;->read([B)I

    .line 263
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    .line 264
    new-instance v7, Ljava/lang/String;

    invoke-static {v2}, Lorg/apache/commons/codec/binary/Base64;->encodeBase64([B)[B

    move-result-object v2

    invoke-direct {v7, v2}, Ljava/lang/String;-><init>([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 269
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_2
    const-string v8, "image"

    .line 271
    invoke-virtual {v2, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v3

    .line 275
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    .line 277
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v2, v4

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    .line 279
    :try_start_3
    invoke-static/range {v0 .. v5}, Lcom/yanhua/femv2/net/http/HttpUtils;->doPost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object v0

    .line 280
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    return-void

    .line 285
    :cond_0
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object v0

    invoke-static {v0}, Lcz/msebera/android/httpclient/util/EntityUtils;->toString(Lcz/msebera/android/httpclient/HttpEntity;)Ljava/lang/String;

    move-result-object v0

    .line 286
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "vin"

    .line 287
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 289
    new-instance v1, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$6;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 296
    iput-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->vincode:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 299
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_2
    return-void

    :catch_3
    move-exception v0

    .line 266
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method private queryvininfor()V
    .locals 5

    :try_start_0
    const-string v0, "http://www.iccdp.com:20080"

    const-string v1, "/technician/ajax/modelarchive/find.get"

    .line 316
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "lang"

    .line 317
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "userId"

    const-string v4, ""

    .line 318
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "vinCode"

    .line 319
    iget-object v4, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->vincode:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "GET"

    .line 321
    invoke-static {v0, v1, v4, v3, v2}, Lcom/yanhua/femv2/net/http/HttpUtils;->doGet(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object v0

    .line 324
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    return-void

    .line 329
    :cond_0
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object v0

    invoke-static {v0}, Lcz/msebera/android/httpclient/util/EntityUtils;->toString(Lcz/msebera/android/httpclient/HttpEntity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 331
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->dismissProcessState()V

    .line 332
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "content"

    .line 333
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 334
    new-instance v1, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 344
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->dismissProcessState()V

    .line 345
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method private setOnClickListener()V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->txt_getpicture:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->txt_queryvin:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->image_picture:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showSheet()V
    .locals 3

    .line 132
    new-instance v0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000a4

    .line 133
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setCancel(Ljava/lang/String;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#ff69b4"

    .line 134
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setTitleTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#aaaaaa"

    .line 135
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setCancelTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const-string v1, "#1e90ff"

    .line 136
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->setSheetTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const v1, 0x7f10009f

    .line 137
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/GetVINCodeActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$4;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    const v1, 0x7f10004c

    .line 155
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$3;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/GetVINCodeActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$2;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V

    .line 167
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->addCancelListener(Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->create()Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->actionSheet:Lcom/yanhua/femv2/ui/ActionSheet;

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 221
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dismissProcessState()V
    .locals 1

    .line 358
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const-string v0, "avatar_path"

    const/4 v1, -0x1

    const/16 v2, 0x64

    if-ne v2, p1, :cond_2

    if-ne v1, p2, :cond_1

    if-eqz p3, :cond_1

    .line 179
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 180
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 182
    iput-object p2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->bitmapforquery:Landroid/graphics/Bitmap;

    .line 183
    iget-object p2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->image_picture:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->bitmapforquery:Landroid/graphics/Bitmap;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 185
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 186
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->bitmapforquery:Landroid/graphics/Bitmap;

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 187
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 188
    array-length v0, p2

    invoke-static {p2, p3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->bitmapforquery:Landroid/graphics/Bitmap;

    const-string p2, ""

    .line 189
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->showProcessState(Ljava/lang/String;)V

    .line 190
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$5;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    const-string p2, "temp"

    .line 197
    invoke-static {p2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "avatar"

    aput-object v1, v0, p3

    const/4 p3, 0x1

    .line 198
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p3

    const-string p1, "%s.%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 199
    iget-object p3, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->bitmapforquery:Landroid/graphics/Bitmap;

    invoke-static {p3, p2, p1}, Lcom/yanhua/femv2/utils/BitmapUtils;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_1
    return-void

    :cond_2
    const/16 v3, 0x4002

    if-ne p1, v3, :cond_4

    if-ne v1, p2, :cond_4

    if-eqz p3, :cond_3

    .line 206
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ImagePathUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 207
    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->picPath:Ljava/lang/String;

    goto :goto_0

    .line 210
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->picPath:Ljava/lang/String;

    .line 212
    :goto_0
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 213
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/yanhua/femv2/activity/tech/ResetAvatarActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 214
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 215
    invoke-virtual {p0, p2, v2}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_4
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 107
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901c9

    if-eq p1, v0, :cond_4

    const v0, 0x7f0904d3

    if-eq p1, v0, :cond_3

    const v0, 0x7f0904d5

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->edt_aivnum_1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->vincode:Ljava/lang/String;

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->vincode:Ljava/lang/String;

    if-eqz p1, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x11

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, ""

    .line 119
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->showProcessState(Ljava/lang/String;)V

    .line 120
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity$1;-><init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 117
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->mContext:Landroid/content/Context;

    const v0, 0x7f1005b9

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 109
    :cond_3
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->showSheet()V

    goto :goto_1

    .line 112
    :cond_4
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->showSheet()V

    :goto_1
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 82
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 83
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->setResult(I)V

    .line 84
    iput-object p0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->mContext:Landroid/content/Context;

    const p1, 0x7f0c0038

    .line 85
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 86
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1005b1

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 88
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->setOnClickListener()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 93
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 350
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 353
    iget-object v0, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 354
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 355
    iget-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
