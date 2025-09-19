.class final Lcom/huawei/android/hms/agent/HMSAgent$3;
.super Ljava/lang/Object;
.source "HMSAgent.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/IClientConnectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/HMSAgent;->resolveError(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    if-nez p1, :cond_0

    .line 254
    new-instance p1, Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-direct {p1}, Lcom/huawei/android/hms/agent/push/GetTokenApi;-><init>()V

    new-instance p2, Lcom/huawei/android/hms/agent/HMSAgent$3$1;

    invoke-direct {p2, p0}, Lcom/huawei/android/hms/agent/HMSAgent$3$1;-><init>(Lcom/huawei/android/hms/agent/HMSAgent$3;)V

    invoke-virtual {p1, p2}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->getToken(Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;)V

    :cond_0
    return-void
.end method
