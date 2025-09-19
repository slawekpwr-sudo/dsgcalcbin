.class Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;
.super Ljava/lang/Object;
.source "DefaultRemoteChannel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->call(Ljava/lang/String;Landroid/os/Bundle;Z)Lcom/taobao/aranger/core/entity/Reply;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;

.field final synthetic val$bundle:Landroid/os/Bundle;

.field final synthetic val$method:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->this$0:Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;

    iput-object p2, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->val$method:Ljava/lang/String;

    iput-object p3, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->val$bundle:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->this$0:Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;

    invoke-static {v0}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->access$100(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;)Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->this$0:Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;

    invoke-static {v1}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->access$000(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->val$method:Ljava/lang/String;

    const-string v3, ""

    iget-object v4, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;->val$bundle:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 66
    invoke-static {}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->access$200()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "[call]"

    invoke-static {v1, v3, v0, v2}, Lcom/taobao/aranger/logs/IPCLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
