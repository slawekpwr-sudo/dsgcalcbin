.class Lio/rong/imlib/NativeClient$28$1;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/filetransfer/RequestCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient$28;->OnError(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/NativeClient$28;

.field final synthetic val$logServer:Ljava/lang/String;

.field final synthetic val$mimeKey:Ljava/lang/String;

.field final synthetic val$start:Ljava/util/Date;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient$28;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 2277
    iput-object p1, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$28$1;->val$start:Ljava/util/Date;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$28$1;->val$logServer:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/imlib/NativeClient$28$1;->val$mimeKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(Ljava/lang/Object;)V
    .locals 8

    .line 2319
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 2320
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lio/rong/imlib/NativeClient$28$1;->val$start:Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "upload"

    aput-object v4, v2, v3

    .line 2321
    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v4, v4, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2322
    invoke-virtual {v4}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v2, v5

    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-wide v4, v4, Lio/rong/imlib/NativeClient$28;->val$fileSize:J

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v2, v5

    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->val$logServer:Ljava/lang/String;

    const/4 v5, 0x4

    aput-object v4, v2, v5

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x6

    aput-object v0, v2, v3

    const/16 v0, 0x100

    const-string v3, "L-media-S"

    const-string v4, "type|media_type|user_stop|size|url|duration|code"

    .line 2321
    invoke-static {v1, v0, v3, v4, v2}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2323
    iget-object v0, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v0, v0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onCanceled(I)V

    return-void
.end method

.method public onComplete(Ljava/lang/String;)V
    .locals 8

    .line 2290
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 2291
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lio/rong/imlib/NativeClient$28$1;->val$start:Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "upload"

    aput-object v4, v2, v3

    .line 2292
    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v4, v4, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2293
    invoke-virtual {v4}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v2, v5

    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-wide v4, v4, Lio/rong/imlib/NativeClient$28;->val$fileSize:J

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v2, v5

    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->val$logServer:Ljava/lang/String;

    const/4 v5, 0x4

    aput-object v4, v2, v5

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x6

    aput-object v0, v2, v3

    const/16 v0, 0x100

    const-string v3, "L-media-S"

    const-string v4, "type|media_type|user_stop|size|url|duration|code"

    .line 2292
    invoke-static {v1, v0, v3, v4, v2}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_0

    .line 2295
    iget-object p1, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object p1, p1, Lio/rong/imlib/NativeClient$28;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {p1}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget v0, v0, Lio/rong/imlib/NativeClient$28;->val$uploadType:I

    iget-object v1, p0, Lio/rong/imlib/NativeClient$28$1;->val$mimeKey:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v2, v2, Lio/rong/imlib/NativeClient$28;->val$fileName:Ljava/lang/String;

    new-instance v3, Lio/rong/imlib/NativeClient$28$1$1;

    invoke-direct {v3, p0}, Lio/rong/imlib/NativeClient$28$1$1;-><init>(Lio/rong/imlib/NativeClient$28$1;)V

    invoke-virtual {p1, v0, v1, v2, v3}, Lio/rong/imlib/NativeObject;->GetDownloadUrl(ILjava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$TokenListener;)V

    goto :goto_0

    .line 2307
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v0, v0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onSuccess(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public onError(I)V
    .locals 9

    .line 2280
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 2281
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lio/rong/imlib/NativeClient$28$1;->val$start:Ljava/util/Date;

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "upload"

    aput-object v4, v2, v3

    .line 2282
    iget-object v4, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v4, v4, Lio/rong/imlib/NativeClient$28;->val$mimeType:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 2283
    invoke-virtual {v4}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    iget-object v3, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-wide v5, v3, Lio/rong/imlib/NativeClient$28;->val$fileSize:J

    const-wide/16 v7, 0x400

    div-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v2, v5

    iget-object v3, p0, Lio/rong/imlib/NativeClient$28$1;->val$logServer:Ljava/lang/String;

    const/4 v5, 0x4

    aput-object v3, v2, v5

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v2, v1

    const/16 v0, 0x100

    const-string v1, "L-media-S"

    const-string v3, "type|media_type|user_stop|size|url|duration|code"

    .line 2282
    invoke-static {v4, v0, v1, v3, v2}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uploadMedia onError code ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2285
    iget-object v0, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v0, v0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onError(I)V

    return-void
.end method

.method public onProgress(I)V
    .locals 1

    .line 2313
    iget-object v0, p0, Lio/rong/imlib/NativeClient$28$1;->this$1:Lio/rong/imlib/NativeClient$28;

    iget-object v0, v0, Lio/rong/imlib/NativeClient$28;->val$callback:Lio/rong/imlib/NativeClient$IResultProgressCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultProgressCallback;->onProgress(I)V

    return-void
.end method
