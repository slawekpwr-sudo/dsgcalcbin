.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->checkResAndContinue(Ljava/lang/String;Ljava/lang/String;[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$licenseData:[B

.field final synthetic val$relationPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;[BLjava/lang/String;)V
    .locals 0

    .line 629
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$filePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$licenseData:[B

    iput-object p4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 672
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v0, p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10024d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 6

    .line 632
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$filePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v0

    if-nez v0, :cond_0

    .line 634
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v1, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10024d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V

    return-void

    .line 637
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$licenseData:[B

    array-length v2, v2

    array-length v3, v0

    add-int/2addr v2, v3

    new-array v2, v2, [B

    invoke-static {v1, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$602(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;[B)[B

    .line 638
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$licenseData:[B

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)[B

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$licenseData:[B

    array-length v3, v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 639
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)[B

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$licenseData:[B

    array-length v2, v2

    array-length v3, v0

    invoke-static {v0, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 640
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iput v4, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    .line 641
    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)[B

    move-result-object v1

    array-length v1, v1

    iput v1, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    .line 642
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x15

    if-eq v0, v2, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x16

    if-ne v0, v3, :cond_1

    goto :goto_0

    .line 646
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    if-ne v0, v1, :cond_3

    .line 647
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$700(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)V

    goto :goto_1

    .line 645
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$700(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)V

    .line 649
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    iput-object v3, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->relationPathfordevdownload:Ljava/lang/String;

    const-string v0, ".using"

    .line 650
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 651
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;->val$relationPath:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->relationPathfordevdownload:Ljava/lang/String;

    .line 653
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    if-ne v0, v2, :cond_6

    .line 654
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_6

    .line 656
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 666
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_6
    return-void
.end method
