.class Lcom/yanhua/femv2/device/business/DownloadLicense$1;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "DownloadLicense.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/DownloadLicense;->go()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/DownloadLicense;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/DownloadLicense;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadLicense$1;->this$0:Lcom/yanhua/femv2/device/business/DownloadLicense;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    .line 221
    invoke-super {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;->onCancel()V

    return-void
.end method

.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 196
    invoke-static {}, Lcom/yanhua/femv2/device/business/DownloadLicense;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onFailure"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 211
    invoke-super {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;->onFinish()V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 3

    .line 201
    invoke-static {}, Lcom/yanhua/femv2/device/business/DownloadLicense;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProgress, writen:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", total:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRetry(I)V
    .locals 0

    .line 216
    invoke-super {p0, p1}, Lcom/loopj/android/http/AsyncHttpResponseHandler;->onRetry(I)V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 206
    invoke-super {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;->onStart()V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 0

    .line 184
    invoke-static {}, Lcom/yanhua/femv2/device/business/DownloadLicense;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onSuccess"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p3}, Ljava/lang/String;-><init>([B)V

    .line 187
    new-instance p2, Lcom/thoughtworks/xstream/XStream;

    invoke-direct {p2}, Lcom/thoughtworks/xstream/XStream;-><init>()V

    .line 188
    const-class p3, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    invoke-virtual {p2, p3}, Lcom/thoughtworks/xstream/XStream;->processAnnotations(Ljava/lang/Class;)V

    .line 189
    invoke-virtual {p2, p1}, Lcom/thoughtworks/xstream/XStream;->fromXML(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    .line 190
    new-instance p2, Ljava/lang/String;

    iget-object p1, p1, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeData:Ljava/lang/String;

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-static {p1, p3}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    .line 191
    invoke-static {}, Lcom/yanhua/femv2/device/business/DownloadLicense;->access$000()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
