.class Lio/rong/push/core/PushRegistrationService$1;
.super Ljava/lang/Object;
.source "PushRegistrationService.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/push/core/PushRegistrationService;->registerHMS()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/push/core/PushRegistrationService;


# direct methods
.method constructor <init>(Lio/rong/push/core/PushRegistrationService;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lio/rong/push/core/PushRegistrationService$1;->this$0:Lio/rong/push/core/PushRegistrationService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(I)V
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConnect rst: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushRegistrationService"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string p1, "HMS start get token"

    .line 121
    invoke-static {v1, p1}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    new-instance p1, Lio/rong/push/core/PushRegistrationService$1$1;

    invoke-direct {p1, p0}, Lio/rong/push/core/PushRegistrationService$1$1;-><init>(Lio/rong/push/core/PushRegistrationService$1;)V

    invoke-static {p1}, Lcom/huawei/android/hms/agent/HMSAgent$Push;->getToken(Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;)V

    :cond_0
    return-void
.end method
