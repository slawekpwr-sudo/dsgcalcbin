.class Lio/rong/imlib/NativeClient$3;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$ConnectAckCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->tryConnect(Ljava/lang/String;Ljava/lang/String;Z[Lio/rong/imlib/NativeObject$ConnectionEntry;ZLio/rong/imlib/NativeClient$ConnectResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

.field final synthetic val$token:Ljava/lang/String;

.field final synthetic val$useComplexConnection:Z


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/NativeClient$ConnectResultCallback;Ljava/lang/String;Z)V
    .locals 0

    .line 324
    iput-object p1, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$3;->val$token:Ljava/lang/String;

    iput-boolean p4, p0, Lio/rong/imlib/NativeClient$3;->val$useComplexConnection:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public operationComplete(ILjava/lang/String;IS)V
    .locals 7

    const/4 v0, 0x4

    const/4 v1, 0x2

    if-nez p1, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    const/16 v3, 0x10

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 328
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object p2, v4, v5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v4, v1

    const/4 p3, 0x3

    invoke-static {p4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p4

    aput-object p4, v4, p3

    iget-object p3, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lio/rong/imlib/common/DeviceUtils;->getNetworkType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    aput-object p3, v4, v0

    const-string p3, "P-connect-R"

    const-string p4, "status_code|user_id|native_code|duration|network"

    .line 327
    invoke-static {v2, v3, p3, p4, v4}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 329
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "[connect] operationComplete status:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "NativeClient"

    invoke-static {p4, p3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_2

    .line 331
    iget-object p1, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    if-eqz p1, :cond_1

    .line 332
    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onSuccess(Ljava/lang/Object;)V

    .line 334
    :cond_1
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/navigation/NavigationClient;->clearObserver()V

    .line 335
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$700(Lio/rong/imlib/NativeClient;)Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lio/rong/imlib/NativeClient$3;->val$token:Ljava/lang/String;

    invoke-virtual {p1, p2, p3, p4}, Lio/rong/imlib/navigation/NavigationClient;->requestCmpIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 337
    :cond_2
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/navigation/NavigationClient;->clearObserver()V

    const/16 p2, 0x791e

    if-eq p1, p2, :cond_9

    const/16 p2, 0x791c

    if-ne p1, p2, :cond_3

    goto :goto_2

    :cond_3
    const/16 p2, 0x7d3d

    if-ne p1, p2, :cond_4

    .line 343
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->clearCache(Landroid/content/Context;)V

    .line 344
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onError(I)V

    goto :goto_3

    :cond_4
    const p2, 0x80eb

    if-eq p1, p2, :cond_8

    const/16 p2, 0x7531

    if-eq p1, p2, :cond_8

    const/16 p2, 0x7532

    if-eq p1, p2, :cond_8

    const/16 p2, 0x7918

    if-eq p1, p2, :cond_8

    const/16 p2, 0x753e

    if-eq p1, p2, :cond_8

    const/16 p2, 0x753a

    if-eq p1, p2, :cond_8

    const/16 p2, 0x753b

    if-ne p1, p2, :cond_5

    goto :goto_1

    :cond_5
    const/16 p2, 0x7d36

    if-ne p1, p2, :cond_7

    .line 352
    iget-boolean p2, p0, Lio/rong/imlib/NativeClient$3;->val$useComplexConnection:Z

    if-eqz p2, :cond_6

    .line 353
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lio/rong/imlib/navigation/NavigationCacheHelper;->setSuccessedCpmToEnd(Landroid/content/Context;)V

    .line 355
    :cond_6
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onError(I)V

    goto :goto_3

    .line 357
    :cond_7
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onError(I)V

    goto :goto_3

    .line 349
    :cond_8
    :goto_1
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->clearCacheTime(Landroid/content/Context;)V

    .line 350
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onError(I)V

    goto :goto_3

    .line 340
    :cond_9
    :goto_2
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p2

    iget-object p3, p0, Lio/rong/imlib/NativeClient$3;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->clearCache(Landroid/content/Context;)V

    .line 341
    iget-object p2, p0, Lio/rong/imlib/NativeClient$3;->val$callback:Lio/rong/imlib/NativeClient$ConnectResultCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$ConnectResultCallback;->onTerminal(I)V

    :goto_3
    return-void
.end method
