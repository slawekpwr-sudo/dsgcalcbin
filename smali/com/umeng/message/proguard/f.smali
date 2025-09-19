.class public Lcom/umeng/message/proguard/f;
.super Ljava/lang/Object;
.source "UPushReceiverHelper.java"


# static fields
.field private static final a:Ljava/lang/String; = "Receiver"

.field private static final b:Lcom/umeng/message/common/UPushReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 85
    new-instance v0, Lcom/umeng/message/common/UPushReceiver;

    invoke-direct {v0}, Lcom/umeng/message/common/UPushReceiver;-><init>()V

    sput-object v0, Lcom/umeng/message/proguard/f;->b:Lcom/umeng/message/common/UPushReceiver;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .locals 3

    .line 17
    invoke-static {}, Lcom/umeng/message/common/UPushReceiver;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 21
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 25
    :cond_1
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    .line 26
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    .line 27
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "package"

    .line 28
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 29
    sget-object v2, Lcom/umeng/message/proguard/f;->b:Lcom/umeng/message/common/UPushReceiver;

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a(Landroid/content/Intent;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 37
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    new-instance v0, Lcom/umeng/message/proguard/f$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/f$1;-><init>(Landroid/content/Intent;)V

    invoke-static {v0}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/String;I)V
    .locals 2

    .line 74
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "pkg"

    .line 75
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "action_type"

    .line 76
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 77
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p0

    const/16 p1, 0x4006

    .line 79
    invoke-static {}, Lcom/umeng/message/proguard/q;->a()Lcom/umeng/commonsdk/framework/UMLogDataProtocol;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-static {p0, p1, v1, v0}, Lcom/umeng/commonsdk/framework/UMWorkDispatch;->sendEvent(Landroid/content/Context;ILcom/umeng/commonsdk/framework/UMLogDataProtocol;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 81
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic b(Landroid/content/Intent;)V
    .locals 0

    .line 14
    invoke-static {p0}, Lcom/umeng/message/proguard/f;->c(Landroid/content/Intent;)V

    return-void
.end method

.method private static c(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "android.intent.extra.REPLACING"

    const/4 v1, 0x0

    .line 53
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 54
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    .line 59
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v0, :cond_1

    const/16 v0, 0x50

    .line 61
    invoke-static {p0, v0}, Lcom/umeng/message/proguard/f;->a(Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    .line 62
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    const/16 v0, 0x51

    .line 65
    invoke-static {p0, v0}, Lcom/umeng/message/proguard/f;->a(Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x52

    .line 67
    invoke-static {p0, v0}, Lcom/umeng/message/proguard/f;->a(Ljava/lang/String;I)V

    :cond_3
    :goto_0
    return-void
.end method
