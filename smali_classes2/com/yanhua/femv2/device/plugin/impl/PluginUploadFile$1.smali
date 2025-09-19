.class Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;
.super Ljava/lang/Object;
.source "PluginUploadFile.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;

.field final synthetic val$callbackId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;

    iput-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    const-string v0, "1"

    .line 68
    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->access$000(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public file(Ljava/io/File;)V
    .locals 0

    return-void
.end method

.method public progress(JJ)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 2

    const-string p1, "0"

    const-string v0, "upload success"

    .line 62
    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->this$0:Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;

    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;->val$callbackId:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->access$000(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
