.class Lcom/yanhua/femv2/support/LocalResManager$1;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "LocalResManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/LocalResManager;

.field final synthetic val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/LocalResManager;Ljava/io/File;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$1;->this$0:Lcom/yanhua/femv2/support/LocalResManager;

    iput-object p3, p0, Lcom/yanhua/femv2/support/LocalResManager$1;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 98
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$1;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-virtual {p3}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onError(Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/support/LocalResManager$1;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    div-long/2addr p1, p3

    long-to-float p1, p1

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onProgress(I)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 0

    .line 103
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$1;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-interface {p1}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onResult()V

    return-void
.end method
