.class Lcom/yanhua/femv2/support/Update$9;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->unzipFiles(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$inputDir:Ljava/lang/String;

.field final synthetic val$outputDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 740
    iput-object p1, p0, Lcom/yanhua/femv2/support/Update$9;->val$inputDir:Ljava/lang/String;

    iput-object p2, p0, Lcom/yanhua/femv2/support/Update$9;->val$outputDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 744
    new-instance v0, Lcom/yanhua/femv2/utils/ZipFiles;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/utils/ZipFiles;-><init>(I)V

    .line 745
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$300()Lcom/yanhua/femv2/support/Update;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/ZipFiles;->setCallback(Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;)V

    const-string v1, ""

    .line 748
    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$400()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    const-string v4, "end_zip_flag"

    if-nez v2, :cond_1

    .line 749
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$100()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 750
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    .line 752
    iget-object v4, p0, Lcom/yanhua/femv2/support/Update$9;->val$inputDir:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 754
    iget-object v3, p0, Lcom/yanhua/femv2/support/Update$9;->val$outputDir:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/yanhua/femv2/utils/ZipFiles;->unZip(Ljava/lang/String;Ljava/lang/String;)Z

    const-string v2, "1.0.21.13"

    .line 755
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 756
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "............"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 759
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;-><init>()V

    .line 760
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileNameWithoutExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 761
    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    const/16 v1, 0x14

    .line 762
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 763
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u7ed3\u675f\u89e3\u538b\uff0c\u6240\u6709\u6587\u4ef6\u5747\u88ab\u6b63\u786e\u89e3\u538b\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    const/4 v1, -0x1

    .line 765
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    const/16 v1, 0x15

    .line 766
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 767
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u7ed3\u675f\u89e3\u538b\uff0c\u6709\u9519\u8bef\u53d1\u751f\u3002"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 771
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_2
    return-void
.end method
