.class public Lcom/yanhua/femv2/common/NetworkStatusListener;
.super Landroid/content/BroadcastReceiver;
.source "NetworkStatusListener.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mBssId:Ljava/lang/String;

.field private static mMac:Ljava/lang/String;

.field private static mName:Ljava/lang/String;


# instance fields
.field private listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/common/INetStateInterface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/common/NetworkStatusListener;->TAG:Ljava/lang/String;

    const-string v0, ""

    .line 29
    sput-object v0, Lcom/yanhua/femv2/common/NetworkStatusListener;->mName:Ljava/lang/String;

    .line 30
    sput-object v0, Lcom/yanhua/femv2/common/NetworkStatusListener;->mMac:Ljava/lang/String;

    .line 31
    sput-object v0, Lcom/yanhua/femv2/common/NetworkStatusListener;->mBssId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 28
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addListener(Lcom/yanhua/femv2/common/INetStateInterface;)V
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 37
    const-class v0, Lcom/yanhua/femv2/common/NetworkStatusListener;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u70ed\u70b9\u89c2\u67e5:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 40
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "networkInfo"

    .line 41
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/NetworkInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_0

    .line 43
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 45
    :cond_0
    :try_start_2
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    .line 46
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 47
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 48
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiMacAddr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiBSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 50
    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mName:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mMac:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mBssId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 51
    :cond_1
    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mName:Ljava/lang/String;

    invoke-static {v3}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mMac:Ljava/lang/String;

    .line 52
    invoke-static {v3}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/yanhua/femv2/common/NetworkStatusListener;->mBssId:Ljava/lang/String;

    invoke-static {v3}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    .line 53
    :cond_2
    sput-object p2, Lcom/yanhua/femv2/common/NetworkStatusListener;->mName:Ljava/lang/String;

    .line 54
    sput-object v1, Lcom/yanhua/femv2/common/NetworkStatusListener;->mMac:Ljava/lang/String;

    .line 55
    sput-object v2, Lcom/yanhua/femv2/common/NetworkStatusListener;->mBssId:Ljava/lang/String;

    .line 65
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/common/INetStateInterface;

    .line 66
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiMacAddr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 68
    invoke-static {p1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiBSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 66
    invoke-interface {v1, v2, v3, v4}, Lcom/yanhua/femv2/common/INetStateInterface;->netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 76
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/common/INetStateInterface;

    .line 77
    invoke-interface {p2}, Lcom/yanhua/femv2/common/INetStateInterface;->netDisconnected()V

    goto :goto_1

    .line 80
    :cond_5
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getType()I

    move-result p1

    if-nez p1, :cond_a

    sget-object p1, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    .line 81
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v1

    if-ne p1, v1, :cond_a

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/common/INetStateInterface;

    .line 84
    invoke-interface {p2}, Lcom/yanhua/femv2/common/INetStateInterface;->netConnected()V

    goto :goto_2

    :cond_6
    const-string p1, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    .line 87
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "wifi_state"

    const/4 v1, 0x0

    .line 90
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 91
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u70ed\u70b9\u5f00\u5173\u72b6\u6001\uff1astate= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 p2, 0xd

    if-ne p1, p2, :cond_7

    .line 93
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "\u70ed\u70b9\u5df2\u5f00\u542f"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    const/16 p2, 0xb

    if-ne p1, p2, :cond_8

    .line 96
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "\u70ed\u70b9\u5df2\u5173\u95ed"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    const/16 p2, 0xa

    if-ne p1, p2, :cond_9

    .line 99
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "\u70ed\u70b9\u6b63\u5728\u5173\u95ed"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    const/16 p2, 0xc

    if-ne p1, p2, :cond_a

    .line 102
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "\u70ed\u70b9\u6b63\u5728\u5f00\u542f"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    .line 106
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 108
    :cond_a
    :goto_3
    monitor-exit v0

    return-void

    :goto_4
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public regBroadcastReceiver(Landroid/content/Context;)V
    .locals 2

    .line 112
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 113
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.STATE_CHANGE"

    .line 114
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 115
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public removeAllListeners()V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public removeListener(Lcom/yanhua/femv2/common/INetStateInterface;)V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/common/NetworkStatusListener;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregBroadcastReceiver(Landroid/content/Context;)V
    .locals 0

    .line 119
    invoke-virtual {p1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 120
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/NetworkStatusListener;->removeAllListeners()V

    return-void
.end method
