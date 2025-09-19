.class Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;
.super Ljava/lang/Object;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$licFileName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->val$file:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->val$licFileName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 262
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->val$file:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->downloadFile(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$200(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-nez v0, :cond_2

    .line 270
    invoke-static {}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u4e0b\u8f7d\u6388\u6743\u6587\u4ef6\u5931\u8d25\uff0c\u672a\u77e5\u9519\u8bef"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    invoke-static {}, Lcom/yanhua/femv2/device/mode/LicModuleList;->getInstance()Lcom/yanhua/femv2/device/mode/LicModuleList;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->val$licFileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/LicModuleList;->getModuleInfo(Ljava/lang/String;)Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 272
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v3

    if-ne v1, v3, :cond_0

    .line 273
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->getLicNameCn()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/LicModuleList$ModuleInfo;->getLicNameEn()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 274
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v4, v3, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v5, 0x7f100125

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->val$licFileName:Ljava/lang/String;

    aput-object v7, v6, v2

    aput-object v0, v6, v1

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V

    return-void

    .line 277
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$300(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;[B)V

    return-void

    .line 264
    :catch_0
    invoke-static {}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6388\u6743\u6587\u4ef6\u4e0b\u8f7d\u5931\u8d25"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v1, v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f100144

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V

    return-void
.end method
