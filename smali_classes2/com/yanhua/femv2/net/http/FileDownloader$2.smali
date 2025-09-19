.class Lcom/yanhua/femv2/net/http/FileDownloader$2;
.super Ljava/lang/Object;
.source "FileDownloader.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/net/http/FileDownloader;->download()V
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

    .line 100
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileDownloader$2;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$2;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$100(Lcom/yanhua/femv2/net/http/FileDownloader;)Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$2;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$100(Lcom/yanhua/femv2/net/http/FileDownloader;)Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;->error(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public file(Ljava/io/File;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader$2;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$200(Lcom/yanhua/femv2/net/http/FileDownloader;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/net/http/FileDownloader$2;->this$0:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {p1}, Lcom/yanhua/femv2/net/http/FileDownloader;->access$300(Lcom/yanhua/femv2/net/http/FileDownloader;)V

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
