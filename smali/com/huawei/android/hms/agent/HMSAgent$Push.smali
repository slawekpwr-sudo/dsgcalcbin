.class public final Lcom/huawei/android/hms/agent/HMSAgent$Push;
.super Ljava/lang/Object;
.source "HMSAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/android/hms/agent/HMSAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Push"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteToken(Ljava/lang/String;)V
    .locals 1

    .line 294
    new-instance v0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;-><init>()V

    invoke-virtual {v0, p0}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->deleteToken(Ljava/lang/String;)V

    return-void
.end method

.method public static enableReceiveNormalMsg(Z)V
    .locals 1

    .line 320
    new-instance v0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;-><init>()V

    invoke-virtual {v0, p0}, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;->enableReceiveNormalMsg(Z)V

    return-void
.end method

.method public static enableReceiveNotifyMsg(Z)V
    .locals 1

    .line 311
    new-instance v0, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;-><init>()V

    invoke-virtual {v0, p0}, Lcom/huawei/android/hms/agent/push/EnableReceiveNotifyMsgApi;->enableReceiveNotifyMsg(Z)V

    return-void
.end method

.method public static getPushState()V
    .locals 1

    .line 302
    new-instance v0, Lcom/huawei/android/hms/agent/push/GetPushStateApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/GetPushStateApi;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/push/GetPushStateApi;->getPushState()V

    return-void
.end method

.method public static getToken(Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;)V
    .locals 1

    .line 284
    new-instance v0, Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;-><init>()V

    invoke-virtual {v0, p0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->getToken(Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;)V

    return-void
.end method

.method public static queryAgreement()V
    .locals 1

    .line 327
    new-instance v0, Lcom/huawei/android/hms/agent/push/QueryAgreementApi;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/push/QueryAgreementApi;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/push/QueryAgreementApi;->queryAgreement()V

    return-void
.end method
