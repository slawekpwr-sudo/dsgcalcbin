.class public Lcom/huawei/android/hms/agent/push/GetPushStateApi;
.super Lcom/huawei/android/hms/agent/common/BaseApiAgent;
.source "GetPushStateApi.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/BaseApiAgent;-><init>()V

    return-void
.end method


# virtual methods
.method public getPushState()V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/push/GetPushStateApi;->connect()V

    return-void
.end method

.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 23
    new-instance p1, Lcom/huawei/android/hms/agent/push/GetPushStateApi$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/android/hms/agent/push/GetPushStateApi$1;-><init>(Lcom/huawei/android/hms/agent/push/GetPushStateApi;Lcom/huawei/hms/api/HuaweiApiClient;)V

    .line 32
    invoke-virtual {p1}, Lcom/huawei/android/hms/agent/push/GetPushStateApi$1;->start()V

    return-void
.end method
