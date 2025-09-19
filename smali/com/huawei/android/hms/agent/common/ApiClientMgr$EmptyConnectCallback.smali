.class Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;
.super Ljava/lang/Object;
.source "ApiClientMgr.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/IClientConnectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/android/hms/agent/common/ApiClientMgr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EmptyConnectCallback"
.end annotation


# instance fields
.field private msgPre:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;->msgPre:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;)V
    .locals 0

    .line 139
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 1

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;->msgPre:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    return-void
.end method
