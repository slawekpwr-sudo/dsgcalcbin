.class public Lcom/yanhua/femv2/helper/PushHelper;
.super Ljava/lang/Object;
.source "PushHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PushHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 4

    const-string v0, "5d0202a7570df3136000047d"

    const-string v1, "Umeng"

    const/4 v2, 0x1

    const-string v3, "4f09f551435328ea260cf7b74a0188fa"

    .line 47
    invoke-static {p0, v0, v1, v2, v3}, Lcom/umeng/commonsdk/UMConfigure;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 51
    invoke-static {p0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    const-string v1, "com.yanhua.femv2"

    .line 54
    invoke-virtual {v0, v1}, Lcom/umeng/message/PushAgent;->setResourcePackageName(Ljava/lang/String;)V

    .line 57
    invoke-static {p0}, Lcom/yanhua/femv2/helper/PushHelper;->pushSetting(Landroid/content/Context;)V

    .line 60
    new-instance p0, Lcom/yanhua/femv2/helper/PushHelper$1;

    invoke-direct {p0}, Lcom/yanhua/femv2/helper/PushHelper$1;-><init>()V

    invoke-virtual {v0, p0}, Lcom/umeng/message/PushAgent;->register(Lcom/umeng/message/api/UPushRegisterCallback;)V

    return-void
.end method

.method public static preInit(Landroid/content/Context;)V
    .locals 2

    const-string v0, "5d0202a7570df3136000047d"

    const-string v1, "4f09f551435328ea260cf7b74a0188fa"

    .line 33
    invoke-static {p0, v0, v1}, Lcom/umeng/message/PushAgent;->setup(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Umeng"

    .line 34
    invoke-static {p0, v0, v1}, Lcom/umeng/commonsdk/UMConfigure;->preInit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static pushSetting(Landroid/content/Context;)V
    .locals 1

    .line 104
    invoke-static {p0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p0

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0}, Lcom/umeng/message/PushAgent;->setDisplayNotificationNumber(I)V

    .line 110
    new-instance v0, Lcom/yanhua/femv2/helper/PushHelper$2;

    invoke-direct {v0}, Lcom/yanhua/femv2/helper/PushHelper$2;-><init>()V

    .line 144
    invoke-virtual {p0, v0}, Lcom/umeng/message/PushAgent;->setMessageHandler(Lcom/umeng/message/api/UPushMessageHandler;)V

    .line 147
    new-instance v0, Lcom/yanhua/femv2/helper/PushHelper$3;

    invoke-direct {v0}, Lcom/yanhua/femv2/helper/PushHelper$3;-><init>()V

    .line 163
    invoke-virtual {p0, v0}, Lcom/umeng/message/PushAgent;->setNotificationClickHandler(Lcom/umeng/message/api/UPushMessageHandler;)V

    return-void
.end method
