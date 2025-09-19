.class synthetic Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 426
    invoke-static {}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->values()[Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->DISCONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTING:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->NETWORK_UNAVAILABLE:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->KICKED_OFFLINE_BY_OTHER_CLIENT:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return-void
.end method
