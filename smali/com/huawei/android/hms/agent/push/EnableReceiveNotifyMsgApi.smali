.class public Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;
.super Lcom/huawei/android/hms/agent/common/BaseApiAgent;
.source "EnableReceiveNotifyMsgApi.java"


# instance fields
.field enable:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/BaseApiAgent;-><init>()V

    return-void
.end method


# virtual methods
.method public enableReceiveNotifyMsg(Z)V
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;->enable:Z

    .line 47
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;->connect()V

    return-void
.end method

.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 28
    new-instance p1, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi$1;-><init>(Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;Lcom/huawei/hms/api/HuaweiApiClient;)V

    .line 38
    invoke-virtual {p1}, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi$1;->start()V

    return-void
.end method
