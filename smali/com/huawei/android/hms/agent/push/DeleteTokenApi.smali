.class public Lcom/huawei/android/hms/agent/push/DeleteTokenApi;
.super Lcom/huawei/android/hms/agent/common/BaseApiAgent;
.source "DeleteTokenApi.java"


# instance fields
.field private token:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/BaseApiAgent;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/huawei/android/hms/agent/push/DeleteTokenApi;)Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->token:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public deleteToken(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->token:Ljava/lang/String;

    .line 57
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->connect()V

    return-void
.end method

.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 31
    new-instance p1, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;-><init>(Lcom/huawei/android/hms/agent/push/DeleteTokenApi;Lcom/huawei/hms/api/HuaweiApiClient;)V

    .line 47
    invoke-virtual {p1}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->start()V

    return-void
.end method
