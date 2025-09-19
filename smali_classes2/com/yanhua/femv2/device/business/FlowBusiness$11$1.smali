.class Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$11;)V
    .locals 0

    .line 2477
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2480
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 2481
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$700(Lcom/yanhua/femv2/device/business/FlowBusiness;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2484
    :try_start_0
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    .line 2485
    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2486
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "DataType"

    .line 2487
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v2

    iget-short v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "DataPack"

    .line 2488
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/io/File;)V

    const-string p1, "EncryptType"

    .line 2489
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    .line 2490
    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v1

    iget-short v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object v1

    .line 2489
    invoke-virtual {v0, p1, v1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 2491
    invoke-virtual {v0, p1}, Lcom/loopj/android/http/RequestParams;->setHttpEntityIsRepeatable(Z)V

    .line 2492
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;Lcom/loopj/android/http/RequestParams;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2512
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0

    .line 2515
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-byte v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->val$businessId:B

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$11$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-byte v1, v1, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$800(Lcom/yanhua/femv2/device/business/FlowBusiness;BB)V

    :goto_0
    return-void
.end method
