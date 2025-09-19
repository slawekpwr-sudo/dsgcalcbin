.class public final Lcom/umeng/message/proguard/v;
.super Ljava/lang/Object;
.source "UmengCardMessageBuilder.java"

# interfaces
.implements Lcom/umeng/message/inapp/IUmengInAppMessageCallback;
.implements Lcom/umeng/message/inapp/UImageLoadTask$ImageLoaderCallback;


# static fields
.field private static final a:Ljava/lang/String;

.field private static final f:I = 0xa


# instance fields
.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Z

.field private e:Lcom/umeng/message/entity/UInAppMessage;

.field private g:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/umeng/message/proguard/v;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/v;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    .line 40
    iput-object p2, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lcom/umeng/message/proguard/v;->g:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lcom/umeng/message/proguard/v;->d:Z

    return-void
.end method

.method private a(Landroid/graphics/Bitmap;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 150
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 151
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 152
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 153
    new-instance v0, Lcom/umeng/message/inapp/UmengCardMessage;

    invoke-direct {v0}, Lcom/umeng/message/inapp/UmengCardMessage;-><init>()V

    .line 154
    iget-object v1, p0, Lcom/umeng/message/proguard/v;->g:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;)V

    .line 155
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "label"

    .line 156
    iget-object v3, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "msg"

    .line 157
    iget-object v3, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    invoke-virtual {v3}, Lcom/umeng/message/entity/UInAppMessage;->getRaw()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "bitmapByte"

    .line 158
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 159
    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/UmengCardMessage;->setArguments(Landroid/os/Bundle;)V

    .line 160
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/umeng/message/inapp/UmengCardMessage;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 161
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v0, v0, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;I)V

    .line 162
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/umeng/message/inapp/InAppMessageManager;->f(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 164
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getAppVersionCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    .line 55
    invoke-static {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->g()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->d(Ljava/lang/String;)V

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    .line 59
    invoke-static {v1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getAppVersionCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->e(Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->f()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 63
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 65
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-exception v0

    .line 67
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    const/4 v0, 0x1

    if-nez v1, :cond_2

    .line 72
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 73
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 74
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->d(Ljava/lang/String;)V

    return v0

    .line 76
    :cond_2
    invoke-direct {p0, v1, p1}, Lcom/umeng/message/proguard/v;->a(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v0

    .line 78
    :cond_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_4

    .line 79
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 80
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->d(Ljava/lang/String;)V

    return v0

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method private a(Lorg/json/JSONArray;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 89
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 90
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 95
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    return v0
.end method

.method private b()V
    .locals 4

    .line 173
    :try_start_0
    new-instance v0, Lcom/umeng/message/inapp/UmengCardMessage;

    invoke-direct {v0}, Lcom/umeng/message/inapp/UmengCardMessage;-><init>()V

    .line 174
    iget-object v1, p0, Lcom/umeng/message/proguard/v;->g:Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;

    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/UmengCardMessage;->a(Lcom/umeng/message/inapp/IUmengInAppMsgCloseCallback;)V

    .line 175
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "label"

    .line 176
    iget-object v3, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "msg"

    .line 177
    iget-object v3, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    invoke-virtual {v3}, Lcom/umeng/message/entity/UInAppMessage;->getRaw()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/UmengCardMessage;->setArguments(Landroid/os/Bundle;)V

    .line 179
    iget-object v1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/inapp/UmengCardMessage;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v1, v1, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;I)V

    .line 181
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->f(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 183
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .locals 4

    .line 249
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 250
    iget-object v1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/umeng/message/inapp/InAppMessageManager;->g(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 251
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v1, 0x6

    .line 252
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v3, 0x1

    if-ne v2, v1, :cond_0

    .line 253
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    return v3
.end method


# virtual methods
.method public a()V
    .locals 5

    .line 101
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 102
    sget-boolean v0, Lcom/umeng/message/PushAgent;->DEBUG:Z

    const-string/jumbo v2, "\u63d2\u5c4f\u6d88\u606f\u7684\u6807\u7b7e\u4e0d\u80fd\u4e3a\u7a7a"

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 106
    :cond_0
    sget-object v0, Lcom/umeng/message/proguard/v;->a:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    return-void

    .line 110
    :cond_1
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/umeng/message/proguard/v;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 111
    sget-boolean v0, Lcom/umeng/message/inapp/InAppMessageManager;->a:Z

    if-eqz v0, :cond_2

    .line 112
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V

    goto :goto_0

    .line 114
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    .line 115
    invoke-virtual {v2, v3}, Lcom/umeng/message/inapp/InAppMessageManager;->b(Ljava/lang/String;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    sget v2, Lcom/umeng/message/inapp/InAppMessageManager;->b:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    .line 116
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    .line 118
    invoke-virtual {p0, v0}, Lcom/umeng/message/proguard/v;->onCardMessage(Lcom/umeng/message/entity/UInAppMessage;)V

    goto :goto_0

    .line 122
    :cond_4
    sget-object v0, Lcom/umeng/message/proguard/v;->a:Ljava/lang/String;

    const-string/jumbo v2, "\u63d2\u5c4f\u6d88\u606f\u7684\u6700\u5927\u6807\u7b7e\u6570\u4e3a 10"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onCardMessage(Lcom/umeng/message/entity/UInAppMessage;)V
    .locals 4

    .line 194
    iget-object v0, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 197
    :try_start_0
    new-instance v1, Lcom/umeng/message/entity/UInAppMessage;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/umeng/message/entity/UInAppMessage;-><init>(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 199
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    if-eqz v1, :cond_1

    .line 204
    iget-object v0, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    iget-object v2, v1, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 205
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    iget-object v1, v1, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/umeng/message/proguard/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 206
    iget-object v1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/io/File;)V

    .line 208
    :cond_1
    iput-object p1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_7

    .line 210
    iput-object v1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    .line 216
    :goto_1
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->show_type:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/umeng/message/proguard/v;->b(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 217
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v2, v2, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    invoke-virtual {p1, v2, v0}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;I)V

    .line 221
    :cond_3
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    invoke-virtual {p1, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->b(Lcom/umeng/message/entity/UInAppMessage;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    .line 222
    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    invoke-virtual {p1, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->c(Lcom/umeng/message/entity/UInAppMessage;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_3

    .line 226
    :cond_4
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v2, 0x5

    if-eq p1, v2, :cond_6

    iget-object p1, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget p1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const/4 v2, 0x6

    if-ne p1, v2, :cond_5

    goto :goto_2

    .line 231
    :cond_5
    new-instance p1, Lcom/umeng/message/inapp/UImageLoadTask;

    iget-object v2, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    invoke-direct {p1, v2, v3}, Lcom/umeng/message/inapp/UImageLoadTask;-><init>(Landroid/content/Context;Lcom/umeng/message/entity/UInAppMessage;)V

    .line 232
    invoke-virtual {p1, p0}, Lcom/umeng/message/inapp/UImageLoadTask;->a(Lcom/umeng/message/inapp/UImageLoadTask$ImageLoaderCallback;)V

    new-array v1, v1, [Ljava/lang/String;

    .line 233
    iget-object v2, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v2, v2, Lcom/umeng/message/entity/UInAppMessage;->image_url:Ljava/lang/String;

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Lcom/umeng/message/inapp/UImageLoadTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_3

    .line 228
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/entity/UInAppMessage;Ljava/lang/String;)V

    .line 229
    invoke-direct {p0}, Lcom/umeng/message/proguard/v;->b()V

    :cond_7
    :goto_3
    return-void
.end method

.method public onLoadImage([Landroid/graphics/Bitmap;)V
    .locals 2

    .line 239
    iget-boolean v0, p0, Lcom/umeng/message/proguard/v;->d:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 240
    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/umeng/message/proguard/v;->a(Landroid/graphics/Bitmap;)V

    .line 242
    :cond_0
    iget-object p1, p0, Lcom/umeng/message/proguard/v;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/message/proguard/v;->e:Lcom/umeng/message/entity/UInAppMessage;

    iget-object v1, p0, Lcom/umeng/message/proguard/v;->c:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/entity/UInAppMessage;Ljava/lang/String;)V

    return-void
.end method

.method public onSplashMessage(Lcom/umeng/message/entity/UInAppMessage;)V
    .locals 0

    return-void
.end method
