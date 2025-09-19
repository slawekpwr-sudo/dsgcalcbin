.class Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;
.super Ljava/lang/Object;
.source "PluginDownloadFile.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->success(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;->this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    const-string v0, "1"

    .line 100
    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;->this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    iget-object v0, v0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;->this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    iget-object v1, v1, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->access$100(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public file(Ljava/io/File;)V
    .locals 2

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "0"

    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;->this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    iget-object v0, v0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;->this$1:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    iget-object v1, v1, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->access$100(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-static {}, Lcom/yanhua/femv2/net/http/HTTPClient;->getClient()Lcom/loopj/android/http/AsyncHttpClient;

    move-result-object p1

    const/16 v0, 0x2710

    invoke-virtual {p1, v0}, Lcom/loopj/android/http/AsyncHttpClient;->setTimeout(I)V

    return-void
.end method

.method public progress(JJ)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
