.class final Lcom/huawei/android/hms/agent/HMSAgent$1;
.super Ljava/lang/Object;
.source "HMSAgent.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/IClientConnectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/HMSAgent;->connect(Landroid/app/Activity;Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/huawei/android/hms/agent/HMSAgent$1;->val$callback:Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 212
    iget-object p2, p0, Lcom/huawei/android/hms/agent/HMSAgent$1;->val$callback:Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;

    if-eqz p2, :cond_0

    .line 213
    invoke-interface {p2, p1}, Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;->onConnect(I)V

    :cond_0
    return-void
.end method
