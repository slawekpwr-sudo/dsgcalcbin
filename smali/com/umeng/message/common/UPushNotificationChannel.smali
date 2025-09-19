.class public Lcom/umeng/message/common/UPushNotificationChannel;
.super Ljava/lang/Object;
.source "UPushNotificationChannel.java"


# static fields
.field public static final DEFAULT_NOTIFICATION_CHANNEL_NAME:Ljava/lang/String; = "Default"

.field public static final DEFAULT_NOTIFICATION_SILENCE_CHANNEL_NAME:Ljava/lang/String; = "Silence"

.field public static final PRIMARY_CHANNEL:Ljava/lang/String; = "upush_default"

.field public static final PRIMARY_SILENCE_CHANNEL:Ljava/lang/String; = "upush_silence"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultMode(Landroid/content/Context;)Landroid/app/NotificationChannel;
    .locals 4

    const-string/jumbo v0, "upush_default"

    .line 18
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    :try_start_0
    const-string v1, "notification"

    .line 20
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 21
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    .line 25
    :cond_0
    new-instance v2, Landroid/app/NotificationChannel;

    .line 27
    invoke-static {p0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/umeng/message/PushAgent;->getNotificationChannelName()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x3

    invoke-direct {v2, v0, p0, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 30
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSilenceMode(Landroid/content/Context;)Landroid/app/NotificationChannel;
    .locals 4

    const-string/jumbo v0, "upush_silence"

    .line 39
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    :try_start_0
    const-string v1, "notification"

    .line 41
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 42
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    .line 46
    :cond_0
    new-instance v2, Landroid/app/NotificationChannel;

    .line 48
    invoke-static {p0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/umeng/message/PushAgent;->getNotificationSilenceChannelName()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x1

    invoke-direct {v2, v0, p0, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 50
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
