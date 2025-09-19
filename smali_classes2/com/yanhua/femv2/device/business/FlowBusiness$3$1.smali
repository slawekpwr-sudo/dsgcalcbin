.class Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$3;)V
    .locals 0

    .line 720
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    .line 730
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 731
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 735
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    const/16 v0, -0x40

    const/4 v1, 0x3

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x7ft
        0x1et
        -0x5at
    .end array-data
.end method

.method public file(Ljava/io/File;)V
    .locals 0

    return-void
.end method

.method public progress(JJ)V
    .locals 5

    .line 741
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005a4

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-wide/16 v2, 0x0

    cmp-long v4, p3, v2

    if-lez v4, :cond_0

    const-wide/16 v2, 0x64

    mul-long p1, p1, v2

    .line 742
    div-long/2addr p1, p3

    goto :goto_0

    :cond_0
    const-wide/16 p1, -0x1

    :goto_0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    .line 741
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 744
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppStatusToJavascript(Ljava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 2

    .line 725
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->val$data:[B

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$200(Lcom/yanhua/femv2/device/business/FlowBusiness;[BI)V

    return-void
.end method
