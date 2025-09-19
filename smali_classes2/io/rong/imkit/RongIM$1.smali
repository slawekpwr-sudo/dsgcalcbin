.class final Lio/rong/imkit/RongIM$1;
.super Lio/rong/imlib/RongIMClient$ConnectCallback;
.source "RongIM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongIM;->connect(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ConnectCallback;)Lio/rong/imkit/RongIM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$ConnectCallback;Ljava/lang/String;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lio/rong/imkit/RongIM$1;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    iput-object p2, p0, Lio/rong/imkit/RongIM$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ConnectCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 287
    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 288
    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 290
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$token:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/rong/imkit/RongExtensionManager;->connect(Ljava/lang/String;)V

    .line 291
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$token:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/rong/imkit/manager/InternalModuleManager;->onConnected(Ljava/lang/String;)V

    .line 292
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Lio/rong/imkit/model/Event$ConnectEvent;->obtain(Z)Lio/rong/imkit/model/Event$ConnectEvent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 271
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongIM$1;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 1

    .line 274
    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onSuccess(Ljava/lang/Object;)V

    .line 277
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Lio/rong/imkit/model/Event$ConnectEvent;->obtain(Z)Lio/rong/imkit/model/Event$ConnectEvent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 278
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$token:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/rong/imkit/RongExtensionManager;->connect(Ljava/lang/String;)V

    .line 279
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$token:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/rong/imkit/manager/InternalModuleManager;->onConnected(Ljava/lang/String;)V

    .line 280
    invoke-static {}, Lio/rong/imkit/RongIM;->access$100()Z

    move-result p1

    if-nez p1, :cond_1

    .line 281
    sget-object p1, Lio/rong/imkit/RongIM$SingletonHolder;->sRongIM:Lio/rong/imkit/RongIM;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/rong/imkit/RongIM;->getNotificationQuietHours(Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;)V

    :cond_1
    return-void
.end method

.method public onTokenIncorrect()V
    .locals 1

    .line 297
    iget-object v0, p0, Lio/rong/imkit/RongIM$1;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onTokenIncorrect()V

    :cond_0
    return-void
.end method
