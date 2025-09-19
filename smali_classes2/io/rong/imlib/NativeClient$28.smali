.class Lio/rong/imlib/NativeClient$28;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$TokenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->uploadMedia(Lio/rong/imlib/model/Message;Lio/rong/imlib/NativeClient$IResultProgressCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$fileSize:J

.field final synthetic val$id:I

.field final synthetic val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field final synthetic val$uploadType:I


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Lio/rong/imlib/filetransfer/FtConst$MimeType;ILjava/lang/String;JLio/rong/imlib/NativeClient$IResultProgressCallback;ILjava/lang/String;)V
    .locals 0

    .line 2262
    iput-object p1, p0, Lio/rong/imlib/NativeClient$28;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    iput p3, p0, Lio/rong/imlib/NativeClient$28;->val$id:I

    iput-object p4, p0, Lio/rong/imlib/NativeClient$28;->val$filePath:Ljava/lang/String;

    iput-wide p5, p0, Lio/rong/imlib/NativeClient$28;->val$fileSize:J

    iput-object p7, p0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    iput p8, p0, Lio/rong/imlib/NativeClient$28;->val$uploadType:I

    iput-object p9, p0, Lio/rong/imlib/NativeClient$28;->val$fileName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnError(ILjava/lang/String;)V
    .locals 8

    if-nez p1, :cond_2

    .line 2266
    iget-object p1, p0, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    invoke-virtual {p1}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/rong/imlib/filetransfer/FtUtilities;->generateKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2268
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/NativeClient$28;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v1}, Lio/rong/imlib/NativeClient;->access$400(Lio/rong/imlib/NativeClient;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/navigation/NavigationClient;->getMediaServer(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2269
    iget-object v1, p0, Lio/rong/imlib/NativeClient$28;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v1}, Lio/rong/imlib/NativeClient;->access$1000(Lio/rong/imlib/NativeClient;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2270
    iget-object v0, p0, Lio/rong/imlib/NativeClient$28;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$1000(Lio/rong/imlib/NativeClient;)Ljava/lang/String;

    move-result-object v0

    .line 2272
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2273
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2275
    :cond_1
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 2277
    invoke-static {}, Lio/rong/imlib/filetransfer/FileTransferClient;->getInstance()Lio/rong/imlib/filetransfer/FileTransferClient;

    move-result-object v2

    iget v3, p0, Lio/rong/imlib/NativeClient$28;->val$id:I

    iget-object v4, p0, Lio/rong/imlib/NativeClient$28;->val$filePath:Ljava/lang/String;

    new-instance v5, Lio/rong/imlib/filetransfer/RequestOption;

    iget-object v6, p0, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    new-instance v7, Lio/rong/imlib/NativeClient$28$1;

    invoke-direct {v7, p0, v1, v0, p1}, Lio/rong/imlib/NativeClient$28$1;-><init>(Lio/rong/imlib/NativeClient$28;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v5, p1, v6, v0, v7}, Lio/rong/imlib/filetransfer/RequestOption;-><init>(Ljava/lang/String;Lio/rong/imlib/filetransfer/FtConst$MimeType;Ljava/lang/String;Lio/rong/imlib/filetransfer/RequestCallBack;)V

    invoke-virtual {v2, v3, v4, p2, v5}, Lio/rong/imlib/filetransfer/FileTransferClient;->upload(ILjava/lang/String;Ljava/lang/String;Lio/rong/imlib/filetransfer/RequestOption;)V

    goto :goto_0

    .line 2328
    :cond_2
    iget-object p2, p0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {p2, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onError(I)V

    :goto_0
    return-void
.end method
