.class final Lcom/huawei/android/hms/agent/HMSAgent$2;
.super Ljava/lang/Object;
.source "HMSAgent.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/IClientConnectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/HMSAgent;->checkUpdate(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lcom/huawei/android/hms/agent/HMSAgent$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 229
    sget-object p1, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {p1}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->getLastActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 232
    invoke-virtual {p2, p1}, Lcom/huawei/hms/api/HuaweiApiClient;->checkUpdate(Landroid/app/Activity;)V

    goto :goto_0

    .line 233
    :cond_0
    iget-object p1, p0, Lcom/huawei/android/hms/agent/HMSAgent$2;->val$activity:Landroid/app/Activity;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 234
    invoke-virtual {p2, p1}, Lcom/huawei/hms/api/HuaweiApiClient;->checkUpdate(Landroid/app/Activity;)V

    goto :goto_0

    :cond_1
    const-string p1, "no activity to checkUpdate"

    .line 237
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
