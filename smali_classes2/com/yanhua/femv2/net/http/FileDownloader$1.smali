.class Lcom/yanhua/femv2/net/http/FileDownloader$1;
.super Ljava/lang/Object;
.source "FileDownloader.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/http/FileDownloader;->download(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/net/http/FileDownloader;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/net/http/FileDownloader;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileDownloader$1;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$1;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$100(Lcom/yanhua/femv2/net/http/FileDownloader;)Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$1;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$100(Lcom/yanhua/femv2/net/http/FileDownloader;)Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;->error(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "|"

    .line 57
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToolsString;->stringSplit(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$1;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$000(Lcom/yanhua/femv2/net/http/FileDownloader;[Ljava/lang/String;)V

    return-void
.end method
