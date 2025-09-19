.class Lio/rong/imlib/NativeClient$1;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/navigation/NavigationObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->connect(Ljava/lang/String;ZLio/rong/imlib/NativeClient$IResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

.field final synthetic val$isReconnect:Z

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Ljava/lang/String;ZLio/rong/imlib/NativeClient$IResultCallback;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$1;->val$token:Ljava/lang/String;

    iput-boolean p3, p0, Lio/rong/imlib/NativeClient$1;->val$isReconnect:Z

    iput-object p4, p0, Lio/rong/imlib/NativeClient$1;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;I)V
    .locals 8

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] get cmp error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->connectionEntryArrayToString([Lio/rong/imlib/NativeObject$ConnectionEntry;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", errorCode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget-object v0, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getPrivateCloudConfig(Landroid/content/Context;)Z

    move-result v0

    if-eqz p2, :cond_1

    .line 261
    array-length v1, p2

    if-nez v1, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    iget-object p3, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p3

    invoke-virtual {p3, v0}, Lio/rong/imlib/NativeObject;->SetEnvironment(Z)V

    .line 266
    iget-object p3, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isConnPolicyEnable(Landroid/content/Context;)Z

    move-result v4

    .line 267
    iget-object p3, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p3}, Lio/rong/imlib/NativeClient;->access$600(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeClient$ConnectHandler;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imlib/NativeClient$1;->val$token:Ljava/lang/String;

    iget-boolean v6, p0, Lio/rong/imlib/NativeClient$1;->val$isReconnect:Z

    iget-object v7, p0, Lio/rong/imlib/NativeClient$1;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    move-object v3, p1

    move-object v5, p2

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/NativeClient$ConnectHandler;->connect(Ljava/lang/String;Ljava/lang/String;Z[Lio/rong/imlib/NativeObject$ConnectionEntry;ZLio/rong/imlib/NativeClient$IResultCallback;)V

    goto :goto_1

    .line 262
    :cond_1
    :goto_0
    iget-object p1, p0, Lio/rong/imlib/NativeClient$1;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-interface {p1, p3}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    .line 263
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/navigation/NavigationClient;->clearObserver()V

    .line 269
    :goto_1
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object p1

    if-eqz v0, :cond_2

    sget-object p2, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->PRIVATE_CLOUD:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    goto :goto_2

    :cond_2
    sget-object p2, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->QI_NIU:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    :goto_2
    invoke-virtual {p1, p2}, Lio/rong/imlib/filetransfer/FileTransferClient;->setServiceType(Lio/rong/imlib/filetransfer/FtConst$ServiceType;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;)V
    .locals 8

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] get cmp success: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->connectionEntryArrayToString([Lio/rong/imlib/NativeObject$ConnectionEntry;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getPrivateCloudConfig(Landroid/content/Context;)Z

    move-result v0

    .line 251
    iget-object v1, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/rong/imlib/NativeObject;->SetEnvironment(Z)V

    .line 252
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v1

    if-eqz v0, :cond_0

    sget-object v0, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->PRIVATE_CLOUD:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    goto :goto_0

    :cond_0
    sget-object v0, Lio/rong/imlib/filetransfer/FtConst$ServiceType;->QI_NIU:Lio/rong/imlib/filetransfer/FtConst$ServiceType;

    :goto_0
    invoke-virtual {v1, v0}, Lio/rong/imlib/filetransfer/FileTransferClient;->setServiceType(Lio/rong/imlib/filetransfer/FtConst$ServiceType;)V

    .line 253
    iget-object v0, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isConnPolicyEnable(Landroid/content/Context;)Z

    move-result v4

    .line 254
    iget-object v0, p0, Lio/rong/imlib/NativeClient$1;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$600(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeClient$ConnectHandler;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imlib/NativeClient$1;->val$token:Ljava/lang/String;

    iget-boolean v6, p0, Lio/rong/imlib/NativeClient$1;->val$isReconnect:Z

    iget-object v7, p0, Lio/rong/imlib/NativeClient$1;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    move-object v3, p1

    move-object v5, p2

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/NativeClient$ConnectHandler;->connect(Ljava/lang/String;Ljava/lang/String;Z[Lio/rong/imlib/NativeObject$ConnectionEntry;ZLio/rong/imlib/NativeClient$IResultCallback;)V

    return-void
.end method
