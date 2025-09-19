.class Lio/rong/imkit/RongConfigurationManager$SystemConfigurationChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RongConfigurationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongConfigurationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SystemConfigurationChangedReceiver"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/RongConfigurationManager$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/rong/imkit/RongConfigurationManager$SystemConfigurationChangedReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 40
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 41
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p2}, Lio/rong/imkit/utilities/LangUtils;->setSystemLocale(Ljava/util/Locale;)V

    .line 42
    invoke-static {p1}, Lio/rong/imkit/utilities/LangUtils;->getAppLocale(Landroid/content/Context;)Lio/rong/imkit/utilities/LangUtils$RCLocale;

    move-result-object p2

    .line 43
    invoke-static {}, Lio/rong/imkit/utilities/LangUtils;->getSystemLocale()Ljava/util/Locale;

    move-result-object v0

    .line 44
    invoke-virtual {p2}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->toLocale()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 45
    invoke-static {}, Lio/rong/imkit/RongConfigurationManager;->getInstance()Lio/rong/imkit/RongConfigurationManager;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lio/rong/imkit/RongConfigurationManager;->switchLocale(Lio/rong/imkit/utilities/LangUtils$RCLocale;Landroid/content/Context;)V

    :cond_0
    return-void
.end method
