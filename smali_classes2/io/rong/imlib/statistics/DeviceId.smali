.class public Lio/rong/imlib/statistics/DeviceId;
.super Ljava/lang/Object;
.source "DeviceId.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/statistics/DeviceId$Type;
    }
.end annotation


# static fields
.field private static final PREFERENCE_KEY_ID_TYPE:Ljava/lang/String; = "ly.count.android.api.DeviceId.type"

.field private static final TAG:Ljava/lang/String; = "DeviceId"


# instance fields
.field private id:Ljava/lang/String;

.field private type:Lio/rong/imlib/statistics/DeviceId$Type;


# direct methods
.method public constructor <init>(Lio/rong/imlib/statistics/DeviceId$Type;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    .line 33
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$Type;->DEVELOPER_SUPPLIED:Lio/rong/imlib/statistics/DeviceId$Type;

    if-eq p1, v0, :cond_0

    .line 36
    iput-object p1, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Please use another DeviceId constructor for device IDs supplied by developer"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 32
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Please specify DeviceId.Type, that is which type of device ID generation you want to use"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 44
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 47
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$Type;->DEVELOPER_SUPPLIED:Lio/rong/imlib/statistics/DeviceId$Type;

    iput-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    .line 48
    iput-object p1, p0, Lio/rong/imlib/statistics/DeviceId;->id:Ljava/lang/String;

    return-void

    .line 45
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Please make sure that device ID is not null or empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static deviceIDEqualsNullSafe(Ljava/lang/String;Lio/rong/imlib/statistics/DeviceId$Type;Lio/rong/imlib/statistics/DeviceId;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 170
    sget-object v1, Lio/rong/imlib/statistics/DeviceId$Type;->DEVELOPER_SUPPLIED:Lio/rong/imlib/statistics/DeviceId$Type;

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    .line 171
    :cond_2
    invoke-virtual {p2}, Lio/rong/imlib/statistics/DeviceId;->getId()Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-nez p1, :cond_3

    if-eqz p0, :cond_5

    :cond_3
    if-eqz p1, :cond_4

    .line 172
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_2
    return v0
.end method

.method private retrieveOverriddenType(Lio/rong/imlib/statistics/StatisticsStore;)Lio/rong/imlib/statistics/DeviceId$Type;
    .locals 2

    const-string v0, "ly.count.android.api.DeviceId.type"

    .line 121
    invoke-virtual {p1, v0}, Lio/rong/imlib/statistics/StatisticsStore;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    sget-object v1, Lio/rong/imlib/statistics/DeviceId$Type;->DEVELOPER_SUPPLIED:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v1}, Lio/rong/imlib/statistics/DeviceId$Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 126
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$Type;->DEVELOPER_SUPPLIED:Lio/rong/imlib/statistics/DeviceId$Type;

    goto :goto_0

    .line 127
    :cond_1
    sget-object v1, Lio/rong/imlib/statistics/DeviceId$Type;->OPEN_UDID:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v1}, Lio/rong/imlib/statistics/DeviceId$Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 128
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$Type;->OPEN_UDID:Lio/rong/imlib/statistics/DeviceId$Type;

    goto :goto_0

    .line 129
    :cond_2
    sget-object v1, Lio/rong/imlib/statistics/DeviceId$Type;->ADVERTISING_ID:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v1}, Lio/rong/imlib/statistics/DeviceId$Type;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 130
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$Type;->ADVERTISING_ID:Lio/rong/imlib/statistics/DeviceId$Type;

    :cond_3
    :goto_0
    return-object v0
.end method

