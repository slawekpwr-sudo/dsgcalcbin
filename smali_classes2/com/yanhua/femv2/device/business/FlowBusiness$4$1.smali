.class Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "FlowBusiness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$4;Landroid/content/Context;)V
    .locals 0

    .line 1037
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$4;

    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 1

    .line 1046
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$4;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1047
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$4;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 p3, 0x183a

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
