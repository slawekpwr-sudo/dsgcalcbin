.class public Lio/rong/imkit/RongConfigurationManager;
.super Ljava/lang/Object;
.source "RongConfigurationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/RongConfigurationManager$SystemConfigurationChangedReceiver;,
        Lio/rong/imkit/RongConfigurationManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static FILE_MAX_SIZE:Ljava/lang/String; = "FileMaxSize"

.field private static RONG_CONFIG:Ljava/lang/String; = "RongKitConfiguration"

.field private static isInit:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/RongConfigurationManager$1;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lio/rong/imkit/RongConfigurationManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/RongConfigurationManager;
    .locals 1

    .line 52
    sget-object v0, Lio/rong/imkit/RongConfigurationManager$SingletonHolder;->sInstance:Lio/rong/imkit/RongConfigurationManager;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    .line 56
    sget-boolean v0, Lio/rong/imkit/RongConfigurationManager;->isInit:Z

    if-nez v0, :cond_0

    .line 57
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.LOCALE_CHANGED"

    .line 58
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 59
    new-instance v1, Lio/rong/imkit/RongConfigurationManager$SystemConfigurationChangedReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lio/rong/imkit/RongConfigurationManager$SystemConfigurationChangedReceiver;-><init>(Lio/rong/imkit/RongConfigurationManager$1;)V

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 62
    invoke-static {}, Lio/rong/imkit/RongConfigurationManager;->getInstance()Lio/rong/imkit/RongConfigurationManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/imkit/RongConfigurationManager;->getAppLocale(Landroid/content/Context;)Lio/rong/imkit/utilities/LangUtils$RCLocale;

    move-result-object v0

    .line 63
    invoke-static {}, Lio/rong/imkit/RongConfigurationManager;->getInstance()Lio/rong/imkit/RongConfigurationManager;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Lio/rong/imkit/RongConfigurationManager;->switchLocale(Lio/rong/imkit/utilities/LangUtils$RCLocale;Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 64
    sput-boolean p0, Lio/rong/imkit/RongConfigurationManager;->isInit:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public getAppLocale(Landroid/content/Context;)Lio/rong/imkit/utilities/LangUtils$RCLocale;
    .locals 0

    .line 120
    invoke-static {p1}, Lio/rong/imkit/utilities/LangUtils;->getAppLocale(Landroid/content/Context;)Lio/rong/imkit/utilities/LangUtils$RCLocale;

    move-result-object p1

    return-object p1
.end method

.method public getConfigurationContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 112
    invoke-static {p1}, Lio/rong/imkit/utilities/LangUtils;->getConfigurationContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    return-object p1
.end method

.method public getFileMaxSize(Landroid/content/Context;)I
    .locals 2

    .line 88
    sget-object v0, Lio/rong/imkit/RongConfigurationManager;->RONG_CONFIG:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 89
    sget-object v0, Lio/rong/imkit/RongConfigurationManager;->FILE_MAX_SIZE:Ljava/lang/String;

    const/16 v1, 0x64

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getSystemLocale()Ljava/util/Locale;
    .locals 1

    .line 128
    invoke-static {}, Lio/rong/imkit/utilities/LangUtils;->getSystemLocale()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public setFileMaxSize(Landroid/content/Context;I)V
    .locals 2

    .line 75
    sget-object v0, Lio/rong/imkit/RongConfigurationManager;->RONG_CONFIG:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 76
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 77
    sget-object v0, Lio/rong/imkit/RongConfigurationManager;->FILE_MAX_SIZE:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public switchLocale(Lio/rong/imkit/utilities/LangUtils$RCLocale;Landroid/content/Context;)V
    .locals 4

    .line 97
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 99
    invoke-virtual {p1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->toLocale()Ljava/util/Locale;

    move-result-object v2

    iput-object v2, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 100
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-ge v2, v3, :cond_0

    .line 101
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 103
    :cond_0
    invoke-static {p2, p1}, Lio/rong/imkit/utilities/LangUtils;->saveLocale(Landroid/content/Context;Lio/rong/imkit/utilities/LangUtils$RCLocale;)V

    return-void
.end method
