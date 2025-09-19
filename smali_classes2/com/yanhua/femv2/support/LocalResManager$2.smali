.class Lcom/yanhua/femv2/support/LocalResManager$2;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "LocalResManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/LocalResManager;

.field final synthetic val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

.field final synthetic val$index:I

.field final synthetic val$relationPathList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/LocalResManager;Ljava/io/File;Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->this$0:Lcom/yanhua/femv2/support/LocalResManager;

    iput-object p3, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$relationPathList:Ljava/util/List;

    iput p4, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$index:I

    iput-object p5, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 127
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$relationPathList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$index:I

    add-int/lit8 p3, p2, 0x1

    if-ne p1, p3, :cond_0

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-interface {p1}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onResult()V

    goto :goto_0

    .line 129
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->this$0:Lcom/yanhua/femv2/support/LocalResManager;

    iget-object p3, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$relationPathList:Ljava/util/List;

    add-int/lit8 p2, p2, 0x1

    iget-object p4, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-static {p1, p3, p2, p4}, Lcom/yanhua/femv2/support/LocalResManager;->access$000(Lcom/yanhua/femv2/support/LocalResManager;Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    :goto_0
    return-void
.end method

.method public onProgress(JJ)V
    .locals 0

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 1

    .line 134
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$relationPathList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$index:I

    add-int/lit8 p3, p2, 0x1

    if-ne p1, p3, :cond_0

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-interface {p1}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onResult()V

    goto :goto_0

    .line 136
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->this$0:Lcom/yanhua/femv2/support/LocalResManager;

    iget-object p3, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$relationPathList:Ljava/util/List;

    add-int/lit8 p2, p2, 0x1

    iget-object v0, p0, Lcom/yanhua/femv2/support/LocalResManager$2;->val$handler:Lcom/yanhua/femv2/support/LocalResManager$Handler;

    invoke-static {p1, p3, p2, v0}, Lcom/yanhua/femv2/support/LocalResManager;->access$000(Lcom/yanhua/femv2/support/LocalResManager;Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    :goto_0
    return-void
.end method
