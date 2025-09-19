.class Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "FlowBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;Landroid/content/Context;)V
    .locals 0

    .line 2495
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 2498
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/16 p2, 0x3ef

    const-string p3, "\u4e0a\u4f20Coding\u6570\u636e\u5230\u670d\u52a1\u5668\u5931\u8d25"

    const-string p4, ""

    invoke-virtual {p1, p2, p3, p4}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 1

    .line 2503
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$700(Lcom/yanhua/femv2/device/business/FlowBusiness;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2504
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-byte p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->val$businessId:B

    iget-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p3, p3, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p3, p3, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p3, p3, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte p3, p3, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-static {p1, p2, p3}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$800(Lcom/yanhua/femv2/device/business/FlowBusiness;BB)V

    .line 2505
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2506
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1$1;->this$3:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;->this$2:Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 p3, 0x7109

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
