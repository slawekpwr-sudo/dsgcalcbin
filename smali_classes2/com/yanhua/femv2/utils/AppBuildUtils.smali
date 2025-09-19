.class public Lcom/yanhua/femv2/utils/AppBuildUtils;
.super Ljava/lang/Object;
.source "AppBuildUtils.java"


# static fields
.field public static final APP_TYPE_HARD_WARE_DBG:I = 0x10

.field public static final APP_TYPE_ONLINE:I = 0x1

.field public static final APP_TYPE_RATAOFF:I = 0x6

.field public static final APP_TYPE_RATAON:I = 0x7

.field public static final APP_TYPE_RATDOFF:I = 0x4

.field public static final APP_TYPE_RATDON:I = 0x5

.field public static final APP_TYPE_RDTAOFF:I = 0x2

.field public static final APP_TYPE_RDTAON:I = 0x3

.field public static final APP_TYPE_RDTDOFF:I = 0x0

.field public static final APP_TYPE_RDTDON:I = 0x1

.field public static final APP_TYPE_RES_ALIYUN:I = 0x4

.field public static final APP_TYPE_TECH_ALIYUN:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppTypeName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x7

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    return-object v0

    :pswitch_0
    const-string v0, "RATAON"

    return-object v0

    :pswitch_1
    const-string v0, "RATAOFF"

    return-object v0

    :pswitch_2
    const-string v0, "RATDON"

    return-object v0

    :pswitch_3
    const-string v0, "RATDOFF"

    return-object v0

    :pswitch_4
    const-string v0, "RDTAON"

    return-object v0

    :pswitch_5
    const-string v0, "RDTAOFF"

    return-object v0

    :pswitch_6
    const-string v0, "RDTDON"

    return-object v0

    :pswitch_7
    const-string v0, "RDTDOFF"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static isHardWareDbg()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isOnline()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isResAliyun()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isResAliyunNew()Z
    .locals 3

    .line 29
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "switch_server"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isTechAliyun()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
