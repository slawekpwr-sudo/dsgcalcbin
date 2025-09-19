.class Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;
.super Ljava/lang/Object;
.source "PluginDownloadFile.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

.field final synthetic val$callbackId:Ljava/lang/String;

.field final synthetic val$downloadFileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    iput-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$downloadFileName:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    const-string v0, "1"

    .line 108
    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->access$100(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 6

    .line 75
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    .line 76
    new-instance p1, Ljava/io/File;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "temp"

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$downloadFileName:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 80
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;

    invoke-static {v3}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->access$000(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/net/http/FileResponse;

    new-instance v3, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;)V

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;->val$callbackId:Ljava/lang/String;

    aput-object v5, v4, v1

    invoke-direct {v2, v3, p1, v4}, Lcom/yanhua/femv2/net/http/FileResponse;-><init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Ljava/io/File;[Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lcom/yanhua/femv2/net/http/HTTPClient;->get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method
