.class final Lcom/huawei/android/hms/agent/common/ApiClientMgr$4;
.super Ljava/lang/Object;
.source "ApiClientMgr.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/common/ApiClientMgr;->disConnectClientDelay(Lcom/huawei/hms/api/HuaweiApiClient;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$clientTmp:Lcom/huawei/hms/api/HuaweiApiClient;


# direct methods
.method constructor <init>(Lcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 574
    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$4;->val$clientTmp:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$4;->val$clientTmp:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->disconnect()V

    return-void
.end method