.method private storeOverriddenType(Lio/rong/imlib/statistics/StatisticsStore;Lio/rong/imlib/statistics/DeviceId$Type;)V
    .locals 1

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 116
    :cond_0
    invoke-virtual {p2}, Lio/rong/imlib/statistics/DeviceId$Type;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "ly.count.android.api.DeviceId.type"

    invoke-virtual {p1, v0, p2}, Lio/rong/imlib/statistics/StatisticsStore;->setPreference(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 2

    .line 138
    iget-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->id:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    sget-object v1, Lio/rong/imlib/statistics/DeviceId$Type;->OPEN_UDID:Lio/rong/imlib/statistics/DeviceId$Type;

    if-ne v0, v1, :cond_0

    .line 139
    invoke-static {}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->getOpenUDID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->id:Ljava/lang/String;

    .line 141
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lio/rong/imlib/statistics/DeviceId$Type;
    .locals 1

    .line 162
    iget-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    return-object v0
.end method

.method public init(Landroid/content/Context;Lio/rong/imlib/statistics/StatisticsStore;Z)V
    .locals 4

    .line 62
    invoke-direct {p0, p2}, Lio/rong/imlib/statistics/DeviceId;->retrieveOverriddenType(Lio/rong/imlib/statistics/StatisticsStore;)Lio/rong/imlib/statistics/DeviceId$Type;

    move-result-object v0

    const-string v1, "DeviceId"

    if-eqz v0, :cond_1

    .line 66
    iget-object v2, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    if-eq v0, v2, :cond_1

    .line 67
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Overridden device ID generation strategy detected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", using it instead of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_0
    iput-object v0, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    .line 73
    :cond_1
    sget-object v0, Lio/rong/imlib/statistics/DeviceId$1;->$SwitchMap$io$rong$imlib$statistics$DeviceId$Type:[I

    iget-object v2, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v2}, Lio/rong/imlib/statistics/DeviceId$Type;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_d

    const/4 v2, 0x2

    const-string v3, "OpenUDID is not available, please make sure that you have it in your classpath"

    if-eq v0, v2, :cond_9

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    goto/16 :goto_0

    .line 90
    :cond_2
    invoke-static {}, Lio/rong/imlib/statistics/AdvertisingIdAdapter;->isAdvertisingIdAvailable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 91
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result p3

    if-eqz p3, :cond_3

    const-string p3, "Using Advertising ID"

    .line 92
    invoke-static {v1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_3
    invoke-static {p1, p2, p0}, Lio/rong/imlib/statistics/AdvertisingIdAdapter;->setAdvertisingId(Landroid/content/Context;Lio/rong/imlib/statistics/StatisticsStore;Lio/rong/imlib/statistics/DeviceId;)V

    goto :goto_0

    .line 95
    :cond_4
    invoke-static {}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->isOpenUDIDAvailable()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 97
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "Advertising ID is not available, falling back to OpenUDID"

    .line 98
    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :cond_5
    invoke-static {}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->isInitialized()Z

    move-result p2

    if-nez p2, :cond_d

    .line 101
    invoke-static {p1}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->sync(Landroid/content/Context;)V

    goto :goto_0

    .line 105
    :cond_6
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "Advertising ID is not available, neither OpenUDID is"

    .line 106
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    if-nez p3, :cond_8

    goto :goto_0

    .line 108
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_9
    invoke-static {}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->isOpenUDIDAvailable()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 79
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result p2

    if-eqz p2, :cond_a

    const-string p2, "Using OpenUDID"

    .line 80
    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :cond_a
    invoke-static {}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->isInitialized()Z

    move-result p2

    if-nez p2, :cond_d

    .line 83
    invoke-static {p1}, Lio/rong/imlib/statistics/OpenUDIDAdapter;->sync(Landroid/content/Context;)V

    goto :goto_0

    :cond_b
    if-nez p3, :cond_c

    goto :goto_0

    .line 86
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    :goto_0
    return-void
.end method

.method protected setId(Lio/rong/imlib/statistics/DeviceId$Type;Ljava/lang/String;)V
    .locals 2

    .line 145
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Device ID is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceId"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_0
    iput-object p1, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    .line 149
    iput-object p2, p0, Lio/rong/imlib/statistics/DeviceId;->id:Ljava/lang/String;

    return-void
.end method

.method protected switchToIdType(Lio/rong/imlib/statistics/DeviceId$Type;Landroid/content/Context;Lio/rong/imlib/statistics/StatisticsStore;)V
    .locals 2

    .line 153
    invoke-static {}, Lio/rong/imlib/statistics/Statistics;->sharedInstance()Lio/rong/imlib/statistics/Statistics;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/statistics/Statistics;->isLoggingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Switching to device ID generation strategy "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceId"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_0
    iput-object p1, p0, Lio/rong/imlib/statistics/DeviceId;->type:Lio/rong/imlib/statistics/DeviceId$Type;

    .line 157
    invoke-direct {p0, p3, p1}, Lio/rong/imlib/statistics/DeviceId;->storeOverriddenType(Lio/rong/imlib/statistics/StatisticsStore;Lio/rong/imlib/statistics/DeviceId$Type;)V

    const/4 p1, 0x0

    .line 158
    invoke-virtual {p0, p2, p3, p1}, Lio/rong/imlib/statistics/DeviceId;->init(Landroid/content/Context;Lio/rong/imlib/statistics/StatisticsStore;Z)V

    return-void
.end method
