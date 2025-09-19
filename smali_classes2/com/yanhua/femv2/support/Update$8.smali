.class Lcom/yanhua/femv2/support/Update$8;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$index:I

.field final synthetic val$reqBaseUrl:Ljava/lang/String;

.field final synthetic val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

.field final synthetic val$ve:Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

.field final synthetic val$versions:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateDownloadResInfo;ILcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 613
    iput-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    iput p3, p0, Lcom/yanhua/femv2/support/Update$8;->val$index:I

    iput-object p4, p0, Lcom/yanhua/femv2/support/Update$8;->val$ve:Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    iput-object p5, p0, Lcom/yanhua/femv2/support/Update$8;->val$versions:Ljava/util/List;

    iput-object p6, p0, Lcom/yanhua/femv2/support/Update$8;->val$reqBaseUrl:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 626
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$100()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    const-string p2, "end_zip_flag"

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 628
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 631
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getErrorNumber()I

    move-result p1

    const/4 p2, -0x1

    if-eq p2, p1, :cond_1

    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 632
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getStatus()I

    move-result p1

    const/4 p3, 0x2

    if-ne p3, p1, :cond_0

    goto :goto_1

    .line 634
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    .line 635
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 636
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public onProgress(JJ)V
    .locals 8

    const-wide/16 v0, 0x1

    cmp-long v2, p3, v0

    if-gez v2, :cond_1

    .line 674
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$100()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    const-string p2, "end_zip_flag"

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 676
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 679
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getErrorNumber()I

    move-result p1

    const/4 p2, -0x1

    if-ne p2, p1, :cond_0

    return-void

    .line 681
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 p3, 0x2

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 682
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    .line 683
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_1

    .line 685
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 686
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadedSize(J)V

    .line 687
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFileTotalSize()J

    move-result-wide v0

    iget-object v2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 688
    invoke-virtual {v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadedSize()J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 689
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pecent:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    long-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    iget-object v3, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalSize()J

    move-result-wide v3

    long-to-float v3, v3

    div-float/2addr v0, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v0, v3

    float-to-int v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TAG"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 691
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFileTotalSize()J

    move-result-wide v4

    iget-object v2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 692
    invoke-virtual {v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadedSize()J

    move-result-wide v6

    add-long/2addr v4, v6

    long-to-float v2, v4

    mul-float v2, v2, v1

    iget-object v4, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 693
    invoke-virtual {v4}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getTotalSize()J

    move-result-wide v4

    long-to-float v4, v4

    div-float/2addr v2, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 690
    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setTotalPercent(I)V

    .line 694
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    long-to-float p1, p1

    mul-float p1, p1, v1

    long-to-float p2, p3

    div-float/2addr p1, p2

    add-float/2addr p1, v3

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadingPercent(I)V

    .line 695
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 616
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    iget v1, p0, Lcom/yanhua/femv2/support/Update$8;->val$index:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadingFileIndex(I)V

    .line 617
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadingPercent(I)V

    .line 618
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadedSize(I)V

    .line 619
    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 620
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 621
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$000()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/support/Update$8;->val$ve:Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 2

    .line 641
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getErrorNumber()I

    move-result p1

    const/4 p2, -0x1

    if-eq p2, p1, :cond_1

    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 642
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getStatus()I

    move-result p1

    const/4 v0, 0x2

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 651
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$100()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 660
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 661
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFileTotalSize()J

    move-result-wide p2

    iget-object v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    .line 662
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadedSize()J

    move-result-wide v0

    add-long/2addr p2, v0

    .line 660
    invoke-virtual {p1, p2, p3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadingFileTotalSize(J)V

    .line 663
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadedSize(I)V

    .line 664
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 665
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 667
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    iget-object p3, p0, Lcom/yanhua/femv2/support/Update$8;->val$versions:Ljava/util/List;

    iget v0, p0, Lcom/yanhua/femv2/support/Update$8;->val$index:I

    add-int/2addr v0, p2

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$reqBaseUrl:Ljava/lang/String;

    invoke-static {p1, p3, v0, p2}, Lcom/yanhua/femv2/support/Update;->access$200(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    .line 653
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 654
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    .line 655
    iget-object p1, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 656
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$8;->val$updateDownloadResInfo:Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 644
    :cond_1
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/support/Update;->access$100()Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p1

    const-string p2, "end_zip_flag"

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 646
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void
.end method
